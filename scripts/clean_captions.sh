#!/usr/bin/env bash
# Clean a .vtt caption file into plain transcript text using cat, sed, awk.
# Usage: bash scripts/clean_captions.sh captions.vtt [transcript.txt]
set -euo pipefail
IN="${1:?Usage: clean_captions.sh <captions.vtt> [transcript.txt]}"
OUT="${2:-transcript.txt}"
cat "$IN"   | sed -e '/^WEBVTT/d' -e '/-->/d' -e '/^[0-9]*$/d' -e 's/<[^>]*>//g'   | awk 'NF && $0!=prev {print; prev=$0}' > "$OUT"
echo "Wrote: $OUT"
