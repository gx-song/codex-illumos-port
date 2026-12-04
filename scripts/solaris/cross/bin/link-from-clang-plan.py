"""Run a standalone Solaris linker job without Clang's long ld argument list."""

import os
import re
import subprocess
import sys


# LLVM's printArg() double-quotes each token and escapes these three bytes.
QUOTED_ARGUMENT = rb'"(?:[^"\\]|\\["\\$])*"'
JOB = re.compile(rb"(?m)^ (" + QUOTED_ARGUMENT + rb"(?: " + QUOTED_ARGUMENT + rb")*)$")
ESCAPED_BYTE = re.compile(rb'\\(["\\$])')
LINK_SPAWN_LIMIT = re.compile(rb"unable to execute command:[^\r\n]*Argument list too long")


def main() -> int:
    clang, linker, *args = sys.argv[1:]
    first_try = subprocess.run([clang, *args], stderr=subprocess.PIPE, check=False)
    if not first_try.returncode or not LINK_SPAWN_LIMIT.search(first_try.stderr):
        sys.stderr.buffer.write(first_try.stderr)
        return first_try.returncode

    # The Solaris driver does not support a linker response file. Ask it to
    # expand its inputs and compute startup files without spawning the linker.
    plan = subprocess.run([clang, "-###", *args], stderr=subprocess.PIPE, check=False)
    if plan.returncode:
        sys.stderr.buffer.write(first_try.stderr)
        return first_try.returncode

    jobs = JOB.findall(plan.stderr)
    if len(jobs) != 1:
        # Only standalone link jobs can be replayed with the linker's inputs.
        sys.stderr.buffer.write(first_try.stderr)
        return first_try.returncode

    executable, *linker_args = [
        ESCAPED_BYTE.sub(rb"\1", token[1:-1])
        for token in re.findall(QUOTED_ARGUMENT, jobs[0])
    ]
    if executable != os.fsencode(linker) or b"" in linker_args:
        sys.stderr.buffer.write(first_try.stderr)
        return first_try.returncode

    arguments = b"\x00".join(linker_args) + b"\x00"
    return subprocess.run(
        [linker, "--driver-args-from-stdin"], input=arguments, check=False
    ).returncode


if __name__ == "__main__":
    sys.exit(main())
