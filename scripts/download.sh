#!/bin/sh
# Runs one yt-dlp config. Usage: download.sh -v|-a -c|-p
#   -v video, -a audio, -c channels, -p playlists
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
BASE=$(cd "$SCRIPT_DIR/.." && pwd)
KIND=""
SRC=""

while getopts "vacp" opt; do
    case "$opt" in
        v) KIND=video ;;
        a) KIND=audio ;;
        c) SRC=channels ;;
        p) SRC=playlists ;;
        *) echo "Usage: $0 -v|-a -c|-p"; exit 1 ;;
    esac
done

if [ -z "$KIND" ] || [ -z "$SRC" ]; then
    echo "Usage: $0 -v|-a -c|-p"
    exit 1
fi

CONF="$BASE/configs/$KIND-$SRC.conf"
if [ ! -f "$CONF" ]; then
    echo "Missing $CONF. Run setup.sh first."
    exit 1
fi

yt-dlp --config-locations "$CONF" --datebefore now-2days
