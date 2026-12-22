
#!/usr/bin/env bash

set -Eeuo pipefail

# ============================================================
# AI Engineering Skills System
# Global Skill Installer
# ============================================================

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$ROOT_DIR/.agents/skills"

INSTALL_TARGET="${1:-all}"
SELECTED_SKILL="${2:-}"

# Global agent skill directories
AGENT_DIRS=(
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
  "$HOME/.cursor/skills"
)

# ------------------------------------------------------------
# Logging
# ------------------------------------------------------------

info() {
  echo "[INFO] $*"
}

success() {
  echo "[SUCCESS] $*"
}

warning() {
  echo "[WARNING] $*"
}

error() {
  echo "[ERROR] $*" >&2
}

# ------------------------------------------------------------
# Validation
# ------------------------------------------------------------

if [[ ! -d "$SOURCE_DIR" ]]; then
  error "Skills directory not found: $SOURCE_DIR"
  exit 1
fi

# ------------------------------------------------------------
# Skill groups
# ------------------------------------------------------------

BACKEND_SKILLS=(
  engineering-review
  architecture-review
  solid-oop-review
  design-pattern-review
  java-spring-review
  database-review
  api-design-review
  security-review
  performance-review
  test-review
  refactoring
  backend-code-review
)

FRONTEND_SKILLS=(
  ui-design-principles
  design-system
  responsive-adaptive-design
  accessibility-review
  ux-interaction-design
  ui-design-review
  ui-architecture
  ui-component-engineering
  ui-implementation
  state-management
  navigation-routing
  forms-validation
  api-ui-integration
  ui-animation-motion
  rendering-performance
  animation-performance
  asset-optimization
  memory-management-ui
  ui-profiling
  react-architecture
  react-component-engineering
  react-state-management
  react-performance
  react-accessibility
  visual-regression-testing
  ui-testing
  ui-security-review
  ui-code-review
)

MOBILE_SKILLS=(
  mobile-ui-engineering
  mobile-gestures-interactions
  mobile-lifecycle-permissions
  mobile-offline-first
  mobile-performance
  mobile-platform-integration
  flutter-architecture
  flutter-widget-engineering
  flutter-state-management
  flutter-custom-paint-canvas
  flutter-animation-performance
  flutter-platform-integration
  react-native-architecture
  react-native-component-engineering
  react-native-state-management
  react-native-navigation
  react-native-performance
  react-native-native-modules
)

DESKTOP_SKILLS=(
  desktop-ui-engineering
  desktop-window-management
  desktop-keyboard-accessibility
  desktop-native-integration
  desktop-performance
  electron-architecture
  tauri-architecture
  desktop-security
)

VISUAL_EDITOR_SKILLS=(
  visual-editor-engineering
  visual-regression-testing
  ui-testing
  ui-code-review
  rendering-performance
  animation-performance
  asset-optimization
  flutter-custom-paint-canvas
)

QUALITY_SKILLS=(
  engineering-review
  architecture-review
  backend-code-review
  ui-code-review
  ui-security-review
  ui-testing
  visual-regression-testing
  performance-review
  security-review
  test-review
)

# ------------------------------------------------------------
# Resolve selected skills
# ------------------------------------------------------------

get_skills() {
  case "$INSTALL_TARGET" in
    all)
      find "$SOURCE_DIR" -mindepth 1 -maxdepth 1 \
        -type d -exec basename {} \; | sort
      ;;
    backend)
      printf '%s\n' "${BACKEND_SKILLS[@]}"
      ;;
    frontend)
      printf '%s\n' "${FRONTEND_SKILLS[@]}"
      ;;
    mobile)
      printf '%s\n' "${MOBILE_SKILLS[@]}"
      ;;
    desktop)
      printf '%s\n' "${DESKTOP_SKILLS[@]}"
      ;;
    visual-editor)
      printf '%s\n' "${VISUAL_EDITOR_SKILLS[@]}"
      ;;
    quality)
      printf '%s\n' "${QUALITY_SKILLS[@]}"
      ;;
    skill)
      if [[ -z "$SELECTED_SKILL" ]]; then
        error "Provide a skill name."
        exit 1
      fi
      printf '%s\n' "$SELECTED_SKILL"
      ;;
    *)
      error "Unknown installation target: $INSTALL_TARGET"
      show_usage
      exit 1
      ;;
  esac
}

# ------------------------------------------------------------
# Usage
# ------------------------------------------------------------

show_usage() {
  cat <<EOF

Usage:
  ./scripts/install-global.sh <target> [skill-name]

Targets:
  all             Install all available skills
  backend         Install backend engineering skills
  frontend        Install frontend engineering skills
  mobile          Install mobile engineering skills
  desktop         Install desktop engineering skills
  visual-editor   Install visual editor skills
  quality         Install code quality and review skills
  skill           Install one specific skill

Examples:
  ./scripts/install-global.sh all
  ./scripts/install-global.sh backend
  ./scripts/install-global.sh frontend
  ./scripts/install-global.sh mobile
  ./scripts/install-global.sh desktop
  ./scripts/install-global.sh visual-editor
  ./scripts/install-global.sh quality
  ./scripts/install-global.sh skill java-spring-review

EOF
}

# ------------------------------------------------------------
# Install a single skill
# ------------------------------------------------------------

install_skill() {
  local skill_name="$1"
  local skill_source="$SOURCE_DIR/$skill_name"

  if [[ ! -d "$skill_source" || ! -f "$skill_source/SKILL.md" ]]; then
    warning "Skill not found or invalid: $skill_name"
    return 1
  fi

  for target_dir in "${AGENT_DIRS[@]}"; do

    mkdir -p "$target_dir"

    local link_path="$target_dir/$skill_name"

    if [[ -L "$link_path" ]]; then

      local existing_target
      existing_target="$(readlink "$link_path")"

      if [[ "$existing_target" == "$skill_source" ]]; then
        info "Already installed: $skill_name -> $target_dir"
        continue
      fi

      warning "Conflicting symlink preserved: $link_path"
      continue
    fi

    if [[ -e "$link_path" ]]; then
      warning "Existing file or directory preserved: $link_path"
      continue
    fi

    ln -s "$skill_source" "$link_path"

    success "Installed $skill_name -> $target_dir"

  done
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------

echo ""
echo "================================================"
echo "       AI ENGINEERING SKILLS INSTALLER"
echo "================================================"
echo ""

info "Repository: $ROOT_DIR"
info "Installation target: $INSTALL_TARGET"

if [[ "$INSTALL_TARGET" == "help" || "$INSTALL_TARGET" == "--help" || "$INSTALL_TARGET" == "-h" ]]; then
  show_usage
  exit 0
fi

mapfile -t SKILLS < <(get_skills)

if [[ "${#SKILLS[@]}" -eq 0 ]]; then
  error "No skills selected."
  exit 1
fi

INSTALLED=0
SKIPPED=0

for skill in "${SKILLS[@]}"; do

  if install_skill "$skill"; then
    INSTALLED=$((INSTALLED + 1))
  else
    SKIPPED=$((SKIPPED + 1))
  fi

done

echo ""
echo "================================================"
echo "              INSTALLATION SUMMARY"
echo "================================================"
echo "Selected skills : ${#SKILLS[@]}"
echo "Successful      : $INSTALLED"
echo "Skipped/Invalid : $SKIPPED"
echo "Agent targets   : ${#AGENT_DIRS[@]}"
echo "================================================"
echo ""

if [[ "$SKIPPED" -gt 0 ]]; then
  warning "Some skills were skipped. Review the messages above."
fi

success "Global installation process completed."
