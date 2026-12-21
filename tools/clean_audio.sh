#!/usr/bin/env bash
# Clean the audio of a video (or audio file) with DeepFilterNet. Video picture is untouched.
# Usage: bash clean_audio.sh input.mp4 [output.mp4]
set -euo pipefail
IN="$1"; OUT="${2:-${IN%.*}_clean.${IN##*.}}"
T=$(mktemp -d)
ffmpeg -y -loglevel error -i "$IN" -vn -ac 1 -ar 48000 "$T/a.wav"   # DFN wants 48 kHz
/opt/dfn/bin/deepFilter "$T/a.wav" -o "$T" >/dev/null 2>&1
CLEAN="$T/a_DeepFilterNet3.wav"
if ffprobe -v error -select_streams v -show_entries stream=index -of csv=p=0 "$IN" | grep -q .; then
  ffmpeg -y -loglevel error -i "$IN" -i "$CLEAN" -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k "$OUT"
else
  ffmpeg -y -loglevel error -i "$CLEAN" "$OUT"
fi
rm -rf "$T"; echo "Cleaned: $OUT"
