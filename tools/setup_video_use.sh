#!/usr/bin/env bash
# One-step install of video-use (cuts, paces and joins clips from a cut list).
# Usage: bash /mnt/project-files/content-team/tools/setup_video_use.sh
# Result: repo at ~/video-use, Python env at /opt/vu, skill linked at ~/.claude/skills/video-use
set -euo pipefail
DIR=~/video-use; VENV=/opt/vu
[ -d "$DIR/.git" ] || GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 https://github.com/browser-use/video-use "$DIR"
command -v uv >/dev/null || pip3 install -q uv
[ -x "$VENV/bin/python" ] || uv venv -q -p 3.11 "$VENV"
uv pip install -q -p "$VENV/bin/python" requests librosa matplotlib pillow numpy
command -v ffmpeg >/dev/null || { apt-get update -qq && apt-get install -y -qq ffmpeg; }
mkdir -p ~/.claude/skills && ln -sfn "$DIR" ~/.claude/skills/video-use
"$VENV/bin/python" "$DIR/helpers/render.py" --help >/dev/null && echo "video-use ready: $VENV/bin/python $DIR/helpers/render.py"
[ -n "${ELEVENLABS_API_KEY:-}" ] || echo "  note: no ELEVENLABS_API_KEY, so auto-transcribe (transcribe.py) is off. Cutting/joining works."
