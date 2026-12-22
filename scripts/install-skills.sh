
#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$ROOT_DIR/.agents/skills"

TARGET="${1:-all}"

AGENT_DIRS=()

case "$TARGET" in
  all)
    AGENT_DIRS=(
      "$HOME/.agents/skills"
      "$HOME/.claude/skills"
      "$HOME/.cursor/skills"
    )
    ;;
  agents)
    AGENT_DIRS=("$HOME/.agents/skills")
    ;;
  claude)
    AGENT_DIRS=("$HOME/.claude/skills")
    ;;
  cursor)
    AGENT_DIRS=("$HOME/.cursor/skills")
    ;;
  *)
    echo "Usage: $0 [all|agents|claude|cursor]"
    exit 1
    ;;
esac

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "ERROR: Skills directory not found"
  exit 1
fi

for TARGET_DIR in "${AGENT_DIRS[@]}"; do
  mkdir -p "$TARGET_DIR"

  echo ""
  echo "Installing into: $TARGET_DIR"

  for SKILL_DIR in "$SOURCE_DIR"/*; do
    [[ -d "$SKILL_DIR" ]] || continue

    SKILL_NAME="$(basename "$SKILL_DIR")"
    LINK_PATH="$TARGET_DIR/$SKILL_NAME"

    if [[ -L "$LINK_PATH" ]]; then
      EXISTING_TARGET="$(readlink "$LINK_PATH")"

      if [[ "$EXISTING_TARGET" == "$SKILL_DIR" ]]; then
        echo "Already installed: $SKILL_NAME"
        continue
      fi

      echo "Skipping conflicting symlink: $SKILL_NAME"
      continue
    fi

    if [[ -e "$LINK_PATH" ]]; then
      echo "Skipping existing directory or file: $SKILL_NAME"
      continue
    fi

    ln -s "$SKILL_DIR" "$LINK_PATH"
    echo "Installed: $SKILL_NAME"
  done
done

echo ""
echo "Installation completed."
