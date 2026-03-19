#!/bin/bash
set -e

SKILLS_DIR="$HOME/.cursor/skills"

echo "=== brain-check uninstaller ==="
echo ""

# Remove skills
read -rp "Remove skills from $SKILLS_DIR? [y/N] " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
  rm -rf "$SKILLS_DIR/cognitive-quiz"
  echo "  Removed cognitive-quiz skill."

  if [ -f "$SKILLS_DIR/brain-refresh/memory.json" ]; then
    read -rp "  Keep memory bank (your review history)? [Y/n] " keep
    if [[ "$keep" =~ ^[Nn]$ ]]; then
      rm -rf "$SKILLS_DIR/brain-refresh"
      echo "  Removed brain-refresh skill and memory bank."
    else
      rm -f "$SKILLS_DIR/brain-refresh/SKILL.md"
      echo "  Removed brain-refresh skill, kept memory.json."
    fi
  else
    rm -rf "$SKILLS_DIR/brain-refresh"
    echo "  Removed brain-refresh skill."
  fi
fi

echo ""

# Remove rules from current project
if [ -f "$(pwd)/.cursor/rules/brain-check.mdc" ] || [ -f "$(pwd)/.cursor/rules/brain-refresh.mdc" ]; then
  read -rp "Remove rules from $(pwd)/.cursor/rules/? [y/N] " answer
  if [[ "$answer" =~ ^[Yy]$ ]]; then
    rm -f "$(pwd)/.cursor/rules/brain-check.mdc"
    rm -f "$(pwd)/.cursor/rules/brain-refresh.mdc"
    echo "  Rules removed from current project."
  fi
fi

echo ""
echo "Done."
