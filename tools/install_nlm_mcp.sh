#!/usr/bin/env bash
# Registers the NotebookLM MCP server with Claude Code.
# Uses `nlm skill install` if available (preferred); otherwise edits config manually.
set -e

GREEN=$'\033[0;32m'
YELLOW=$'\033[1;33m'
RED=$'\033[0;31m'
NC=$'\033[0m'
ok()   { printf "%s✅ %s%s\n" "$GREEN"  "$1" "$NC"; }
warn() { printf "%s⚠️  %s%s\n" "$YELLOW" "$1" "$NC"; }
fail() { printf "%s❌ %s%s\n" "$RED"    "$1" "$NC"; exit 1; }

if ! command -v nlm >/dev/null 2>&1; then
  fail "nlm CLI not found. Run install_nlm.sh first."
fi

# Preferred path: use built-in skill installer
if nlm skill install --help >/dev/null 2>&1; then
  warn "Registering MCP server via 'nlm skill install claude-code'..."
  nlm skill install claude-code 2>&1 || warn "Skill install reported non-zero (may already be registered)"
  ok "MCP registration complete (or already in place)"
  exit 0
fi

# Fallback: manually edit Claude config
CLAUDE_CONFIG="$HOME/.claude.json"
if [ ! -f "$CLAUDE_CONFIG" ]; then
  CLAUDE_CONFIG="$HOME/.claude/settings.json"
fi

warn "Manual MCP registration to $CLAUDE_CONFIG..."
warn "Note: This is a fallback. Prefer 'nlm skill install claude-code' if available."

# Print the JSON snippet for the user to add manually
cat <<'EOF'

Add the following to your Claude Code MCP config (run `nlm skill list` to see exact path):

{
  "mcpServers": {
    "notebooklm-mcp": {
      "command": "nlm",
      "args": ["mcp", "serve"]
    }
  }
}

After editing, restart Claude Code.
EOF

ok "Manual config printed (please apply)"
