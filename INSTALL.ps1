# paper-mentor — installer for Windows (PowerShell 5.1+)
# Usage:  .\INSTALL.ps1
#
# Requires: PowerShell 5.1+, Python 3.9+, Claude Code installed.

$ErrorActionPreference = "Stop"

function Write-Say   { param($Msg) Write-Host $Msg -ForegroundColor Cyan }
function Write-Ok    { param($Msg) Write-Host "OK   $Msg" -ForegroundColor Green }
function Write-Warn  { param($Msg) Write-Host "WARN $Msg" -ForegroundColor Yellow }
function Write-Fail  { param($Msg) Write-Host "FAIL $Msg" -ForegroundColor Red; exit 1 }

# ───────────── header ─────────────
Write-Host @"

  ╔═══════════════════════════════════════════════════╗
  ║   paper-mentor — Installer (Windows)              ║
  ║   v0.1.0                                          ║
  ╚═══════════════════════════════════════════════════╝

"@

# ───────────── 1. platform check ─────────────
Write-Say "Step 1/6 — Detecting platform..."
if ($PSVersionTable.PSVersion.Major -lt 5) {
    Write-Fail "PowerShell 5.1+ required. Current: $($PSVersionTable.PSVersion)"
}
Write-Ok "Platform: Windows / PowerShell $($PSVersionTable.PSVersion)"
Write-Host ""

# ───────────── 2. check Claude Code ─────────────
Write-Say "Step 2/6 — Checking Claude Code installation..."
$claudeDir = Join-Path $HOME ".claude"
if (-not (Test-Path $claudeDir)) {
    Write-Fail "Claude Code not found at $claudeDir. Install from https://claude.com/claude-code first."
}
Write-Ok "Claude Code detected at $claudeDir"
Write-Host ""

# ───────────── 3. copy skills ─────────────
Write-Say "Step 3/6 — Installing skills to ~/.claude/skills/..."
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$skillsSrc = Join-Path $scriptDir "skills"
$skillsDst = Join-Path $claudeDir "skills"

New-Item -ItemType Directory -Force -Path $skillsDst | Out-Null

foreach ($skill in @("paper-mentor", "chem-paper-search", "chem-nlm-helper")) {
    $srcPath = Join-Path $skillsSrc $skill
    $dstPath = Join-Path $skillsDst $skill
    if (Test-Path $srcPath) {
        if (Test-Path $dstPath) { Remove-Item -Recurse -Force $dstPath }
        Copy-Item -Recurse -Path $srcPath -Destination $dstPath
        Write-Ok "Installed: $skill"
    } else {
        Write-Fail "Source not found: $srcPath"
    }
}
Write-Host ""

# ───────────── 4. check Python ─────────────
Write-Say "Step 4/6 — Checking Python..."
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) {
    $pythonCmd = Get-Command python3 -ErrorAction SilentlyContinue
}
if (-not $pythonCmd) {
    Write-Warn "Python not found."
    Write-Host "Install Python 3.9+ from https://www.python.org/downloads/ then re-run."
    Write-Host "(Make sure 'Add Python to PATH' is checked during install.)"
    Write-Fail "Python required."
}

$pyVersion = & $pythonCmd.Source --version 2>&1
Write-Ok "Python detected: $pyVersion"
Write-Host ""

# ───────────── 5. install nlm CLI ─────────────
Write-Say "Step 5/6 — Installing NotebookLM CLI (nlm)..."
# Dot-source so the script runs in the same PowerShell session — preserves PATH updates,
# avoids 5.1-vs-7 mismatch from re-invoking `powershell -File`.
. (Join-Path $scriptDir "tools\install_nlm.ps1")
Write-Host ""

# ───────────── 6. register MCP server ─────────────
Write-Say "Step 6/6 — Registering NotebookLM MCP server..."
. (Join-Path $scriptDir "tools\install_nlm_mcp.ps1")
Write-Host ""

# ───────────── done ─────────────
Write-Host @"

  ╔═══════════════════════════════════════════════════╗
  ║   Installation complete ✓                         ║
  ╚═══════════════════════════════════════════════════╝

  Next steps:

  1. Authenticate with Google for NotebookLM:
       nlm login

  2. Verify everything works:
       .\tools\verify.ps1

  3. Open Claude Code and try:
       「我想找教授討論研究方向」
       (or "I want to talk to a professor about a research direction")

  Need help?
    • Docs:  paper-mentor\docs\QUICKSTART.md
    • Issues: https://github.com/DennisWei9898/paper-mentor/issues
    • Email:  dennis.xd.wei@gmail.com

"@
