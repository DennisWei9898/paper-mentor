# Removes paper-mentor skills on Windows.

$confirmation = Read-Host "This will remove paper-mentor, chem-paper-search, and chem-nlm-helper from ~/.claude/skills/. Continue? [y/N]"
if ($confirmation -ne "y" -and $confirmation -ne "Y") { exit 0 }

$skillsDir = Join-Path $HOME ".claude\skills"
foreach ($skill in @("paper-mentor", "chem-paper-search", "chem-nlm-helper")) {
    $path = Join-Path $skillsDir $skill
    if (Test-Path $path) {
        Remove-Item -Recurse -Force $path
        Write-Host "Removed: $skill"
    }
}

Write-Host ""

# Optionally remove MCP registration
$nlm = Get-Command nlm -ErrorAction SilentlyContinue
if ($nlm) {
    $rmMcp = Read-Host "Also remove the NotebookLM MCP registration from Claude Code? [y/N]"
    if ($rmMcp -eq "y" -or $rmMcp -eq "Y") {
        try { & nlm skill uninstall claude-code 2>&1 | Out-Host } catch { Write-Host "(MCP registration removal not supported in this nlm version)" }
    }
}

Write-Host "Done. nlm CLI was not removed (you may have other uses for it)."
Write-Host "To remove nlm: uv tool uninstall notebooklm-mcp-cli"
