#!/usr/bin/env bash
# Point Claude Code's per-project memory folder at the versioned memory/ folder in this repo,
# so the symlink survives devcontainer rebuilds (~/.claude is recreated, the repo is not).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT_KEY="$(printf '%s' "$ROOT" | sed 's/[^A-Za-z0-9]/-/g')"
TARGET="$HOME/.claude/projects/$PROJECT_KEY/memory"

mkdir -p "$ROOT/memory" "$(dirname "$TARGET")"
if [ -L "$TARGET" ]; then
  exit 0
fi
if [ -d "$TARGET" ]; then
  # Keep anything written locally before the link existed, without overwriting repo notes.
  cp -n "$TARGET"/* "$ROOT/memory/" 2>/dev/null || true
  rm -rf "$TARGET"
fi
ln -s "$ROOT/memory" "$TARGET"
echo "Linked $TARGET -> $ROOT/memory"
