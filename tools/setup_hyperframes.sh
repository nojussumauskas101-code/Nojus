#!/usr/bin/env bash
# One-step install of HyperFrames (animated text and motion graphics, HTML -> MP4).
# Usage: bash /mnt/project-files/content-team/tools/setup_hyperframes.sh
# Result: `hyperframes` CLI in /opt/hf/node_modules/.bin, gsap copy at /opt/hf/node_modules/gsap/dist/gsap.min.js
set -euo pipefail
HF=/opt/hf
node -e 'const [a,b]=process.versions.node.split(".").map(Number); process.exit(a>22||(a==22&&b>=19)?0:1)' \
  || { echo "Needs Node.js 22.19+"; exit 1; }
mkdir -p "$HF"; cd "$HF"; [ -f package.json ] || npm init -y >/dev/null
npm i -s --no-fund --no-audit hyperframes gsap@3 >/dev/null
export PATH="$HF/node_modules/.bin:$PATH" DO_NOT_TRACK=1
command -v google-chrome >/dev/null || command -v chromium >/dev/null || hyperframes browser ensure || true
hyperframes doctor --json | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const j=JSON.parse(s);console.log(j.renderReady?"HyperFrames ready: "+"/opt/hf"+"/node_modules/.bin/hyperframes":"HyperFrames NOT render-ready, run: hyperframes doctor");process.exit(j.renderReady?0:1)})'
