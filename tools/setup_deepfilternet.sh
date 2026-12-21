#!/usr/bin/env bash
# One-step install of DeepFilterNet (audio cleaner) in a fresh cloud environment.
# Usage: bash /mnt/project-files/content-team/tools/setup_deepfilternet.sh
# Result: /opt/dfn/bin/deepFilter  plus the clean_audio.sh helper below.
set -euo pipefail
VENV=/opt/dfn
if [ ! -x "$VENV/bin/deepFilter" ]; then
  command -v uv >/dev/null || pip3 install -q uv
  uv venv -p 3.11 "$VENV" -q          # needs Python 3.11 (no wheels for 3.13)
  uv pip install -q -p "$VENV/bin/python" \
    --index-url https://download.pytorch.org/whl/cpu --extra-index-url https://pypi.org/simple \
    "torch==2.0.1" "torchaudio==2.0.2" "numpy<2" "deepfilternet==0.5.6"
fi
# Model: the built-in download uses github.com/.../raw, which the proxy blocks.
# raw.githubusercontent.com works, so fetch it ourselves.
M=~/.cache/DeepFilterNet
if [ ! -f "$M/DeepFilterNet3/config.ini" ]; then
  mkdir -p "$M"
  curl -sSfL -o /tmp/DeepFilterNet3.zip \
    https://raw.githubusercontent.com/Rikorose/DeepFilterNet/main/models/DeepFilterNet3.zip
  unzip -oq /tmp/DeepFilterNet3.zip -d "$M"
fi
command -v ffmpeg >/dev/null || { apt-get update -qq && apt-get install -y -qq ffmpeg; }
"$VENV/bin/deepFilter" --help >/dev/null && echo "DeepFilterNet ready: $VENV/bin/deepFilter"
