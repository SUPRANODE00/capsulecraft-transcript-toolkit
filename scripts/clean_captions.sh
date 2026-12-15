#!/usr/bin/env bash
# Clean a .vtt or .srt caption file into plain transcript text using cat, sed, awk.
# Usage: bash scripts/clean_captions.sh captions.vtt [transcript.txt]
set -euo pipefail
IN="${1:?Usage: clean_captions.sh <captions.vtt|captions.srt> [transcript.txt]}"
OUT="${2:-transcript.txt}"
cat "$IN" \
  | sed -e 's/\r$//' \
        -e '/^WEBVTT/d' \
        -e '/-->/d' \
        -e '/^[0-9][0-9]*$/d' \
        -e 's/<[^>]*>//g' \
        -e 's/&nbsp;/ /g' -e 's/&quot;/"/g' -e "s/&#39;/'/g" -e "s/&apos;/'/g" \
        -e 's/&lt;/</g' -e 's/&gt;/>/g' -e 's/&amp;/\&/g' \
  | awk 'NF && $0!=prev {print; prev=$0}' > "$OUT"
echo "Wrote: $OUT"
