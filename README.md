# Easy Youtube-dl

Downloads videos and audio from YouTube channels and playlists, either on demand or on a schedule.

## Requirements

- `yt-dlp`, `deno`, and `ffmpeg`
- A POSIX shell (`sh`)

## Setup

1. Clone or copy this project folder.
2. From the project folder, run setup:

   ```bash
   sh scripts/setup.sh
   ```

3. Add URLs, one per line, to the files in `sources/`: `video_channels.txt`, `video_playlists.txt`, `audio_channels.txt`, and `audio_playlists.txt`.

## Running

Download everything:

```bash
sh scripts/nightly.sh
```

To run it automatically each night, add this line to your crontab (`crontab -e`), replacing the path with your project folder:

```bash
0 3 * * * cd /path/to/Easy-Youtube-dl && sh scripts/nightly.sh
```
