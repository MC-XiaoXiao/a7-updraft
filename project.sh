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

menu_ios=""
menu_open=0
if (( $# == 0 )); then
    if [[ -t 0 && -t 1 ]]; then
        menu_open=1
    fi
elif [[ "$1" == "tui" || "$1" == "menu" ]] && (( $# == 1 )); then
    menu_open=1
elif [[ "$1" == "--ios" && $# -ge 2 ]]; then
    if (( $# == 2 )) && [[ -t 0 && -t 1 ]]; then
        menu_ios="$2"
        menu_open=1
    elif (( $# == 3 )) && [[ "$3" == "tui" || "$3" == "menu" ]]; then
        menu_ios="$2"
        menu_open=1
    fi
fi

if (( menu_open )); then
    # shellcheck source=tools/menu.sh
    source "$project_root/tools/menu.sh"
    menu_main "$menu_ios"
    exit $?
fi

exec "$project_python" -m project "$@"
