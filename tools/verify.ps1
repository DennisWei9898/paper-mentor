# Verifies paper-mentor installation on Windows.

$pass = 0
$fail = 0
$warn = 0

function Test-Item {
    param($Label, [scriptblock]$Test)
    try {
        $result = & $Test
        if ($result) {
            Write-Host "OK   $Label" -ForegroundColor Green
            $script:pass++
        } else {
            Write-Host "FAIL $Label" -ForegroundColor Red
            $script:fail++
        }
    } catch {
        Write-Host "FAIL $Label" -ForegroundColor Red
        $script:fail++
    }
}

function Test-ItemWarn {
    param($Label, [scriptblock]$Test)
    try {
        $result = & $Test
        if ($result) {
            Write-Host "OK   $Label" -ForegroundColor Green
            $script:pass++
        } else {
            Write-Host "WARN $Label" -ForegroundColor Yellow
            $script:warn++
        }
    } catch {
        Write-Host "WARN $Label" -ForegroundColor Yellow
        $script:warn++
    }
}

Write-Host "───── paper-mentor verification ─────"
Write-Host ""

$skillsDir = Join-Path $HOME ".claude\skills"

Write-Host "Skills:"
Test-Item "paper-mentor skill installed"      { Test-Path (Join-Path $skillsDir "paper-mentor") }
Test-Item "chem-paper-search skill installed" { Test-Path (Join-Path $skillsDir "chem-paper-search") }
Test-Item "chem-nlm-helper skill installed"   { Test-Path (Join-Path $skillsDir "chem-nlm-helper") }
Write-Host ""

Write-Host "Profile:"
$profileDir = Join-Path $skillsDir "paper-mentor\profiles\chieh-ting-lin"
Test-Item "chieh-ting-lin profile present" { Test-Path (Join-Path $profileDir "profile.md") }
Test-Item "voice.md (9 DNA rules)"       { Test-Path (Join-Path $profileDir "style-guide\voice.md") }
Test-Item "rubric.md (scoring)"          { Test-Path (Join-Path $profileDir "scoring\rubric.md") }
Write-Host ""

Write-Host "External tools:"
Test-Item "Python available" { (Get-Command python -ErrorAction SilentlyContinue) -or (Get-Command python3 -ErrorAction SilentlyContinue) }
Test-Item "nlm CLI installed" { Get-Command nlm -ErrorAction SilentlyContinue }
Test-ItemWarn "nlm authenticated (Google login)" {
    try {
        $output = & nlm notebook list 2>&1 | Out-String
        return ($output -notmatch "login required")
    } catch { return $false }
}
Write-Host ""

Write-Host "─────────────────────────────────────"
Write-Host "PASS: $pass   FAIL: $fail   WARN: $warn"
Write-Host ""

if ($fail -gt 0) {
    Write-Host "Some checks failed. Try:"
    Write-Host "  - Re-run INSTALL.ps1"
    Write-Host "  - Check the installer output for errors"
    Write-Host "  - Open an issue: https://github.com/DennisWei9898/paper-mentor/issues"
    exit 1
}

if ($warn -gt 0) {
    Write-Host "Setup is mostly OK but you should:"
    Write-Host "  - Run 'nlm login' to authenticate with Google"
    exit 0
}

Write-Host "All checks passed. You can now use paper-mentor in Claude Code."
Write-Host "Try: 「我想找教授討論研究方向」"
