#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$HOME/.cursor/skills"

echo "=== brain-check installer ==="
echo ""

# Install skills (personal, cross-project)
echo "Installing skills to $SKILLS_DIR ..."
mkdir -p "$SKILLS_DIR/cognitive-quiz" "$SKILLS_DIR/brain-refresh"
cp "$SCRIPT_DIR/skills/cognitive-quiz/SKILL.md" "$SKILLS_DIR/cognitive-quiz/SKILL.md"
cp "$SCRIPT_DIR/skills/brain-refresh/SKILL.md" "$SKILLS_DIR/brain-refresh/SKILL.md"
echo "  Skills installed."

# Initialize memory bank if missing
if [ ! -f "$SKILLS_DIR/brain-refresh/memory.json" ]; then
  echo '{ "last_refresh_date": null, "cards": [] }' > "$SKILLS_DIR/brain-refresh/memory.json"
  echo "  Memory bank initialized."
else
  echo "  Memory bank already exists, kept as-is."
fi

echo ""

# Rules are per-project — ask whether to copy to current working directory
read -rp "Install rules to current project ($(pwd)/.cursor/rules/)? [y/N] " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
  mkdir -p "$(pwd)/.cursor/rules"
  cp "$SCRIPT_DIR/rules/brain-check.mdc" "$(pwd)/.cursor/rules/"
  cp "$SCRIPT_DIR/rules/brain-refresh.mdc" "$(pwd)/.cursor/rules/"
  echo "  Rules installed to $(pwd)/.cursor/rules/"
else
  echo "  Skipped. To install rules in a project later, run:"
  echo "    cp $SCRIPT_DIR/rules/*.mdc <project>/.cursor/rules/"
fi

echo ""
echo "Done! Commands available:"
echo "  /brain-check    — quiz after completing a task"
echo "  /brain-refresh  — spaced repetition review"
