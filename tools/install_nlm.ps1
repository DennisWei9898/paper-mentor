# Installs NotebookLM CLI on Windows. Prefers uv, falls back to pip.

$ErrorActionPreference = "Stop"

function Write-Ok   { param($Msg) Write-Host "OK   $Msg" -ForegroundColor Green }
function Write-Warn { param($Msg) Write-Host "WARN $Msg" -ForegroundColor Yellow }

# already installed?
$existing = Get-Command nlm -ErrorAction SilentlyContinue
if ($existing) {
    Write-Ok "nlm already installed: $(nlm --version 2>&1 | Select-Object -First 1)"
    exit 0
}

# try uv
$uv = Get-Command uv -ErrorAction SilentlyContinue
if ($uv) {
    Write-Warn "Installing via uv..."
    & uv tool install notebooklm-mcp-cli
    Write-Ok "Installed nlm via uv"
    exit 0
}

# try pipx
$pipx = Get-Command pipx -ErrorAction SilentlyContinue
if ($pipx) {
    Write-Warn "Installing via pipx..."
    & pipx install notebooklm-mcp-cli
    Write-Ok "Installed nlm via pipx"
    exit 0
}

# install uv first
Write-Warn "Neither uv nor pipx found. Installing uv first..."
& powershell -Command "irm https://astral.sh/uv/install.ps1 | iex"

# refresh PATH
$env:PATH = "$env:USERPROFILE\.local\bin;$env:PATH"

$uv = Get-Command uv -ErrorAction SilentlyContinue
if ($uv) {
    & uv tool install notebooklm-mcp-cli
    Write-Ok "Installed nlm via uv"
} else {
    # last resort: pip — try python3 then python
    Write-Warn "uv install failed, falling back to pip..."
    $pyCmd = (Get-Command python3 -ErrorAction SilentlyContinue) `
              ?? (Get-Command python -ErrorAction SilentlyContinue)
    if (-not $pyCmd) {
        Write-Warn "No python on PATH. Install Python 3.9+ or uv manually then re-run."
        exit 1
    }
    & $pyCmd.Source -m pip install --user notebooklm-mcp-cli
    Write-Ok "Installed nlm via pip (may need PATH update)"
}

# Verify
$nlm = Get-Command nlm -ErrorAction SilentlyContinue
if ($nlm) {
    Write-Ok "nlm CLI ready: $(& nlm --version 2>&1 | Select-Object -First 1)"
} else {
    Write-Warn "nlm not on PATH. Add the following to your PATH and restart PowerShell:"
    Write-Host "  $env:USERPROFILE\.local\bin"
}
