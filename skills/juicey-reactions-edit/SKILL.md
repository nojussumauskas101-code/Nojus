---
name: juicey-reactions-edit
description: Juicy Reactions Edit. Use when Nojus says "edit this with Juicy Reactions Edit" (or juicey reactions edit). Edits JuiceyFitness "Fire or Flop" reaction reels (another creator's recipe video cut back and forth with Nojus reacting and taste-testing). Use to build a fresh reaction video from the original video plus Nojus's reaction recording, or to make 6 different trial reel versions of a reaction video that's already been made.
---

# Juicy Reactions Edit (draft, refine after first real test)

Nojus (@juiceyfitness, online fat loss coach) posts a series called **FIRE 🔥 OR FLOP 🗑️**.
He takes another creator's high protein recipe video, makes the recipe himself, and reacts.
The edit flips between their video and him: their clip, him, their clip, him. Every switch
is a pattern interrupt that keeps people watching. It ends with him tasting it and giving
the verdict: fire or flop.

Before any edit, read `05 Brand Assets\brand-rules.md`. Brand rules that always apply:
- Colours: black, white and green only. Never pink.
- Own footage only. Never AI images or AI made people.
- No kg/lbs promises, no fake urgency, no calorie tracking talk aimed at clients.
- Always credit the original creator.
- Never post or schedule anything. Nojus posts everything himself.

## Folders (OneDrive)

Base: `%USERPROFILE%\OneDrive\JuiceyFitness Content\`
- `01 Raw Footage\` inputs. One folder per episode, e.g. `01 Raw Footage\EP15 Cookie Dough Bowl\`
  with `original.mp4` (the other creator's video) and `reaction.mp4` (Nojus). Ask if names differ.
- `02 Working Files\<episode>\` all temp files, cut lists, transcripts, stills.
- `03 Finished - Trial Reels\<episode>\` trial versions (`EP15_v1_...mp4` to `EP15_v6_...mp4`).
- `04 Finished - Main Videos\<episode>\` the main reaction reel.
- `05 Brand Assets\` brand-rules.md, fonts, music.
- `06 Scripts and Ideas\` hooks and caption ideas.
- `07 Archive\` old posted videos (source for trial re-edits).

Never overwrite or delete anything in 01 or 07. Write only to 02, 03, 04.

## Tools (installed on this PC)
- **ffmpeg** for stills, trims, crops, zooms, stacking, final encode.
- **DeepFilterNet** to clean Nojus's voice (run on `reaction.mp4` only, never the original creator's audio).
- **video-use** to cut and join from a cut list (`render.py`), even out loudness (-14 LUFS), and make
  timeline pictures to check cuts. Read its SKILL.md before using it.
- **HyperFrames** for the animated text hook at the start (black/green template).
- Word timings for captions: ElevenLabs Scribe through video-use if a key is set. If not, use
  faster-whisper locally (`pip install faster-whisper`, model `small`, `word_timestamps=True`).
  Tell Nojus if you install it.
If a tool is missing, say which one and how to install it. Don't guess.

## Rule number 1: every reaction goes right after the line it answers

This matters more than anything else. Nojus reacts to specific things the other creator says or does.
His clip must come straight after that exact moment, never before it and never somewhere random.
Example: original says "and this has 90 grams of protein", then cut to Nojus: "90 grams of protein? Really?"

How to match them:
1. Transcribe both videos with word timings.
2. For each Nojus clip (or each chunk of `reaction.mp4` between pauses), find the line in the original it answers:
   - Same words or numbers repeated ("90 grams", "cheese", "blend chicken") are the strongest match.
   - Otherwise match by what's on screen at that step (him adding the same ingredient, doing the same step).
   - Nojus usually films in the same order as the original, so matches should go forward in time.
3. Cut the original right after that line ends (or after the action finishes), then play his reaction.
   Never cut the original mid-word.
4. Write the matches in `02 Working Files\<episode>\match_list.txt`: original time + line -> Nojus time + line.
   If a reaction has no clear match, put it in the "unsure" list at the bottom and ask Nojus, don't guess.

## The style (copy the example he gave as close as possible)
- Vertical 1080x1920, 25 or 30 fps. Length 30-50 sec.
- **Open on the original creator's hook** (first 1.5-2 sec of their video, the "what happens if you..." line).
- **First cut to Nojus at about 2 sec** with a short, punchy reaction (one or two words: "PARDON?", "NO WAY",
  "THIS IS WRONG"). Keep the first reaction under 1 sec. This is the main pattern interrupt.
- Then alternate. Original clips 1-3 sec each (just the key steps: ingredients going in, mixing, oven).
  Nojus clips 1-4 sec each, him copying the recipe and commenting.
  Aim for a switch every 1.5-3 sec in the first 15 sec.
- Mid point: show the original creator's result and macros line (their "50g protein, 370 calories" moment).
- **Last 40-50% is Nojus**: the tasting and the verdict (FIRE or FLOP, score out of 10). Fewer cuts here,
  but trim every pause, um and retake so it never drags.
- Keep the original creator's own burned-in captions as they are. Don't cover them.
- Text hook: same place as the example, centred, middle of the frame (around 40-55% down), not at the top.
  On the original's part the hook is usually their own caption; if a text hook is added, it goes in that same spot.
- **Captions on Nojus only**: one word at a time (two max for short words), UPPERCASE, heavy bold font
  (Montserrat ExtraBold/Black or similar), white with a thin black outline or soft shadow,
  centred, at about 55-60% down the frame (chest height, clear of his face and the food).
  Put key words (FIRE, FLOP, the protein number, the score) in brand green `#1ED760`
  (swap for the exact brand hex if brand-rules.md has one).
- Audio: both sides at the same loudness. Duck the original's music under Nojus when he talks.
  No extra music unless Nojus asks.
- Cuts: hard cuts, no fancy transitions. A small zoom punch-in (105-110%) on Nojus for big reactions is fine.

## Mode A: fresh reaction video (2 inputs)

1. Find `original.mp4` and `reaction.mp4`. Check length, size, fps with ffprobe.
2. Clean Nojus's audio with DeepFilterNet. Leave the original's audio alone.
   His reaction recording is raw and long. Clean it up fully before building anything:
   cut every dead space, long pause, um/ah, false start, retake (keep only the best take, usually the last),
   mistakes, and the bits before/after he talks (reaching for the camera, setting up).
   Keep natural reactions (laughs, "what?!", faces while tasting) even if there are no words.
   Save the cleaned version as `02 Working Files\<episode>\reaction_clean.mp4` and use that for everything after.
3. Transcribe both (word timings). Save to `02 Working Files\<episode>\`.
4. Make the match list (Rule number 1). Every Nojus clip gets placed after the line it answers.
5. Pick the beats:
   - original: hook line, each ingredient/step, result + macros line.
   - Nojus: first reaction, comments while copying, tasting, verdict, score.
   Cut ums, retakes, long pauses, and dead air before he speaks.
6. Write the cut list (video-use format), alternating sources as in the style above. Scale both to 1080x1920
   (crop to fill, never black bars).
7. Render, then make captions for Nojus's parts only from the word timings, and burn them in.
8. Optional: 2-3 sec text hook card from HyperFrames only if Nojus asks (his posts open on the original's hook).
9. Check (see checklist). Export to `04 Finished - Main Videos\<episode>\<EP>_main.mp4`.
10. Write the post caption into `<EP>_caption.txt` next to the video, in his format:
   `FIRE🔥 OR FLOP🗑️ EPISODE <n>: <RECIPE NAME> <emoji>`, then Ingredients, Macros, Recipe steps,
   an optional comment keyword line ("Comment “CHICKEN” and I'll send you my 10 high protein chicken recipes"),
   and last line `Original creator: @<handle>`. Ask Nojus for the handle and macros if you can't see them.
   Use what's in the video; don't invent numbers.

## Mode B: trial reel versions (6 versions of one done video)

Input: a finished reaction video (from `07 Archive\` or `04 Finished - Main Videos\`), plus the raw files if they exist
(raw files give far better versions).

Instagram trial reels go to non-followers first. Near-copies can get flagged as unoriginal or reused content,
so each version must be **really different**, not just a filter. Change at least 3 of these per version,
and never give two versions the same opening 3 seconds:

1. **Opening moment**: start on the original's hook / start on Nojus's first reaction / start on the taste test
   ("this is either fire or a flop...") / start on the result shot with macros.
2. **Text hook on screen (first 2-3 sec)**, in black/green. Examples: "Fire or flop?",
   "50g protein... but is it actually nice?", "I tried the viral <recipe>", "Would you eat this?".
   No weight loss promises, no "lose 5kg" type lines.
3. **Cut order and length**: a short 20-25 sec cut (fastest switches) vs the full 40-50 sec cut.
4. **Caption style**: single word white/green / two-word lines / green box behind words. Same font.
5. **Framing**: 105-115% punch-in on Nojus, different crop on the original, or split screen
   (original top, Nojus bottom) for one version only.
6. **Verdict reveal**: show the score early ("8/10... here's why") vs hold it to the end.
7. **Audio**: original audio vs a quiet music bed from `05 Brand Assets\` (only royalty free tracks he has).

Steps:
1. Watch the source (take stills every 0.5 sec, read the transcript) and list its beats with times.
2. Write a short plan table: version, opening, text hook, length, caption style, framing, verdict timing.
   Show it to Nojus if he's around; otherwise go ahead.
3. Build each version with its own cut list. Strip old burned-in captions only if raw files exist;
   otherwise keep the old captions and change the other things (don't stack two caption layers on Nojus).
4. Export to `03 Finished - Trial Reels\<episode>\<EP>_v<n>_<short-name>.mp4`
   (e.g. `EP14_v2_taste-first.mp4`) plus `<EP>_trial_plan.txt` listing what changed in each.
5. Each version still credits the original creator in its caption file.

## Checklist before saying it's done
- [ ] 1080x1920, plays start to end, no black frames or black bars, no frozen frames.
- [ ] Every Nojus reaction comes straight after the exact line or moment it answers (check match_list.txt).
- [ ] First cut to Nojus by about 2 sec; first 15 sec switches every 1.5-3 sec.
- [ ] No ums, retakes or dead pauses left in Nojus's parts.
- [ ] Captions match his words, sit at chest height, never cover his face, the food or the original's captions.
- [ ] Only black, white, green. No pink anywhere.
- [ ] Loudness even (~-14 LUFS), no clipping, no sudden jumps between sources.
- [ ] Caption file has `Original creator: @handle`.
- [ ] No kg promises, fake urgency or calorie tracking advice in text or captions.
- [ ] Trial mode: 6 versions, all with different first 3 sec, plan file saved.
- [ ] Tell Nojus the full paths of every file made. Never post or schedule anything.

## What's worked so far (Metricool, 21 Nov to 21 Dec 2026)
- Best: EP14 Cookie Dough Smoothie Bowl, 8.3K views, 274 saves, lowest skip rate (42%).
  Then EP10 Chicken Fried Rice (4.1K and 3.1K) and EP9 2 Min Protein Brownie (3.6K).
- Fire or Flop reaction reels beat his plain recipe reels (yogurt bowl posts got 0.4-1.5K).
- The same episode posted again gets very different results (EP14: 8.3K vs 1.9K), so trial versions are worth it.
- Sweet/dessert recipes and big protein numbers save best. Skip rate is 42-58%, so the first 3 sec matter most.
Update this section when new stats come in.
