# JuiceyFitness content team

This is the home for the JuiceyFitness content team. Claude does the work:

1. **Content research** – finds what's working in fat loss content and turns it into video ideas.
2. **Scripter** – writes hooks and scripts in Nojus's voice.
3. **Trial reel editor** – edits short test reels (Instagram trial reels).
4. **Main video editor** – edits the main videos.
5. **Performance guide** – checks how posts did and says what to make more or less of.

Brand rules live in "JF Master Brain - Read This First" (Google Drive > Juiceyfitness Business > 10 AI). Read it before any content work.

## What's in here

- `tools/` – editing tools and their setup scripts. See [tools/README.md](tools/README.md).

## Starting an editing task

Cloud computers forget installed tools between tasks, so set them up first every time:

    bash tools/setup_deepfilternet.sh

Then, for example, clean the background noise out of a video:

    bash tools/clean_audio.sh input.mp4

New tools get their own setup script in `tools/` and a line in `tools/README.md`.
