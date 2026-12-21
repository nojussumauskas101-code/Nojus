# Content team editing tools

Cloud environments forget installs between tasks. Run the setup script at the start of any editing task.

## 1. DeepFilterNet (cleans audio)
Removes background noise (hiss, fans, gym noise, room echo) from voice. Free, runs on CPU, very fast (an 8 sec clip takes under half a second).

Install (one step, ~5-60 sec):
    bash tools/setup_deepfilternet.sh

Clean a video's audio (picture untouched, outputs input_clean.mp4):
    bash tools/clean_audio.sh input.mp4 [output.mp4]
Works on audio files too (.wav, .mp3, .m4a).

Direct use: /opt/dfn/bin/deepFilter file_48khz.wav -o outdir
Options: --atten-lim-db 20  (only reduce noise by up to 20 dB, sounds more natural if full cleaning feels "too clean")

Gotchas (already handled in the script):
- Needs Python 3.11 (no build for 3.13) and torch 2.0.1 / torchaudio 2.0.2.
- The tool's own model download is blocked here; the script fetches the model from raw.githubusercontent.com.
- Feed it 48 kHz audio.

Tested 2026-12-21: pink-noise hiss cut from -24.8 dB to -48.4 dB; speech kept, pauses went fully quiet.
Before/after demo: samples/before_noisy.mp3, samples/after_cleaned.mp3
