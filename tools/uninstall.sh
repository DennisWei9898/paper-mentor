#!/usr/bin/env bash
# Cleanly removes paper-mentor skills (does NOT remove nlm CLI — keep that for other uses).
set -e

read -p "This will remove paper-mentor, chem-paper-search, and chem-nlm-helper from ~/.claude/skills/. Continue? [y/N] " yn
[ "$yn" != "y" ] && [ "$yn" != "Y" ] && exit 0

for skill in paper-mentor chem-paper-search chem-nlm-helper; do
  if [ -d "$HOME/.claude/skills/$skill" ]; then
    rm -rf "$HOME/.claude/skills/$skill"
    echo "Removed: $skill"
  fi
done

echo ""

# Optionally remove the MCP registration (does not uninstall the nlm CLI itself)
if command -v nlm >/dev/null 2>&1; then
  read -p "Also remove the NotebookLM MCP registration from Claude Code? [y/N] " yn2
  if [ "$yn2" = "y" ] || [ "$yn2" = "Y" ]; then
    nlm skill uninstall claude-code 2>/dev/null || echo "(MCP registration removal: nlm skill uninstall not supported in this version)"
  fi
fi

echo "Done. nlm CLI was not removed (you may have other uses for it)."
echo "To remove nlm: uv tool uninstall notebooklm-mcp-cli"
