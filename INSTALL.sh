#!/usr/bin/env bash
#
# paper-mentor — installer for macOS / Linux
# Usage:  bash INSTALL.sh
#
set -e

# ───────────── colors ─────────────
RED=$'\033[0;31m'
GREEN=$'\033[0;32m'
YELLOW=$'\033[1;33m'
BLUE=$'\033[0;34m'
NC=$'\033[0m'

say()   { printf "%s%s%s\n" "$BLUE"   "$1" "$NC"; }
ok()    { printf "%s%s%s\n" "$GREEN"  "✅ $1" "$NC"; }
warn()  { printf "%s%s%s\n" "$YELLOW" "⚠️  $1" "$NC"; }
fail()  { printf "%s%s%s\n" "$RED"    "❌ $1" "$NC"; exit 1; }

# ───────────── header ─────────────
cat <<'EOF'

  ╔═══════════════════════════════════════════════════╗
  ║   paper-mentor — Installer (macOS / Linux)        ║
  ║   v0.1.0                                          ║
  ╚═══════════════════════════════════════════════════╝

EOF

# ───────────── 1. detect platform ─────────────
say "Step 1/6 — Detecting platform..."
case "$(uname -s)" in
  Darwin*) PLATFORM="macos"  ;;
  Linux*)  PLATFORM="linux" ;;
  *) fail "Unsupported OS: $(uname -s). Use INSTALL.ps1 on Windows." ;;
esac
ok "Platform: $PLATFORM"
echo

# ───────────── 2. check Claude Code ─────────────
say "Step 2/6 — Checking Claude Code installation..."
if [ ! -d "$HOME/.claude" ]; then
  fail "Claude Code not found at ~/.claude. Install from https://claude.com/claude-code first."
fi
ok "Claude Code detected at ~/.claude"
echo

# ───────────── 3. copy skills ─────────────
say "Step 3/6 — Installing skills to ~/.claude/skills/..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
SKILLS_DST="$HOME/.claude/skills"

mkdir -p "$SKILLS_DST"

for skill in paper-mentor chem-paper-search chem-nlm-helper; do
  if [ -d "$SKILLS_SRC/$skill" ]; then
    rm -rf "$SKILLS_DST/$skill"
    cp -R "$SKILLS_SRC/$skill" "$SKILLS_DST/$skill"
    ok "Installed: $skill"
  else
    fail "Source not found: $SKILLS_SRC/$skill"
  fi
done
echo

# ───────────── 4. check Python ─────────────
say "Step 4/6 — Checking Python..."
if ! command -v python3 >/dev/null 2>&1; then
  warn "Python 3 not found."
  if [ "$PLATFORM" = "macos" ] && command -v brew >/dev/null 2>&1; then
    read -p "Install Python via Homebrew now? [y/N] " yn
    if [ "$yn" = "y" ] || [ "$yn" = "Y" ]; then
      brew install python3
    else
      fail "Python 3 required. Install manually then re-run."
    fi
  else
    fail "Python 3 required. Install from https://www.python.org/downloads/ then re-run."
  fi
fi
PY_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
ok "Python $PY_VERSION"
echo

# ───────────── 5. install nlm CLI ─────────────
say "Step 5/6 — Installing NotebookLM CLI (nlm)..."
bash "$SCRIPT_DIR/tools/install_nlm.sh"
echo

# ───────────── 6. register MCP server ─────────────
say "Step 6/6 — Registering NotebookLM MCP server..."
bash "$SCRIPT_DIR/tools/install_nlm_mcp.sh"
echo

# ───────────── done ─────────────
cat <<'EOF'

  ╔═══════════════════════════════════════════════════╗
  ║   Installation complete ✓                         ║
  ╚═══════════════════════════════════════════════════╝

  Next steps:

  1. Authenticate with Google for NotebookLM:
       nlm login

  2. Verify everything works:
       bash tools/verify.sh

  3. Open Claude Code and try:
       「我想找教授討論研究方向」
       (or "I want to talk to a professor about a research direction")

  Need help?
    • Docs:  paper-mentor/docs/QUICKSTART.md
    • Issues: https://github.com/DennisWei9898/paper-mentor/issues
    • Email:  dennis.xd.wei@gmail.com

EOF
