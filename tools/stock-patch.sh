#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
export PYTHONPATH="$root/tools${PYTHONPATH:+:$PYTHONPATH}"
export PYTHONDONTWRITEBYTECODE=1
python="$root/.venv/bin/python"
if [ ! -x "$python" ]; then python=python3; fi
exec "$python" -m project stock-patch "$@"
