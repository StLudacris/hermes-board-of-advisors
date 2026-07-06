# Install Hermes Board of Advisors

This repo is designed for simple installation on a Hermes Agent server without requiring the user to understand Git.

## One-command install

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh | bash
```

This does four things:

1. installs the `hermes-board-of-advisors` skill,
2. installs the optional `hermes-board-ingest` skill,
3. installs the optional `hermes-challenge` skill,
4. creates starter board Markdown files at:

```text
~/.hermes/projects/board-of-advisors/
```

## Install only the board skill

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh | bash -s -- --no-ingest --no-challenge
```

## Choose a custom board directory

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh | bash -s -- --board-dir ~/.hermes/projects/my-business-board
```

## Overwrite existing starter files

By default, the installer keeps existing board files. To replace them with the current templates:

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh | bash -s -- --overwrite
```

## Preview without changing anything

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh | bash -s -- --dry-run
```

## Manual skill install commands

If you only want the skills and do not want starter board files created, run:

```bash
hermes skills install https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/skills/hermes-board-of-advisors/SKILL.md
```

Optional ingest skill:

```bash
hermes skills install https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/skills/hermes-board-ingest/SKILL.md
```

Optional challenge skill:

```bash
hermes skills install https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/skills/hermes-challenge/SKILL.md
```

## After installation

Start a new Hermes session or run `/reload-skills` if your interface supports it.

Then ask:

```text
Ask the board: should I launch this offer?
Challenge this launch plan before I build it.
```

If local board files exist, Hermes should use them. If they do not, the skill falls back to its built-in default adviser definitions.

## Security note

The one-command installer downloads a shell script from GitHub and runs it. That is convenient, but users should only run it from a repo they trust. To inspect first:

```bash
curl -fsSL https://raw.githubusercontent.com/StLudacris/hermes-board-of-advisors/main/install.sh
```
