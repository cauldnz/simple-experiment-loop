#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="simple-experiment-loop"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FORCE=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--force) FORCE=true ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
  shift
done

install_for() {
  local target_dir="$1"
  local agent_type="$2"
  local dest="$target_dir/$SKILL_NAME"
  
  if [ -d "$dest" ]; then
    if [ "$FORCE" != true ]; then
      echo "Destination already exists: $dest"
      echo "Use -f or --force to overwrite."
      return 1
    fi
    echo "Overwriting existing installation at $dest"
    rm -rf "$dest"
  fi

  mkdir -p "$target_dir"
  cp -r "$SOURCE_DIR" "$dest"
  
  # Clean up git and examples from the installed skill so it's pure
  rm -rf "$dest/.git" "$dest/examples" "$dest/scripts"

  # Convert YAML frontmatter to XML for Copilot
  if [ "$agent_type" = "copilot" ]; then
    local name=$(grep '^name:' "$dest/SKILL.md" | head -n 1 | sed 's/^name: *//')
    local desc=$(grep '^description:' "$dest/SKILL.md" | head -n 1 | sed 's/^description: *//')
    
    # Remove YAML block
    sed -i.bak '1,/^---$/{
      /^---$/d
      d
    }' "$dest/SKILL.md"
    rm -f "$dest/SKILL.md.bak"

    # Prepend XML
    cat <<EOF > "$dest/SKILL.md.tmp"
<skill>
  <name>$name</name>
  <description>$desc</description>
</skill>

$(cat "$dest/SKILL.md")
EOF
    mv "$dest/SKILL.md.tmp" "$dest/SKILL.md"
  fi

  echo "✓ Installed $SKILL_NAME to $dest"
}

echo "Installing $SKILL_NAME..."

# Install for Copilot
install_for "$HOME/.copilot/skills" "copilot" || true

# Install for Claude
install_for "$HOME/.claude/skills" "claude" || true

echo "Installation complete!"