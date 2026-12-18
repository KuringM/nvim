#!/bin/bash
# Run explicitly for the desired NVIM_APPNAME. Never install packages at startup.
set -eu

data=$(nvim --headless -u NONE -i NONE -n '+lua io.write(vim.fn.stdpath("data"))' +qa)
test -n "$data" || exit 1
env_dir="$data/py3nvim"
host="$env_dir/bin/python"

check_version() {
    "$1" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 11) else "UltiSnips requires Python 3.11+ (found " + sys.version.split()[0] + ")")'
}

if [ ! -e "$env_dir" ]; then
    python=${PYTHON:-python3}
    check_version "$python"
    "$python" -m venv "$env_dir"
elif [ ! -f "$env_dir/pyvenv.cfg" ] || [ ! -x "$host" ]; then
    echo "Invalid virtual environment, left unchanged: $env_dir" >&2
    exit 1
fi

check_version "$host"
"$host" -m pip install --upgrade pynvim
"$host" -c 'import sys, pynvim, importlib.metadata as m; print(sys.executable, sys.version.split()[0], "pynvim", m.version("pynvim"))'
