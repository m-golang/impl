#!/usr/bin/env bash
# check_tools.sh prints the version of every tool the impl uses.
# It installs nothing.It only looks. Run it from any folder:
#
#   bash scripts/check_tools.sh
#
# Exit 0 means every required tool was found.

set -u

missing=0

# show prints one line of the table: name, status, details.
show() {
    printf '%-8s %-9s %.60s\n' "$1" "$2" "$3"
}

# check looks for a required tool and prints its version.
check() {
    local name="$1"
    shift
    if command -v "$name" >/dev/null 2>&1; then
        show "$name" "ok" "$("$@" 2>&1 | head -n 1)"
    else
        show "$name" "MISSING" ""
        missing=$((missing + 1))
    fi
}

# optional is like check, but a missing tool is not an error yet.
optional() {
    local name="$1"
    shift
    if command -v "$name" >/dev/null 2>&1; then
        show "$name" "ok" "$("$@" 2>&1 | head -n 1)"
    else
        show "$name" "later" "Please install $name to run the workshop exercises."
    fi
}

check go go version
check git git --version
check curl curl --version
check dig dig -v
check docker docker --version

# "docker compose" is a plugin inside docker, not its own program,
# so "command -v" cannot find it. We just try to run it.
if docker compose version >/dev/null 2>&1; then
    show "compose" "ok" "$(docker compose version 2>&1 | head -n 1)"
else
    show "compose" "MISSING" ""
    missing=$((missing + 1))
fi

optional oha 19 oha --version
optional k6 28 k6 version

echo
if [ "$missing" -eq 0 ]; then
    echo "All required tools found. Your workshop is ready."
else
    echo "$missing required tool(s) missing. Please install them and run this script again."
    exit 1
fi

