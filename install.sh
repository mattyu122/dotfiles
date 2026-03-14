#!/usr/bin/env bash
# install.sh — Set up Claude Code dotfiles on a new machine.
# Creates a symlink ~/.claude -> ~/dotfiles/.claude
# so all changes are automatically tracked in git.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_SOURCE="$DOTFILES_DIR/.claude"
CLAUDE_TARGET="$HOME/.claude"

echo "Installing dotfiles from: $DOTFILES_DIR"

# Back up existing ~/.claude if it's a real directory (not already a symlink here)
if [ -d "$CLAUDE_TARGET" ] && [ ! -L "$CLAUDE_TARGET" ]; then
    BACKUP="$HOME/.claude.backup.$(date +%Y%m%d_%H%M%S)"
    echo "Backing up existing ~/.claude to $BACKUP"
    mv "$CLAUDE_TARGET" "$BACKUP"
    echo "  ✓ Backed up to $BACKUP"
fi

# Remove existing symlink if it points elsewhere
if [ -L "$CLAUDE_TARGET" ]; then
    existing=$(readlink "$CLAUDE_TARGET")
    if [ "$existing" != "$CLAUDE_SOURCE" ]; then
        echo "Removing old symlink: $CLAUDE_TARGET -> $existing"
        rm "$CLAUDE_TARGET"
    else
        echo "✓ ~/.claude already symlinked correctly"
        exit 0
    fi
fi

# Create the symlink
ln -s "$CLAUDE_SOURCE" "$CLAUDE_TARGET"
echo "✓ Symlinked ~/.claude -> $CLAUDE_SOURCE"
echo ""
echo "Done. Restart Claude Code to load the new config."
