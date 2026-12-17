# Capsulecraft Transcript Toolkit

A volunteer collaboration repository for collecting, cleaning, and interpreting transcripts of Erik Ivan Rivera's own public videos and posts, under the D3M13N 𖤐 CAPSULECRAFT project.

**Live site (after GitHub Pages is enabled):** https://supranode00.github.io/capsulecraft-transcript-toolkit/

## Purpose

This project turns public captions into structured, reviewable material:

1. **Discover** — find a public video/post by Erik Ivan Rivera / D3M13N CAPSULECRAFT.
2. **Attach** — add its transcript under `transcripts/` with source metadata.
3. **Clean** — normalize captions with `cat`, `sed`, and `awk`.
4. **Interpret** — run the three-step prompt chain in `prompts/chain.md`.
5. **Build** — turn interpretations into training-module strategies or repository potentials, reviewed by a human before anything is run.

AI interpretations are creative brainstorming and symbolic/metaphorical readings. They are **not evidence**, not proof about any person or system, and not a substitute for primary records.

## Symbolic architecture vocabulary

Erik's project language is preserved here as design vocabulary, labelled symbolic:

- **Geographical parameter encapsulation** — a metadata envelope for a transcript: optional coarse location context (city/region only, never a private address), source platform, date, and consent state. See `metadata/schema.json`.
- **Side-attached endpoint from the negative space** — a sidecar annotation file that sits beside a transcript (same basename, `.notes.md`) holding what is absent, unclear, or unverified, instead of editing the transcript itself.
- **Presence-signal / signal-presence** — a status label for source availability: `PRESENT`, `CACHED`, `SIMULATED`, or `UNAVAILABLE`.
- **State-in-absence** — the explicit record of what could not be retrieved (missing captions, private post, dead link), kept in the sidecar rather than guessed.
- **Filter** — separating wanted model outputs from unwanted ones is done by human review against `CONTRIBUTING.md`, not by automated claims about a chatbot's inner life.

## Quick start (Termux / terminal)

Download captions for a playlist:

```bash
yt-dlp --write-auto-subs --skip-download --sub-langs en -o "%(playlist_index)s-%(title)s" "https://www.youtube.com/playlist?list=PLjiwO3ibGgPsfiwe4gR4o5SO-OrLK22S3"
```

Clean a caption file:

```bash
cat captions.vtt | sed -e '/^WEBVTT/d' -e '/-->/d' -e '/^[0-9]*$/d' -e 's/<[^>]*>//g' | awk 'NF && $0!=prev {print; prev=$0}' > transcript.txt
```

Or use the scripts:

```bash
bash scripts/fetch_playlist.sh "<playlist-or-video-url>"
bash scripts/clean_captions.sh captions.vtt transcript.txt
```

## Prompt chain

1. "Interpret the following copy/paste into symbolic and metaphorical concepts."
2. "Interpret into architectural developer dialects."
3. "Show me the source code scripts with instructions to create a training module strategy, or repository potentials to advocate the details in the description."

Full text and safety notes: `prompts/chain.md`. Run generated code only after reading it line by line, in a throwaway folder, using MATLAB console, Termux, a terminal, or browser developer tools as appropriate.

## Ground rules

See `CONTRIBUTING.md`. In short: only Erik's own public material, no personal information about anyone, no contacting or accusing named individuals, official records only from official sources, and every interpretation labelled as brainstorming.

## Attribution

Erik Ivan Rivera, DBA D3M13N 𖤐 CAPSULECRAFT.

## Reason of claim and focus

The MaHaBone presentation is the reason of claim and focus for this project: https://muse.ai/s/mahabone-oxq6xmkyix0xdyxw/4r3HZJQD_DZ8F7pre9h1w22uJeE2g6lk6P8IgIUxYfA

## Discovery tags

`capsulecraft` · `d3m13n` · `transcript` · `captions` · `yt-dlp` · `volunteer` · `open-source` · `houston` · `blacklight` · `zenith-axis` · `z-status-wardrobe` · `metadata` · `prompt-chain` · `termux` · `gallery` · `wardrobe` · `houston-satanic-council`

HoustonSatanicCouncil.com (owner: Erik Ivan Rivera, DBA D3M13N 𖤐 CAPSULECRAFT) is under construction and routes to https://houstonsataniccouncil.macaly.app/

## Announcement — Advocates & Game Developers

Advocates and game developers: contact Erik Ivan Rivera, DBA D3M13N 𖤐 CAPSULECRAFT, via **GitHub Issues** — https://github.com/SUPRANODE00/capsulecraft-transcript-toolkit/issues (no email/phone published). Collaborate on DRIE v1.0 bot-head dual-rotational engine, CELL site simulator modules (own-device, consent-gated, simulated), D3MON REVOLUTIONS POV game, and statement-architecture dialects for advocacy. Full text + sanitized threat model (Erik's report, UNVERIFIED, simulated, no named allegations): [ANNOUNCEMENT.md](ANNOUNCEMENT.md).
