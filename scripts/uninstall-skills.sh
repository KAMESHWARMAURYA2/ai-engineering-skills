
#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
  "$HOME/.cursor/skills"
)

for TARGET_DIR in "${TARGETS[@]}"; do
  [[ -d "$TARGET_DIR" ]] || continue

  echo ""
  echo "Checking: $TARGET_DIR"

  for LINK in "$TARGET_DIR"/*; do
    [[ -L "$LINK" ]] || continue

    LINK_TARGET="$(readlink "$LINK")"

    case "$LINK_TARGET" in
      "$ROOT_DIR"/.agents/skills/*)
        rm "$LINK"
        echo "Removed: $(basename "$LINK")"
        ;;
    esac
  done
done

echo ""
echo "Repository skill symlinks removed."
