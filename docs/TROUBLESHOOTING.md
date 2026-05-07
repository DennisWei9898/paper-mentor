# Troubleshooting

> Common problems and how to fix them.

## Install issues

### "Claude Code not found at ~/.claude"
You don't have Claude Code installed yet. Get it from https://claude.com/claude-code, then re-run INSTALL.

### "Python 3 required"
Install Python 3.9 or newer:
- **macOS**: `brew install python3` (or download from python.org)
- **Linux**: `sudo apt install python3` (or your distro's package manager)
- **Windows**: Download from https://www.python.org/downloads/ — make sure "Add to PATH" is checked

### "uv install failed"
The `uv` package manager is preferred but not required. If `uv` install fails, the script falls back to `pip --user`. If both fail:
```bash
# Manual install
python3 -m pip install --user notebooklm-mcp-cli
# Then add ~/.local/bin to your PATH
```

### "nlm: command not found" after install
The `nlm` CLI got installed but isn't on your PATH yet:
```bash
# macOS / Linux — add to ~/.zshrc or ~/.bashrc
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Then reload
source ~/.zshrc   # or source ~/.bashrc
```

On Windows, restart PowerShell and try again. If still missing, add `%USERPROFILE%\.local\bin` to your PATH manually.

---

## NotebookLM authentication

### "nlm login failed"
- Make sure you have a Google account
- Make sure you have access to NotebookLM (sign in once at https://notebooklm.google.com first)
- Try `nlm login --debug` to see detailed error

### "login required" appears in verify.sh
Just run `nlm login` again. The token may have expired (rare).

### "Quota exceeded"
NotebookLM has free tier limits. Either:
- Wait until your quota resets (24h)
- Use a paid Google Workspace account
- Skip NotebookLM and use manual mode (the professor will guide you)

---

## MCP server issues

### MCP tools (`mcp__notebooklm-mcp__*`) don't appear in Claude Code
1. Run `nlm skill list` to see installed AI tool integrations
2. If `claude-code` is missing, run `nlm skill install claude-code`
3. **Restart Claude Code** (close completely, reopen)
4. Verify with `bash tools/verify.sh`

### MCP server hangs / no response
1. Restart Claude Code
2. Check `nlm config show` for misconfiguration
3. As a fallback, the professor will use the CLI directly (`nlm chat ...`) which doesn't need MCP

---

## In-conversation issues

### The professor is too aggressive / not aggressive enough
The default tone is "gentle Socratic but honest." You can adjust mid-conversation:
- "請更直接一點" → more bluntness
- "請更溫和一點" → softer tone

### The professor seems to not know the chieh-ting-lin profile
Check that the profile loaded:
- Run `bash tools/verify.sh` and confirm "chieh-ting-lin profile present" is ✅
- In Claude Code, ask the professor: "你現在用的是什麼 profile？"
- It should answer "chieh-ting-lin"

### The score seems off
Specifically argue with the line citations, not the number:
- Bad: "78 太低了"
- Good: "你扣 -3 在 Dimension 5 那段，但我用的格式是 'In 2017, X et al. demonstrated...' 這應該符合 Rule 5？"

The professor will re-check.

### Phase 2 search returns nothing
- Loosen your keywords (drop the most specific term)
- Try search outside Semantic Scholar (the professor will offer to try Elicit / Connected Papers)
- If your topic is genuinely new, that's good — note it as a gap

---

## Updating

### To update paper-mentor to a new version
```bash
cd paper-mentor
git pull
bash INSTALL.sh   # safe to re-run, will replace existing skills
```

### To update just nlm CLI
```bash
uv tool upgrade notebooklm-mcp-cli
# or
pipx upgrade notebooklm-mcp-cli
```

---

## Uninstall

```bash
# macOS / Linux
bash tools/uninstall.sh

# Windows
.\tools\uninstall.ps1
```

This removes the 3 skills from `~/.claude/skills/`. It does **not** remove `nlm` CLI (you may have other uses for it). To remove nlm:
```bash
uv tool uninstall notebooklm-mcp-cli
```

---

## Getting help

If none of the above worked:

1. Open an issue: https://github.com/DennisWei9898/paper-mentor/issues
2. Include:
   - Your OS (macOS / Linux / Windows + version)
   - Output of `bash tools/verify.sh`
   - The exact error message
   - What you were doing when it broke

3. Email: dennis.xd.wei@gmail.com (slower but I read everything)
4. LinkedIn: https://www.linkedin.com/in/dennis-wei-47393a14a/
