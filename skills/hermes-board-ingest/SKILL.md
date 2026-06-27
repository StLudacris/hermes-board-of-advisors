---
name: hermes-board-ingest
description: Use when the user wants to ingest articles, videos, books, transcripts, notes, or other source material into a Hermes Board of Advisors as source notes and adviser updates.
version: 1.0.0
author: Joshua Hilton / Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [adviser-board, ingestion, source-notes, knowledge-management, decision-support]
    related_skills: [hermes-board-of-advisors]
---

# Hermes Board Ingest

## Overview

Use this optional companion skill to turn source material into structured notes for a Hermes Board of Advisors.

Sources may include articles, YouTube transcripts, books, podcasts, meeting notes, frameworks, customer research, or the user's own reflections. The purpose is not to imitate the source. The purpose is to extract useful principles, decision rules, cautions, examples, and taste/preferences that can improve adviser judgment.

This skill should be installed separately from the core board skill so a new Hermes server can start simple and add ingestion only when needed.

## When to Use

Use when the user asks things like:

- "Ingest this into the board."
- "Add this video/article/book to the board."
- "Use this source to improve the Marketing Strategist."
- "Turn these notes into adviser updates."
- "What board member should this influence?"

Do not use when:

- the user only wants a summary,
- the source is unrelated to recurring decisions,
- the user has not authorized writing local board files,
- the source is private/sensitive and the storage location is unclear.

## Recommended Board Storage

Use the board location chosen by the server/user. A default layout is:

```text
~/.hermes/projects/board-of-advisors/
  board.md
  advisers/
  sources/
    articles/
    youtube/
    books/
    notes/
  ingest-log.md
```

Never assume this exact path if the local Hermes server uses a different board location. Inspect or ask before writing.

## Procedure

1. **Identify the source.** Capture title, author/creator, URL or citation, date accessed, source type, and user-provided context.
2. **Extract practical value.** Focus on principles, decision rules, examples, warnings, heuristics, and language patterns.
3. **Map to adviser roles.** Decide which existing adviser profiles the source should influence.
4. **Do not invent support.** If the source does not say something, do not attribute it to the source.
5. **Separate source note from adviser update.** Keep raw/source-specific notes in `sources/`; add distilled changes to adviser files only when useful.
6. **Ask before writing.** Ingestion modifies local board knowledge. Get explicit permission before creating or editing files.
7. **Log the ingest.** If writing, append a concise line to `ingest-log.md` with source, affected advisers, and date.

## Source Note Format

Use `templates/source-note.md` as the default shape.

A good source note includes:

- metadata,
- short summary,
- useful principles,
- quotes or paraphrases,
- adviser relevance,
- cautions,
- follow-up questions.

## Adviser Update Format

Use `templates/adviser-update.md` when proposing changes to an adviser file.

Keep adviser updates concise. Adviser profiles should remain usable at decision time; do not turn them into giant transcript dumps.

## Source Influence Rules

- Sources are influences, not adviser identities.
- Do not impersonate public figures.
- Do not claim a person would say something unless directly supported.
- Prefer extracted principles over stylistic mimicry.
- Label uncertainty.
- Preserve the user's own preference notes separately from source claims.

## Write Permission Rules

Before writing to board files, summarize:

- target files,
- source being ingested,
- advisers affected,
- expected effect,
- risk of overfitting or clutter.

Then ask for explicit permission.

## Common Pitfalls

1. **Dumping too much source text into adviser files.** Keep source notes separate; adviser profiles need distilled judgment.
2. **Mistaking charisma for truth.** Extract useful principles; do not worship the source.
3. **Creating duplicate adviser lenses.** First ask whether an existing adviser can absorb the source.
4. **Writing without permission.** Ingestion changes persistent board knowledge.
5. **Losing provenance.** Every source note should preserve where it came from.
6. **Overfitting the board to one source.** One strong source may still be wrong for the user's context.

## Verification Checklist

- [ ] Source metadata is captured.
- [ ] Practical principles are separated from summary.
- [ ] Affected advisers are named.
- [ ] Unsupported claims are not attributed to the source.
- [ ] Source notes and adviser updates are separate.
- [ ] User explicitly approved any file writes.
- [ ] Ingest log was updated if files were changed.
