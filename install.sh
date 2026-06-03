#!/usr/bin/env sh
# Install the journal and therapy skills into ~/.claude/skills.
# Copies (does not symlink) so each installed skill is self-contained.
# Safe to re-run: it refreshes the installed copies.
set -eu

SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

mkdir -p "$DEST"

for skill in journal therapy; do
  if [ ! -d "$SRC/$skill" ]; then
    echo "error: $SRC/$skill not found" >&2
    exit 1
  fi
  rm -rf "$DEST/$skill"
  cp -R "$SRC/$skill" "$DEST/$skill"
  echo "installed: $DEST/$skill"
done

echo
echo "Done. Start a new Claude Code session, then use /journal or /therapy."
echo "Memory lives at ${CLAUDE_JOURNAL_DIR:-$HOME/.journal} and is shared with the claude-journal CLI."
