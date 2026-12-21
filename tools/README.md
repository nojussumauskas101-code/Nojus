# Content team editing tools

Cloud environments forget installs between tasks. At the start of every editing task, install all 3 tools in one step (about 1 minute):

    bash /mnt/project-files/content-team/tools/setup_all.sh

Each tool also has its own setup script (below).

## 1. DeepFilterNet (cleans audio)
Removes background noise (hiss, fans, gym noise, room echo) from voice. Free, runs on CPU, very fast (an 8 sec clip takes under half a second).

Install (one step, ~5-60 sec):
    bash /mnt/project-files/content-team/tools/setup_deepfilternet.sh

Clean a video's audio (picture untouched, outputs input_clean.mp4):
    bash /mnt/project-files/content-team/tools/clean_audio.sh input.mp4 [output.mp4]
Works on audio files too (.wav, .mp3, .m4a).

Direct use: /opt/dfn/bin/deepFilter file_48khz.wav -o outdir
Options: --atten-lim-db 20  (only reduce noise by up to 20 dB, sounds more natural if full cleaning feels "too clean")

Gotchas (already handled in the script):
- Needs Python 3.11 (no build for 3.13) and torch 2.0.1 / torchaudio 2.0.2.
- The tool's own model download is blocked here; the script fetches the model from raw.githubusercontent.com.
- Feed it 48 kHz audio.

Tested 2026-12-21: pink-noise hiss cut from -24.8 dB to -48.4 dB; speech kept, pauses went fully quiet.
Before/after demo: samples/before_noisy.mp3, samples/after_cleaned.mp3


## 2. video-use (cuts, paces and joins clips)
A Claude Code skill plus helper scripts. You write a cut list (which clip, start, end) and `render.py` cuts each piece, adds tiny fades so cuts don't pop, joins them, and evens out loudness for social (-14 LUFS). Also: colour grade, burned-in captions, filmstrip + waveform pictures to check cuts.

Install:  bash /mnt/project-files/content-team/tools/setup_video_use.sh
Instructions for Claude: ~/video-use/SKILL.md (read before editing)

Cut and join (cut list example: templates/example_cut_list.json):
    /opt/vu/bin/python ~/video-use/helpers/render.py edit/edl.json -o edit/final.mp4 --no-subtitles
Check cuts visually:
    /opt/vu/bin/python ~/video-use/helpers/timeline_view.py edit/final.mp4 0 9 -o edit/tl.png
Paths in the cut list are relative to the cut list's folder. Put outputs in <footage folder>/edit/.

Auto-transcribe (finding ums, retakes, word timings, captions) uses ElevenLabs Scribe: needs a paid ElevenLabs API key and api.elevenlabs.io allowed in the environment. NOT set up yet. Without it, find cut points with silence detection:
    ffmpeg -i clip.mp4 -af silencedetect=n=-35dB:d=0.1 -f null - 2>&1 | grep silence_

Order for a talking video: clean_audio.sh each clip first, then cut with render.py.

Tested 2026-12-21: two vertical 1080x1920 clips, audio cleaned, an "um" cut out, joined into one 9.3 sec video in ~5 sec. Sample: samples/cut_and_joined.mp4

## 3. HyperFrames (animated text, motion graphics)
Write the animation as an HTML page (GSAP), HyperFrames renders it to MP4 frame by frame.

Install:  bash /mnt/project-files/content-team/tools/setup_hyperframes.sh
CLI:      export PATH=/opt/hf/node_modules/.bin:$PATH DO_NOT_TRACK=1
Rules for Claude: clone github.com/heygen-com/hyperframes and read skills/hyperframes/SKILL.md (+ references/types/vertical.md for reels)

Make a text hook (template: templates/text-hook/index.html, 1080x1920, black/green, 4 sec):
    hyperframes init myhook --skip-skills --skill=hyperframes
    cp templates/text-hook/index.html myhook/ ; mkdir -p myhook/assets
    cp /opt/hf/node_modules/gsap/dist/gsap.min.js myhook/assets/
    cd myhook && hyperframes check --json && hyperframes render -o hook.mp4

Gotchas:
- The starter page loads GSAP from cdn.jsdelivr.net, which is blocked here. Use the local copy in assets/ (as above).
- Skipped HyperFrames' "usage note" (it sends usage data to HeyGen). Ask Nojus before turning it on.
- Paid extras (HeyGen cloud render, AI voice/music) are not needed and not set up.
- Brand: black #000, green #1ED760 (placeholder green, swap for the exact brand hex when known), white. Own photos only, never AI images.

Tested 2026-12-21: 4 sec "STOP STARVING YOURSELF TO LOSE FAT" hook rendered in ~10 sec. Sample: samples/text_hook_black_green.mp4
