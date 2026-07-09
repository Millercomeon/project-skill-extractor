#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="$ROOT_DIR/skill/SKILL.md"

if [ ! -f "$SKILL_SRC" ]; then
  echo "Cannot find $SKILL_SRC"
  exit 1
fi

install_claude() {
  mkdir -p "$HOME/.claude/skills/project-skill-extractor"
  cp "$SKILL_SRC" "$HOME/.claude/skills/project-skill-extractor/SKILL.md"
  echo "Installed for Claude Code: $HOME/.claude/skills/project-skill-extractor/SKILL.md"
}

install_agents() {
  mkdir -p "$HOME/.agents/skills/project-skill-extractor"
  cp "$SKILL_SRC" "$HOME/.agents/skills/project-skill-extractor/SKILL.md"
  echo "Installed for generic Agents: $HOME/.agents/skills/project-skill-extractor/SKILL.md"
}

install_codex_agents_md() {
  mkdir -p "$HOME/.codex"
  TARGET="$HOME/.codex/AGENTS.md"
  BLOCK_START="<!-- project-skill-extractor:start -->"
  BLOCK_END="<!-- project-skill-extractor:end -->"
  BLOCK_CONTENT="$(cat "$ROOT_DIR/install/AGENTS.md")"

  if [ -f "$TARGET" ] && grep -q "$BLOCK_START" "$TARGET"; then
    awk -v start="$BLOCK_START" -v end="$BLOCK_END" '
      $0 == start {print start; system("cat " ENVIRON["ROOT_DIR"] "/install/AGENTS.md"); skip=1; next}
      $0 == end {print end; skip=0; next}
      !skip {print}
    ' "$TARGET" > "$TARGET.tmp"
    mv "$TARGET.tmp" "$TARGET"
  else
    {
      [ -f "$TARGET" ] && cat "$TARGET" || true
      echo ""
      echo "$BLOCK_START"
      cat "$ROOT_DIR/install/AGENTS.md"
      echo "$BLOCK_END"
    } > "$TARGET.tmp"
    mv "$TARGET.tmp" "$TARGET"
  fi
  echo "Installed AGENTS.md bridge for Codex: $TARGET"
}

case "${1:-all}" in
  claude)
    install_claude
    ;;
  agents)
    install_agents
    ;;
  codex)
    install_codex_agents_md
    ;;
  all)
    install_claude
    install_agents
    install_codex_agents_md
    ;;
  *)
    echo "Usage: ./install.sh [all|claude|agents|codex]"
    exit 1
    ;;
esac
