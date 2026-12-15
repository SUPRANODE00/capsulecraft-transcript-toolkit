# Contributing

Thank you for volunteering. These rules keep the project useful and safe.

## What you may submit

- Transcripts of Erik Ivan Rivera's **own public** videos and posts.
- Caption files you retrieved yourself from those public sources, plus the cleaned `.txt`.
- Sidecar notes (`.notes.md`) recording source URL, retrieval date, presence-signal state (`PRESENT` / `CACHED` / `SIMULATED` / `UNAVAILABLE`), and state-in-absence (what was missing or unclear).
- Metadata envelopes following `metadata/schema.json` (coarse location only, e.g. city/region; never a street address).
- Improvements to scripts, docs, and the website.

## What you may not submit

- Personal information about any individual: addresses, phone numbers, emails, workplaces, identification numbers, or private messages.
- Material gathered by searching for private individuals by name, or dossiers about named people.
- Accusations beyond what an official public record states. If a court record is relevant, link only the official court/clerk page.
- Content that contacts, harasses, threatens, or encourages targeting any person.
- Claims that a chatbot is sentient, suffering, or a person. Model outputs are text to be filtered by human review.
- Credentials, API keys, tokens, or passwords of any kind.

## Naming

Put transcripts in `transcripts/` as plain text:

```text
YYYY-MM-DD_short-title.txt
YYYY-MM-DD_short-title.notes.md
YYYY-MM-DD_short-title.meta.json
```

## Review

Every pull request is reviewed by the maintainer. Interpretations produced by AI prompt chains must be labelled "creative brainstorming, not evidence" wherever they appear.

## Code safety

Read generated scripts line by line before running them. Test in a throwaway folder. Never run code you do not understand, and never paste credentials into a script, issue, or pull request.
