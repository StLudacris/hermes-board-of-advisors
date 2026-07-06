#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="${REPO_OWNER:-StLudacris}"
REPO_NAME="${REPO_NAME:-hermes-board-of-advisors}"
BRANCH="${BRANCH:-main}"
RAW_BASE="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
BOARD_DIR="${BOARD_DIR:-$HERMES_HOME/projects/board-of-advisors}"
INSTALL_INGEST="${INSTALL_INGEST:-1}"
INSTALL_CHALLENGE="${INSTALL_CHALLENGE:-1}"
OVERWRITE="${OVERWRITE:-0}"
DRY_RUN="${DRY_RUN:-0}"

usage() {
  cat <<'USAGE'
Hermes Board of Advisors installer

Installs the Hermes Board of Advisors skills and creates starter local board files.

Usage:
  bash scripts/install.sh [options]

Options:
  --board-dir PATH       Board directory to create. Default: ~/.hermes/projects/board-of-advisors
  --no-ingest           Do not install the optional ingest skill
  --no-challenge        Do not install the optional challenge/preflight skill
  --overwrite           Overwrite existing board/adviser template files
  --dry-run             Print actions without changing files or installing skills
  -h, --help            Show this help

Environment variables:
  HERMES_HOME           Hermes home directory. Default: ~/.hermes
  BOARD_DIR             Board directory. Default: $HERMES_HOME/projects/board-of-advisors
  INSTALL_INGEST        1 or 0. Default: 1
  INSTALL_CHALLENGE     1 or 0. Default: 1
  OVERWRITE             1 or 0. Default: 0
  BRANCH                Git branch/tag to install from. Default: main
USAGE
}

log() { printf '%s\n' "$*"; }
run() {
  if [ "$DRY_RUN" = "1" ]; then
    printf '[dry-run] %q' "$1"
    shift || true
    for arg in "$@"; do printf ' %q' "$arg"; done
    printf '\n'
  else
    "$@"
  fi
}

while [ $# -gt 0 ]; do
  case "$1" in
    --board-dir)
      BOARD_DIR="${2:?--board-dir requires a path}"
      shift 2
      ;;
    --no-ingest)
      INSTALL_INGEST=0
      shift
      ;;
    --no-challenge)
      INSTALL_CHALLENGE=0
      shift
      ;;
    --overwrite)
      OVERWRITE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if ! command -v hermes >/dev/null 2>&1; then
  echo "Error: hermes command not found. Install Hermes Agent first: https://hermes-agent.nousresearch.com/docs" >&2
  exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "Error: curl command not found." >&2
  exit 1
fi

install_skill() {
  local url="$1"
  log "Installing skill: $url"
  if [ "$DRY_RUN" = "1" ]; then
    log "[dry-run] hermes skills install --yes $url"
  else
    hermes skills install --yes "$url"
  fi
}

download_file() {
  local rel="$1"
  local dest="$2"
  local url="${RAW_BASE}/${rel}"

  if [ -e "$dest" ] && [ "$OVERWRITE" != "1" ]; then
    log "Keeping existing file: $dest"
    return 0
  fi

  log "Writing: $dest"
  if [ "$DRY_RUN" = "1" ]; then
    log "[dry-run] mkdir -p $(dirname "$dest")"
    log "[dry-run] curl -fsSL $url -o $dest"
  else
    mkdir -p "$(dirname "$dest")"
    curl -fsSL "$url" -o "$dest"
  fi
}

log "Hermes Board of Advisors installer"
log "Repo: ${REPO_OWNER}/${REPO_NAME}@${BRANCH}"
log "Board directory: ${BOARD_DIR}"

install_skill "${RAW_BASE}/skills/hermes-board-of-advisors/SKILL.md"
if [ "$INSTALL_INGEST" = "1" ]; then
  install_skill "${RAW_BASE}/skills/hermes-board-ingest/SKILL.md"
fi
if [ "$INSTALL_CHALLENGE" = "1" ]; then
  install_skill "${RAW_BASE}/skills/hermes-challenge/SKILL.md"
fi

run mkdir -p "$BOARD_DIR/advisers" "$BOARD_DIR/sources/articles" "$BOARD_DIR/sources/youtube" "$BOARD_DIR/sources/books" "$BOARD_DIR/sources/notes" "$BOARD_DIR/notes"

download_file "skills/hermes-board-of-advisors/templates/board.md" "$BOARD_DIR/board.md"
for adviser in \
  product-strategist.md \
  business-growth-strategist.md \
  marketing-strategist.md \
  systems-architect.md \
  security-ops-reviewer.md \
  ai-development-adviser.md \
  brand-design-adviser.md; do
  download_file "skills/hermes-board-of-advisors/templates/advisers/$adviser" "$BOARD_DIR/advisers/$adviser"
done

if [ "$INSTALL_INGEST" = "1" ]; then
  download_file "skills/hermes-board-ingest/templates/source-note.md" "$BOARD_DIR/sources/source-note-template.md"
  download_file "skills/hermes-board-ingest/templates/adviser-update.md" "$BOARD_DIR/sources/adviser-update-template.md"
  if [ ! -e "$BOARD_DIR/ingest-log.md" ] || [ "$OVERWRITE" = "1" ]; then
    if [ "$DRY_RUN" = "1" ]; then
      log "[dry-run] create $BOARD_DIR/ingest-log.md"
    else
      printf '# Ingest Log\n\n' > "$BOARD_DIR/ingest-log.md"
    fi
  else
    log "Keeping existing file: $BOARD_DIR/ingest-log.md"
  fi
fi

log ""
log "Success: Hermes Board of Advisors skills installed."
log "Board files: $BOARD_DIR"
log "Next: start a new Hermes session or run /reload-skills if your interface supports it."
