# Hermes Board of Advisors

Reusable Hermes skills and Markdown templates for creating a role-based advisory board inside a Hermes Agent installation.

The board is meant to help a user ask better strategy, product, business, marketing, operations, design, and AI-development questions. It is not a celebrity impersonation system. Named people, books, videos, and articles can become source influences later, but the board itself speaks through practical adviser roles.

## Quick install

For most Hermes users, use the automatic installer:

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/scripts/install.sh | bash
```

This installs both skills and creates starter board files at:

```text
~/.hermes/projects/board-of-advisors/
```

After installing, start a new Hermes session or run `/reload-skills` if your interface supports it.

For options like custom board directory, dry run, or board-only install, see [`INSTALL.md`](INSTALL.md).

## Skills in this repo

### `hermes-board-of-advisors`

The core advisory-board skill.

It provides:

- a default generic board roster,
- adviser selection rules,
- answer format,
- add-an-adviser criteria,
- role-based grounding rules,
- starter Markdown templates.

### `hermes-board-ingest`

An optional companion skill for turning source material into adviser notes.

It provides:

- a safe ingestion workflow,
- source-note templates,
- adviser-update templates,
- rules for treating sources as influences rather than identities.

The ingest skill is intentionally separate so a new Hermes server can start with the basic board and only add ingestion when needed.

## Manual install

Install the board skill only:

```bash
hermes skills install https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/skills/hermes-board-of-advisors/SKILL.md
```

Optional: install the ingest skill too:

```bash
hermes skills install https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/skills/hermes-board-ingest/SKILL.md
```

## Recommended local board location

Each Hermes server can keep its own board files wherever appropriate. The installer uses this default:

```text
~/.hermes/projects/board-of-advisors/
  board.md
  advisers/
    product-strategist.md
    business-growth-strategist.md
    marketing-strategist.md
    systems-architect.md
    security-ops-reviewer.md
    ai-development-adviser.md
    brand-design-adviser.md
  sources/
  notes/
```

## Philosophy

A useful board should:

1. stay role-based,
2. expose disagreement,
3. name missing information,
4. end with a practical recommendation,
5. evolve only when a new adviser lens is truly needed.

A board that always agrees is decoration. A board that always argues is noise. The goal is disciplined judgment.
