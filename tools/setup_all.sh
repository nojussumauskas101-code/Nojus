#!/usr/bin/env bash
# Install all 3 editing tools in one go. Run at the start of every editing task.
# Usage: bash /mnt/project-files/content-team/tools/setup_all.sh
D="$(cd "$(dirname "$0")" && pwd)"; ok=0
for s in setup_deepfilternet.sh setup_video_use.sh setup_hyperframes.sh; do bash "$D/$s" || { echo "FAILED: $s"; ok=1; }; done
exit $ok
