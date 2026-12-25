#!/usr/bin/env python3
# /// script
# requires-python = ">=3.11"
# dependencies = [
#   "pyyaml",
#   "zensical",
# ]
# ///
"""Build or serve the manual with Zensical.

Zensical builds from the existing mkdocs.yml via the zensical.yml overrides
(the Material-compatible classic theme and local-build options). Unlike MkDocs
it does not run the pre-build hook in post-process.py, so this wrapper
generates the derived pages (appendices, indices and reference) before
invoking Zensical.

Dependencies are declared in the inline script metadata above and managed
automatically by uv. Run the wrapper with:

    python build_zensical.py build -c
    python build_zensical.py serve
    OFFLINE=true python build_zensical.py build

The script re-executes itself through ``uv run`` in an isolated environment
when needed. Any arguments are forwarded to Zensical. When no command is
given, ``build`` is used.
"""

from __future__ import annotations

import importlib.util
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SCRIPT = ROOT / "build_zensical.py"
_REEXEC_ENV = "BUILD_ZENSICAL_UV_REEXEC"


def ensure_environment() -> None:
    """Run the script inside a uv environment with its declared dependencies."""
    if (
        importlib.util.find_spec("yaml") is not None
        and importlib.util.find_spec("zensical") is not None
    ):
        return

    uv = shutil.which("uv")
    if uv is None:
        sys.exit(
            "uv is required to install the Zensical build dependencies. "
            "See https://docs.astral.sh/uv/ or run this script with uv."
        )
    if os.environ.get(_REEXEC_ENV):
        sys.exit("The uv environment is missing pyyaml or zensical.")

    env = os.environ.copy()
    env[_REEXEC_ENV] = "1"
    os.execve(
        uv,
        [
            uv,
            "run",
            "--no-project",
            "--script",
            str(SCRIPT),
            *sys.argv[1:],
        ],
        env,
    )


def run_generators() -> None:
    """Run the same generators as the MkDocs post-process hook."""
    subprocess.run(
        [sys.executable, str(ROOT / "post-process.py")],
        check=True,
        cwd=ROOT,
    )


def zensical_command() -> list[str]:
    """Return the command prefix for invoking the Zensical CLI."""
    if importlib.util.find_spec("zensical") is not None:
        return [sys.executable, "-m", "zensical"]
    executable = shutil.which("zensical")
    if executable is not None:
        return [executable]
    sys.exit("Zensical is not installed in the active environment.")


def zensical_args(args: list[str]) -> list[str]:
    """Add the Zensical-specific configuration unless one was supplied."""
    if args[0] not in {"build", "serve"}:
        return args
    if "-f" in args or "--config-file" in args:
        return args
    return [args[0], "-f", str(ROOT / "zensical.yml"), *args[1:]]


def main() -> int:
    ensure_environment()
    args = zensical_args(sys.argv[1:] or ["build"])
    run_generators()
    return subprocess.call([*zensical_command(), *args], cwd=ROOT)


if __name__ == "__main__":
    raise SystemExit(main())
