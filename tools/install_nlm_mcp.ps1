# Registers NotebookLM MCP server with Claude Code on Windows.

# Use Continue policy so we can inspect $LASTEXITCODE manually instead of throwing.
$ErrorActionPreference = "Continue"

function Write-Ok   { param($Msg) Write-Host "OK   $Msg" -ForegroundColor Green }
function Write-Warn { param($Msg) Write-Host "WARN $Msg" -ForegroundColor Yellow }
function Write-Fail { param($Msg) Write-Host "FAIL $Msg" -ForegroundColor Red; exit 1 }

$nlm = Get-Command nlm -ErrorAction SilentlyContinue
if (-not $nlm) {
    Write-Fail "nlm CLI not found. Run install_nlm.ps1 first."
}

# Probe whether the skill subcommand exists (do not throw on non-zero)
& nlm skill install --help *>&1 | Out-Null
$skillProbeRC = $LASTEXITCODE

if ($skillProbeRC -eq 0) {
    Write-Warn "Registering MCP server via 'nlm skill install claude-code'..."
    & nlm skill install claude-code *>&1 | Out-Host
    $installRC = $LASTEXITCODE
    if ($installRC -eq 0) {
        Write-Ok "MCP registration complete"
    } else {
        Write-Warn "nlm skill install exited $installRC (may already be registered)"
    }
    exit 0
} else {
    Write-Warn "Built-in skill installer not available (rc=$skillProbeRC). Manual config needed."
}

# Fallback: print manual config
Write-Host @"

Add the following to your Claude Code MCP config:

{
  "mcpServers": {
    "notebooklm-mcp": {
      "command": "nlm",
      "args": ["mcp", "serve"]
    }
  }
}

After editing, restart Claude Code.
"@
Write-Ok "Manual config printed (please apply)"
