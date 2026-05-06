#!/usr/bin/env bash
# Installs the NotebookLM CLI (nlm) — preferring uv (fast), falling back to pipx, then pip.
set -e

GREEN=$'\033[0;32m'
YELLOW=$'\033[1;33m'
RED=$'\033[0;31m'
NC=$'\033[0m'
ok()   { printf "%s✅ %s%s\n" "$GREEN"  "$1" "$NC"; }
warn() { printf "%s⚠️  %s%s\n" "$YELLOW" "$1" "$NC"; }
fail() { printf "%s❌ %s%s\n" "$RED"    "$1" "$NC"; exit 1; }

if command -v nlm >/dev/null 2>&1; then
  ok "nlm already installed: $(nlm --version 2>&1 | head -1)"
  exit 0
fi

# Try uv first (cleanest, fastest)
if command -v uv >/dev/null 2>&1; then
  warn "Installing via uv..."
  uv tool install notebooklm-mcp-cli
  ok "Installed nlm via uv"
  exit 0
fi

# Try pipx next
if command -v pipx >/dev/null 2>&1; then
  warn "Installing via pipx..."
  pipx install notebooklm-mcp-cli
  ok "Installed nlm via pipx"
  exit 0
fi

# Fall back to installing uv first, then nlm via uv. If uv install fails, fall back to pip.
warn "Neither uv nor pipx found. Installing uv first..."

# Disable -e for the network-dependent step so we can fall through to pip on failure.
set +e
curl -LsSf https://astral.sh/uv/install.sh | sh
UV_INSTALL_RC=$?
set -e

# uv installs to ~/.local/bin or ~/.cargo/bin depending on version
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

if [ "$UV_INSTALL_RC" -eq 0 ] && command -v uv >/dev/null 2>&1; then
  uv tool install notebooklm-mcp-cli
  ok "Installed nlm via uv (after auto-installing uv)"
else
  warn "uv install failed (rc=$UV_INSTALL_RC). Falling back to pip --user..."
  PYBIN=$(command -v python3 || command -v python)
  if [ -z "$PYBIN" ]; then
    fail "No python found and uv install failed. Install Python 3.9+ or uv manually, then re-run."
  fi
  "$PYBIN" -m pip install --user notebooklm-mcp-cli
  export PATH="$HOME/.local/bin:$PATH"
  ok "Installed nlm via pip (you may need to add ~/.local/bin to your PATH)"
fi

# Verify
if command -v nlm >/dev/null 2>&1; then
  ok "nlm CLI ready: $(nlm --version 2>&1 | head -1)"
else
  warn "nlm not on PATH. Add ~/.local/bin to your PATH:"
  echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc  # or ~/.bashrc"
  echo "  source ~/.zshrc"
fi
