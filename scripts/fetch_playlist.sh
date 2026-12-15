#!/usr/bin/env bash
# Download public captions (no video) for a YouTube video or playlist.
# Usage: bash scripts/fetch_playlist.sh "<url>" [output-dir]
set -euo pipefail
URL="${1:?Usage: fetch_playlist.sh <url> [output-dir]}"
OUT="${2:-captions}"
mkdir -p "$OUT"
yt-dlp --write-auto-subs --write-subs --skip-download --sub-langs en   -o "$OUT/%(playlist_index)s-%(title)s" "$URL"
echo "Captions saved under: $OUT"
