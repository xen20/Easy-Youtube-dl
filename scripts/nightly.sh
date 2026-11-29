#!/bin/sh
# Runs all four download combinations. A failure in one does not stop the others.
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

run() {
    sh "$SCRIPT_DIR/download.sh" "$@"
    rc=$?
    if [ "$rc" -ne 0 ]; then
        echo "[nightly] download.sh $* exited with code $rc"
    fi
}

run -v -c
run -v -p
run -a -c
run -a -p
