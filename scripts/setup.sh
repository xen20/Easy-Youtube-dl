#!/bin/sh
# One-time setup. Creates folders and config files. Existing configs are kept.
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
BASE=$(cd "$SCRIPT_DIR/.." && pwd)
mkdir -p "$BASE/configs" "$BASE/archives" "$BASE/sources" "$BASE/Downloads"

make_video_config() {
    # $1 config name, $2 sources file, $3 output template
    CONF="$BASE/configs/$1.conf"
    if [ -f "$CONF" ]; then
        echo "Keeping existing $CONF"
        return
    fi
    cat > "$CONF" <<EOF
--remote-components ejs:github
--download-archive "$BASE/archives/video.txt"
-a "$2"
-o "$3"
-i
--merge-output-format mkv
--sub-langs "all,-live_chat"
--embed-subs
--write-thumbnail
--embed-thumbnail
--embed-metadata
EOF
    echo "Created $CONF"
}

make_audio_config() {
    # $1 config name, $2 sources file, $3 output template
    CONF="$BASE/configs/$1.conf"
    if [ -f "$CONF" ]; then
        echo "Keeping existing $CONF"
        return
    fi
    cat > "$CONF" <<EOF
--remote-components ejs:github
--download-archive "$BASE/archives/audio.txt"
-a "$2"
-f "bestaudio[ext=opus]/bestaudio[ext=m4a]/bestaudio"
-i
--embed-thumbnail
--add-metadata
--metadata-from-title "%(artist)s - %(title)s"
-o "$3"
EOF
    echo "Created $CONF"
}


make_video_config video-channels  "$BASE/sources/video_channels.txt"  "$BASE/Downloads/Video/%(uploader)s/%(title)s %(resolution)s.%(ext)s"
make_video_config video-playlists "$BASE/sources/video_playlists.txt" "$BASE/Downloads/Video/%(playlist_uploader)s/%(playlist_title)s/%(title)s %(resolution)s.%(ext)s"
make_audio_config audio-channels  "$BASE/sources/audio_channels.txt"  "$BASE/Downloads/Audio/%(uploader)s/%(artist&{} - |)s%(title)s.%(ext)s"
make_audio_config audio-playlists "$BASE/sources/audio_playlists.txt" "$BASE/Downloads/Audio/%(playlist_title)s/%(artist&{} - |)s%(title)s.%(ext)s"
