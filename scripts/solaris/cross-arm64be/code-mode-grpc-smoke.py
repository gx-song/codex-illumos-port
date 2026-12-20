#!/usr/bin/env python3
"""Exercise a packaged BE code-mode host over gRPC stdio, optionally via SSH."""

import argparse
from collections import defaultdict, deque
import json
import math
import os
from pathlib import Path
import shlex
import subprocess
import sys
import tempfile

import h2.connection
import h2.events


def bindings():
    source = Path(__file__).resolve().parents[3] / "codex-rs/code-mode-protocol/src/grpc"
    with tempfile.TemporaryDirectory() as out:
        subprocess.run(
            ["protoc", f"-I{source}", f"--python_out={out}", "codex.code_mode.v1.proto"],
            check=True,
        )
        sys.path.insert(0, out)
        try:
            from codex.code_mode import v1_pb2
            return v1_pb2
        finally:
            sys.path.pop(0)


class Stdio:
    """Keep the OpenSession stream alive while multiplexing short unary requests."""

    def __init__(self, proc):
        self.proc = proc
        self.conn = h2.connection.H2Connection()
        self.conn.initiate_connection()
        self.messages = defaultdict(deque)
        self.buffers = defaultdict(bytearray)
        self.ended = set()
        self.statuses = {}

    def flush(self):
        self.proc.stdin.write(self.conn.data_to_send())
        self.proc.stdin.flush()

    def send(self, method, request):
        stream = self.conn.get_next_available_stream_id()
        self.conn.send_headers(stream, [
            (":method", "POST"), (":scheme", "http"), (":authority", "localhost"),
            (":path", "/codex.code_mode.v1.CodeModeHost/" + method),
            ("content-type", "application/grpc"), ("te", "trailers"),
        ])
        data = request.SerializeToString()
        frame = b"\0" + len(data).to_bytes(4, "big") + data
        self.conn.send_data(stream, frame, end_stream=True)
        self.flush()
        return stream

    def pump(self):
        data = os.read(self.proc.stdout.fileno(), 65536)
        if not data:
            raise EOFError("host closed stdio before completion")
        for event in self.conn.receive_data(data):
            if isinstance(event, (h2.events.StreamReset, h2.events.ConnectionTerminated)):
                raise RuntimeError(event)
            if isinstance(event, h2.events.DataReceived):
                stream = event.stream_id
                self.conn.acknowledge_received_data(event.flow_controlled_length, stream)
                buf = self.buffers[stream]
                buf.extend(event.data)
                while len(buf) >= 5:
                    assert buf[0] == 0, "unexpected gRPC compression"
                    size = int.from_bytes(buf[1:5], "big")
                    if len(buf) < 5 + size:
                        break
                    self.messages[stream].append(bytes(buf[5:5 + size]))
                    del buf[:5 + size]
            if isinstance(event, (h2.events.ResponseReceived, h2.events.TrailersReceived)):
                headers = dict(event.headers)
                assert headers.get(b":status", b"200") == b"200", headers
                if b"grpc-status" in headers:
                    assert headers[b"grpc-status"] == b"0", headers
                    self.statuses[event.stream_id] = headers[b"grpc-status"]
            if isinstance(event, h2.events.StreamEnded):
                stream = event.stream_id
                assert self.statuses[stream] == b"0" and not self.buffers[stream]
                self.ended.add(stream)
        self.flush()

    def receive(self, stream, message):
        while not self.messages[stream]:
            if stream in self.ended:
                raise EOFError(f"missing {message.__name__} on stream {stream}")
            self.pump()
        return message.FromString(self.messages[stream].popleft())

    def finish(self, stream):
        while stream not in self.ended:
            self.pump()
        assert not self.messages[stream]


HOT_LOOP = """
function hot(n) {
    let x = 17, d = 0.5;
    for (let i = 0; i < n; ++i) {
        x = (Math.imul(x ^ i, 1664525) + 1013904223) | 0;
        d = d * 0.99999 + (i & 15) * 0.125;
    }
    return [x, d];
}
let pair;
for (let i = 0; i < 64; ++i) pair = hot(100000);
const label = "中文𐐷";
const message = label.repeat(24);
store("saved", {message, answer: 42});
const fp = new Float64Array([-0, Math.PI, pair[1]]);
if (!Object.is(fp[0], -0) || fp[1] !== Math.PI) throw Error("float64");
const intl = new Intl.NumberFormat("en-US").format(12345.625);
const regexp = /^(中文)(𐐷)$/u.test(label);
text(JSON.stringify({int: pair[0], float64: fp[2], label, intl, regexp}));
"""

