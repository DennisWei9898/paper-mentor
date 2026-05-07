#!/usr/bin/env bash
# Verifies all components of paper-mentor are correctly installed.

GREEN=$'\033[0;32m'
RED=$'\033[0;31m'
YELLOW=$'\033[1;33m'
NC=$'\033[0m'

PASS=0
FAIL=0
WARN=0

check() {
  local label="$1"
  local cmd="$2"
  if eval "$cmd" >/dev/null 2>&1; then
    printf "%s✅ %s%s\n" "$GREEN" "$label" "$NC"
    PASS=$((PASS+1))
  else
    printf "%s❌ %s%s\n" "$RED" "$label" "$NC"
    FAIL=$((FAIL+1))
  fi
}

check_warn() {
  local label="$1"
  local cmd="$2"
  if eval "$cmd" >/dev/null 2>&1; then
    printf "%s✅ %s%s\n" "$GREEN" "$label" "$NC"
    PASS=$((PASS+1))
  else
    printf "%s⚠️  %s%s\n" "$YELLOW" "$label" "$NC"
    WARN=$((WARN+1))
  fi
}

echo "───── paper-mentor verification ─────"
echo

echo "Skills:"
check "paper-mentor skill installed"        "[ -d $HOME/.claude/skills/paper-mentor ]"
check "chem-paper-search skill installed"   "[ -d $HOME/.claude/skills/chem-paper-search ]"
check "chem-nlm-helper skill installed"     "[ -d $HOME/.claude/skills/chem-nlm-helper ]"
echo

echo "Profile:"
check "chieh-ting-lin profile present"        "[ -f $HOME/.claude/skills/paper-mentor/profiles/chieh-ting-lin/profile.md ]"
check "voice.md (9 DNA rules)"              "[ -f $HOME/.claude/skills/paper-mentor/profiles/chieh-ting-lin/style-guide/voice.md ]"
check "rubric.md (scoring)"                 "[ -f $HOME/.claude/skills/paper-mentor/profiles/chieh-ting-lin/scoring/rubric.md ]"
echo

echo "External tools:"
check "Python 3 available"                  "command -v python3"
check "nlm CLI installed"                   "command -v nlm"
check_warn "nlm authenticated (Google login)" "! nlm notebook list 2>&1 | grep -qi 'login required\|not authenticated\|not logged in'"
echo

echo "─────────────────────────────────────"
printf "%sPASS: %d%s   %sFAIL: %d%s   %sWARN: %d%s\n" \
  "$GREEN" "$PASS" "$NC" "$RED" "$FAIL" "$NC" "$YELLOW" "$WARN" "$NC"
echo

if [ "$FAIL" -gt 0 ]; then
  echo "Some checks failed. Try:"
  echo "  • Re-run INSTALL.sh"
  echo "  • Check the installer output for errors"
  echo "  • Open an issue: https://github.com/DennisWei9898/paper-mentor/issues"
  exit 1
fi

if [ "$WARN" -gt 0 ]; then
  echo "Setup is mostly OK but you should:"
  echo "  • Run 'nlm login' to authenticate with Google"
  exit 0
fi

echo "All checks passed. You can now use paper-mentor in Claude Code."
echo "Try: 「我想找教授討論研究方向」"
