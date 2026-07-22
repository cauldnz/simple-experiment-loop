#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="simple-experiment-loop"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

install_for() {
  local target_dir="$1"
  local dest="$target_dir/$SKILL_NAME"
  
  mkdir -p "$target_dir"
  cp -r "$SOURCE_DIR" "$dest"
  # Clean up git and test bed from the installed skill so it's pure
  rm -rf "$dest/.git" "$dest/examples" "$dest/scripts"
  echo "✓ Installed $SKILL_NAME to $dest"
}

echo "Installing $SKILL_NAME..."

# Install for Copilot
install_for "$HOME/.copilot/skills"

# Install for Claude
install_for "$HOME/.claude/skills"

echo "Installation complete!"
