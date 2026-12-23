#!/usr/bin/env bash
set -euo pipefail

project_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
export PYTHONPATH="$project_root/tools:$project_root${PYTHONPATH:+:$PYTHONPATH}"
if [[ -n "${PYTHON:-}" ]]; then
    project_python="$PYTHON"
elif [[ -x "$project_root/.venv/bin/python" ]]; then
    project_python="$project_root/.venv/bin/python"
else
    project_python=python3
fi
exec "$project_python" -m project "$@"
