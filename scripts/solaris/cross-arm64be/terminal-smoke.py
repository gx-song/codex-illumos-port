#!/usr/bin/env python3
"""Test app-server PTY streaming and interactive TUI startup on illumos."""

import argparse
import base64
import errno
import json
import os
from pathlib import Path
import pty
from queue import Queue
import re
import select
import signal
import subprocess
import tempfile
import termios
from threading import Thread
from time import monotonic


SMOKE_MODEL = "gpt-5.3-codex"


def app_server_smoke(binary, root, env):
    with (root / "app-server.stderr").open("w+") as stderr, subprocess.Popen(
        [binary, "app-server", "--listen", "stdio://"],
        cwd=root, env=env, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
        stderr=stderr, text=True,
    ) as server:
        messages = Queue()

        def read_stdout():
            for line in server.stdout:
                messages.put(line)
            messages.put(None)

        Thread(target=read_stdout, daemon=True).start()

        def send(method, params=None, request_id=None):
            message = {"method": method}
            if params is not None:
                message["params"] = params
            if request_id is not None:
                message["id"] = request_id
            server.stdin.write(json.dumps(message) + "\n")
            server.stdin.flush()

        def receive():
            line = messages.get(timeout=20)
            if line is None:
                stderr.seek(0)
                raise RuntimeError(stderr.read())
            message = json.loads(line)
            if "error" in message:
                raise RuntimeError(message)
            return message

        try:
            send("initialize", {"clientInfo": {"name": "be-smoke", "version": "1"}}, 1)
            assert receive()["id"] == 1
            send("initialized")
            send("command/exec", {
                "command": ["/usr/bin/python3", "-c", """
import os
import sys
import termios

assert os.isatty(0) and os.isatty(1)
attributes = termios.tcgetattr(0)
attributes[3] &= ~termios.ECHO
termios.tcsetattr(0, termios.TCSANOW, attributes)
size = os.get_terminal_size(0)
print(size.lines, size.columns, flush=True)
print("pty:" + sys.stdin.readline().rstrip("\\n"), flush=True)
"""],
                "cwd": str(root),
                "processId": "be-pty",
                "tty": True,
                "size": {"rows": 27, "cols": 93},
                "timeoutMs": 20000,
                "sandboxPolicy": {"type": "dangerFullAccess"},
            }, 2)
            data = bytearray()
            responses = {}
            while 2 not in responses or 3 not in responses:
                message = receive()
                if message.get("method") == "command/exec/outputDelta":
                    params = message["params"]
                    assert params["processId"] == "be-pty"
                    already_ready = b"27 93" in data
                    data.extend(base64.b64decode(params["deltaBase64"], validate=True))
                    if not already_ready and b"27 93" in data:
                        send("command/exec/write", {
                            "processId": "be-pty",
                            "deltaBase64": base64.b64encode(b"round-trip\n").decode(),
                            "closeStdin": True,
                        }, 3)
                if "id" in message:
                    responses[message["id"]] = message["result"]
                    if message["id"] == 2:
                        assert message["result"]["exitCode"] == 0, (message, data)
                        assert b"pty:round-trip" in data, data
            print("PASS: app-server command/exec PTY size, stdin, streamed output and exit")
        finally:
            if server.poll() is None:
                server.terminate()
                try:
                    server.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    server.kill()


def tui_smoke(binary, root, env, no_daemon):
    arguments = [binary, "--no-alt-screen"]
    if no_daemon:
        arguments.append("--no-daemon")
    pid, master = pty.fork()
    if pid == 0:
        os.chdir(root)
        os.execve(binary, arguments, env)
    deadline = monotonic() + 35
    output = bytearray()
    exit_prompt_start = None
    sent_exit = False
    waited = False
    try:
        termios.tcsetwinsize(master, (30, 100))
        while monotonic() < deadline:
            if select.select([master], [], [], 0.25)[0]:
                try:
                    chunk = os.read(master, 16384)
                except OSError as error:
                    if error.errno != errno.EIO:
                        raise
                    chunk = b""
                output.extend(chunk)
                if b"\x1b[6n" in chunk:
                    os.write(master, b"\x1b[1;1R")
                visible = re.sub(rb"\x1b\[[0-?]*[ -/]*[@-~]", b"", output)
                # The header also renders while the daemon and thread are loading.
                # Wait for the active model, then let the slash menu process the
                # input before submitting it.
                if (
                    exit_prompt_start is None
                    and b"OpenAI Codex" in visible
                    and SMOKE_MODEL.encode() in visible
                ):
                    exit_prompt_start = len(output)
                    os.write(master, b"/exit")
                if (
                    exit_prompt_start is not None
                    and not sent_exit
                    and b"exit Codex" in output[exit_prompt_start:]
                ):
                    os.write(master, b"\r")
                    sent_exit = True
            done, status = os.waitpid(pid, os.WNOHANG)
            if done:
                waited = True
                assert sent_exit and os.waitstatus_to_exitcode(status) == 0, (
                    status, output[-3500:],
                )
                print("PASS: TUI rendered the Codex header and accepted /exit")
                return
        raise TimeoutError(output[-3500:])
    finally:
        os.close(master)
        if not waited:
            try:
                os.kill(pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            os.waitpid(pid, 0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("binary", help="Path to the Codex CLI")
    parser.add_argument("--no-daemon", action="store_true", help="Test an unpackaged CLI")
    options = parser.parse_args()
    binary = str(Path(options.binary).resolve())
    with tempfile.TemporaryDirectory(prefix="codex-be-terminal-") as scratch:
        root = Path(scratch)
        config = root / "codex"
        config.mkdir()
        temp = root / "tmp"
        temp.mkdir()
        (config / "config.toml").write_text(f'''
model = "{SMOKE_MODEL}"
model_provider = "smoke"
check_for_update_on_startup = false
[projects."{root}"]
trust_level = "trusted"
[features]
code_mode = false
apps = false
[model_providers.smoke]
name = "Local smoke fixture"
base_url = "http://127.0.0.1:1/v1"
wire_api = "responses"
requires_openai_auth = false
supports_websockets = false
''')
        env = dict(
            os.environ, HOME=str(root), CODEX_HOME=str(config), TMPDIR=str(temp),
            TERM="xterm-256color",
        )
        for key in ("CODEX_API_KEY", "OPENAI_API_KEY", "OPENAI_BASE_URL"):
            env.pop(key, None)
        app_server_smoke(binary, root, env)
        try:
            tui_smoke(binary, root, env, options.no_daemon)
        finally:
            if not options.no_daemon:
                subprocess.run(
                    [binary, "app-server", "daemon", "stop"],
                    cwd=root, env=env, check=True, stdout=subprocess.DEVNULL, timeout=15,
                )


if __name__ == "__main__":
    main()