# (module (memory (export "mem") 1)
#   (func (export "put") (param i32) i32.const 0 local.get 0 i32.store))
WASM = """
const bytes = new Uint8Array([
    0,97,115,109,1,0,0,0,1,5,1,96,1,127,0,3,2,1,0,5,3,1,0,1,
    7,13,2,3,109,101,109,2,0,3,112,117,116,0,0,10,11,1,9,0,65,0,32,0,54,2,0,11
]);
const {instance} = await WebAssembly.instantiate(bytes);
const {mem, put} = instance.exports;
put(0x12345678);
const u8 = new Uint8Array(mem.buffer, 0, 4);
const native = new Uint8Array(new Uint32Array([0x12345678]).buffer);
if (new DataView(mem.buffer).getUint32(0, true) !== 0x12345678) throw Error("LE");
const hex = a => Array.from(a, x => x.toString(16).padStart(2, "0")).join(" ");
text("native=" + hex(native) + " Wasm i32.store Uint8Array=" + hex(u8));
"""


def exercise(rpc, pb):
    lease = rpc.send("OpenSession", pb.OpenSessionRequest())
    session = rpc.receive(lease, pb.SessionEvent).opened.session_id
    assert session
    print("OpenSession", session, flush=True)

    def execute(name, source, error=None):
        req = pb.ExecuteRequest(
            session_id=session, execution_id=name, tool_call_id="call-" + name,
            source=source, yield_time_ms=30000,
        )
        stream = rpc.send("Execute", req)
        started = rpc.receive(stream, pb.ExecuteEvent).started
        assert started.execution_id == name and started.cell_id, started
        outcome = rpc.receive(stream, pb.ExecuteEvent).outcome
        rpc.finish(stream)
        assert outcome.cell_id == started.cell_id and outcome.HasField("completed"), outcome
        if error:
            assert error in outcome.completed.error_text, outcome
            print(name, "grpc-status 0 expected error", outcome.completed.error_text, flush=True)
            return
        assert not outcome.completed.HasField("error_text"), outcome
        (text,) = [item.text.text for item in outcome.content_items]
        print(name, "grpc-status 0", text, flush=True)
        return text

    result = json.loads(execute("hot", HOT_LOOP))
    assert result["int"] == 1628180561
    assert math.isclose(result["float64"], 59263.33785681241, rel_tol=1e-13)
    assert result["label"] == "中文𐐷" and result["intl"] == "12,345.625" and result["regexp"]
    saved = execute("cross-cell", 'text(load("saved").message);')
    assert saved == "中文𐐷" * 24
    execute("throw", 'throw new Error("expected-be-test");', "expected-be-test")
    recovered = execute("recovery", 'text("saved=" + load("saved").answer);')
    assert recovered == "saved=42"
    execute("bad-wasm", "await WebAssembly.instantiate(new Uint8Array([0]));", "CompileError")
    assert execute("wasm", WASM) == "native=12 34 56 78 Wasm i32.store Uint8Array=78 56 34 12"
    close = rpc.send("CloseSession", pb.CloseSessionRequest(session_id=session))
    rpc.receive(close, pb.CloseSessionResponse)
    rpc.finish(close)
    print("CloseSession grpc-status 0", flush=True)
    rpc.conn.close_connection()
    rpc.flush()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("binary", help="Absolute path to bin/codex-code-mode-host")
    parser.add_argument("--ssh", help="SSH destination for the binary")
    parser.add_argument("--libc", action="store_true", help="Skip the CLI's libumem preload")
    args = parser.parse_args()
    if not __debug__:
        parser.error("checks require Python assertions")
    pb = bindings()
    command = [args.binary, "--listen", "stdio"]
    if not args.libc:
        command = ["env", "LD_PRELOAD_64=libumem.so", "UMEM_OPTIONS=backend=mmap", *command]
    if args.ssh:
        command = ["ssh", "-T", "--", args.ssh, "ulimit -c 0 && exec " + shlex.join(command)]
    with subprocess.Popen(command, stdin=subprocess.PIPE, stdout=subprocess.PIPE) as proc:
        try:
            exercise(Stdio(proc), pb)
        finally:
            proc.stdin.close()
    assert proc.returncode == 0, proc.returncode
    print("stdio exit 0")


if __name__ == "__main__":
    main()
