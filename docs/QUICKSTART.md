# Quick Start (5 minutes)

> Get from zero to your first conversation with paper-mentor.

## What you need before starting

1. **Claude Code** installed → [download here](https://claude.com/claude-code)
2. **Python 3.9+** → run `python3 --version` in a terminal to check
3. **A Google account** (for NotebookLM)

That's it.

---

## Step 1: Install paper-mentor (2 minutes)

### macOS / Linux
Open Terminal and run:
```bash
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
bash INSTALL.sh
```

### Windows
Open PowerShell and run:
```powershell
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
.\INSTALL.ps1
```

You will see step-by-step output. If anything fails, it tells you what to do next.

---

## Step 2: Connect your Google account (1 minute)

```bash
nlm login
```

This opens your browser. Sign in with the Google account you want to use for NotebookLM. The CLI saves the token locally — you only do this once.

---

## Step 3: Verify (30 seconds)

```bash
# macOS / Linux
bash tools/verify.sh

# Windows
.\tools\verify.ps1
```

You should see all green ✅. If anything fails, see [TROUBLESHOOTING.md](./TROUBLESHOOTING.md).

---

## Step 4: Talk to the professor (1 minute)

Open Claude Code. Type any of these:

```
我想找教授討論研究方向
我想研究 perovskite stability，幫我看看方向
我寫了一段論文，幫我看看
我有完整的草稿，幫我打分
```

The professor will introduce itself, ask what stage you're at, and start the right phase. Just answer like you would in a real meeting.

---

## What happens next

The first time you run it, the professor will:
1. Ask which department you are in (so it loads the right "advisor brain")
2. Ask what stage you are at (research direction / literature / writing / scoring)
3. Run that phase

You can type `exit` or just close the conversation any time. Next time, it picks up where you left off.

---

## A typical session looks like

```
You: 我想研究 Sn-Pb perovskite 的 stability，但不知道從哪切
You: 我是化工系的

Professor: 好，我用 chieh-ting-lin 的標準陪你跑。
           我們從 Phase 1 開始。

           Q1: 你想解決的具體現象是什麼？不是 perovskite 那種大方向，
           而是哪一個機制還沒被人解釋清楚？

You: Sn²⁺ 氧化是常見問題，但我覺得可能不是主因。我想知道為什麼
     有些 PEDOT:PSS 樣品壽命差很多，可能跟介面有關。

Professor: 好，這是一個比泛泛的「stability」更具體的方向。
           繼續 Q2: 目前領域內已知 vs 未知的邊界在哪？
           能用一句話說「大家都知道 X，但沒人知道 Y」嗎？

(continues for 6 questions, then routes to Phase 2 to find evidence...)
```

---

## Common first-time questions

**「我可以中文回答嗎？」**  
可以。教授會用你回的語言回。

**「我還沒開始研究怎麼辦？」**  
從 Phase 1 開始，教授會幫你聚焦。

**「我已經寫完論文了怎麼辦？」**  
直接說「幫我打分」，教授會跑 Phase 4 + 5。

**「沒有 NotebookLM 可以嗎？」**  
可以，但 Phase 2 文獻陪讀會降級成手動 abstract 閱讀。建議裝。

---

## Next steps

- See [USAGE.md](./USAGE.md) for the full workflow
- See [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) if something breaks
- Open an issue on GitHub if you get stuck
