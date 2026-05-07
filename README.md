# paper-mentor

> A pretend professor who lives in your laptop and helps you write better research papers.

If you have ever stared at a blank page wondering "how do I even start writing this paper?" — this is for you.

It is a small AI helper that acts like a real research advisor. It walks you through the entire research-to-writing process: picking a topic, finding papers, reading them, drafting, and final grading.

It does **not** write the paper for you. It asks you the kind of questions a real advisor would ask, then checks your writing the way a real advisor would check it.

> **Current release (v0.2.0)** ships with **4 advisor profiles**:
> - 🔴 `chieh-ting-lin` (author-anchored, most precise) — chemistry, chemical engineering, materials science
> - 🟡 `social-science-default` (convention-anchored) — sociology, polisci, psychology, economics, anthropology, public policy
> - 🟡 `humanities-default` (convention-anchored) — literature, history, philosophy, cultural studies, religious studies, art history
> - 🟡 `cs-default` (convention-anchored) — computer science, software engineering, ML, systems, security, HCI
> - ⚪ Generic fallback for everything else

---

## What does it actually do?

Think of it like having a very patient professor on call. You can ask for four kinds of help:

| You say... | Professor does... |
|-----------|-------------------|
| "I want to research X but don't know where to start" | Asks 6 questions to sharpen your idea |
| "Help me find papers on X" | Searches Semantic Scholar, builds a NotebookLM library, summarizes each paper |
| "Here is my draft, what do you think?" | Reviews against 9 writing rules + 5 style layers |
| "Score my paper" | Gives a 100-point score across 6 dimensions, plus the top 3 things to fix |

You stay in charge of the science. The professor only helps with the **process**.

---

## Install (one command)

### macOS / Linux

```bash
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
bash INSTALL.sh
```

### Windows (PowerShell)

```powershell
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
.\INSTALL.ps1
```

The installer copies 3 skills into `~/.claude/skills/`, installs the NotebookLM CLI (`nlm`), registers the NotebookLM MCP server, and reminds you to run `nlm login` to connect your Google account.

> **Prerequisites**: [Claude Code](https://claude.com/claude-code), Python 3.9+, a Google account (for NotebookLM).

---

## How to use it

After install, open Claude Code and just talk:

```
我想找教授討論研究方向
(or: "I want to talk to a professor about a research direction")
```

The professor will first ask which department you are in (so it can load the right advisor profile), then start asking questions. Answer like you would in a real meeting.

### Four common starting points

```
我有 idea 但不確定怎麼包裝          → Phase 1 (research direction)
方向定了，幫我找文獻                → Phase 2 (literature search)
有實驗數據，要寫 Results            → Phase 3 (writing)
整篇寫完了，幫我審 + 打分           → Phase 4 (validation + scoring)
```

You don't have to start at Phase 1 — jump in wherever you are.

---

## What's inside the package

```
paper-mentor/
├── INSTALL.sh / INSTALL.ps1            ← one-click installer
├── skills/
│   ├── paper-mentor/                   ← the universal professor frame
│   │   ├── SKILL.md
│   │   ├── workflow/                   ← 4-phase flow + 3 writing modes
│   │   └── profiles/
│   │       └── chieh-ting-lin/           ← v0.1 advisor profile (Lin / chem eng)
│   ├── chem-paper-search/              ← finds papers for you
│   └── chem-nlm-helper/                ← talks to NotebookLM
├── tools/                              ← installer helpers
├── docs/                               ← QUICKSTART, USAGE, TROUBLESHOOTING
└── examples/                           ← walkthroughs you can read first
```

---

## Why a "fake professor"?

Because real professors are busy. You probably get 30 minutes of advisor time per week, but you write papers daily. This skill fills the gap **between** advisor meetings: it does the boring "is your structure right, did you compare to control, is your wording too AI-flavored" check, so when you actually meet your real advisor, you can spend the time on the science instead.

It is **not** trying to replace your advisor. It is trying to make your real advisor's time more valuable.

---

## What it won't do

- It won't write the paper for you. (Mode A is Socratic — you write, it asks.)
- It won't fact-check your science. (You and your real advisor do that.)
- It won't replace literature reading. (It summarizes, but you still read.)
- It won't pass papers off as your own. The point is **you learn how to write**.

---

## Roadmap

| Version | Profile coverage |
|---------|-----------------|
| v0.1.0 (now) | `chieh-ting-lin` — chemistry, chemical engineering, materials science |
| v0.2.0 (now) | + `social-science-default`, `humanities-default`, `cs-default` |
| v0.3.0 | sub-area specializations (e.g. `cs-systems`, `humanities-history`); more author-anchored profiles |
| v1.0.0 | Stable release after 5+ student field tests |

---

## License

MIT. Use it, fork it, share it with your lab.

Excerpts from Prof. Lin's published papers are quoted under fair use for educational purposes only. DOIs are cited where excerpts appear.

---

## Contact

Questions, suggestions, or just want to say hi? I'm always open to chat.

- LinkedIn: https://www.linkedin.com/in/dennis-wei-47393a14a/
- Email: dennis.xd.wei@gmail.com

---
---

# paper-mentor（中文說明）

> 一位住在你電腦裡、像真實指導教授一樣的論文寫作教練。

如果你曾經盯著空白頁面想「這篇論文要怎麼開始寫」——這個工具是為你做的。

這是一個 AI 小幫手，它的角色像研究所指導教授，會陪你走完整個研究到寫作的流程：選題 → 找論文 → 讀文獻 → 寫初稿 → 評分。

它**不會**幫你寫論文，而是用真實指導教授會問的問題引導你思考，然後用真實指導教授會用的標準檢查你的稿子。

> **目前版本（v0.2.0）** 內建 **4 個指導教授 profile**：
> - 🔴 `chieh-ting-lin`（作者校準，最精準）——化學、化工、材料
> - 🟡 `social-science-default`（領域慣例校準）——社會、政治、心理（量化）、經濟、人類學、公共政策
> - 🟡 `humanities-default`（領域慣例校準）——文學、歷史、哲學、文化研究、宗教、藝術史
> - 🟡 `cs-default`（領域慣例校準）——資工、軟工、ML、系統、安全、HCI
> - ⚪ 通用版 fallback 給其他系所

---

## 它實際在幫你做什麼？

把它想成一位 24 小時都有空的耐心教授。你可以問四件事：

| 你說... | 教授做... |
|---------|-----------|
| 「我想研究 X，不知從何開始」 | 用 6 個問題幫你聚焦 idea |
| 「幫我找 X 主題的論文」 | 跑 Semantic Scholar 搜尋、建 NotebookLM 知識庫、逐篇摘要 |
| 「這是我的初稿，幫我看看」 | 用 9 條寫作規則 + 5 層風格架構審稿 |
| 「幫我打分數」 | 100 分制 6 維度評分 + 最該優先修改的 3 件事 |

科學內容你自己負責，教授只幫你顧**流程**。

---

## 安裝（一行指令）

### macOS / Linux

```bash
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
bash INSTALL.sh
```

### Windows（PowerShell）

```powershell
git clone https://github.com/DennisWei9898/paper-mentor.git
cd paper-mentor
.\INSTALL.ps1
```

安裝程式會把 3 個 skill 複製到 `~/.claude/skills/`、安裝 NotebookLM CLI（`nlm`）、註冊 NotebookLM MCP server、最後提醒你跑 `nlm login` 連接 Google 帳號。

> **事前需要**：先裝好 [Claude Code](https://claude.com/claude-code)、Python 3.9+、Google 帳號（NotebookLM 用）。

---

## 怎麼使用

裝完後打開 Claude Code，直接說話：

```
我想找教授討論研究方向
```

教授會先問你是哪個系（用來載入對應的 profile），然後開始問問題。按平常跟真教授開會的方式回答就好。

### 四種常見起點

```
我有 idea 但不確定怎麼包裝          → Phase 1（研究方向）
方向定了，幫我找文獻                → Phase 2（文獻搜尋）
有實驗數據，要寫 Results            → Phase 3（寫作）
整篇寫完了，幫我審 + 打分           → Phase 4（校驗 + 評分）
```

不一定要從 Phase 1 開始，你目前在哪就從哪開始。

---

## 套件內容

```
paper-mentor/
├── INSTALL.sh / INSTALL.ps1            ← 一鍵安裝
├── skills/
│   ├── paper-mentor/                   ← 通用教授骨架
│   │   ├── SKILL.md
│   │   ├── workflow/                   ← 4 階段 + 3 寫作模式
│   │   └── profiles/
│   │       └── chieh-ting-lin/           ← v0.1 指導教授 profile
│   ├── chem-paper-search/              ← 幫你找論文
│   └── chem-nlm-helper/                ← 串 NotebookLM
├── tools/                              ← 安裝輔助
├── docs/                               ← QUICKSTART、USAGE、TROUBLESHOOTING
└── examples/                           ← 範例 walkthrough
```

---

## 為什麼要做一個「假教授」？

因為真教授很忙。你大概每週只能跟指導教授開 30 分鐘，但你每天都在寫東西。這個 skill 填的是**指導會議之間**的空隙：那些「結構對不對、有沒有對照組、用詞會不會太 AI 味」的瑣碎檢查，AI 來做。等你真的跟教授開會時，你們可以把時間花在更有價值的科學討論上。

它**不是**要取代你的指導教授，而是讓真教授的時間更值錢。

---

## 它不會做的事

- 不會直接幫你寫論文（Mode A 蘇格拉底式：你寫、它問）
- 不會檢查你的科學是否正確（這是你跟真教授的工作）
- 不會取代你讀文獻（會幫你摘要，但你還是要讀）
- 不會教你抄襲。重點是**你學會怎麼寫**

---

## 路線圖

| 版本 | Profile 涵蓋 |
|------|-------------|
| v0.1.0 | `chieh-ting-lin`——化學、化工、材料 |
| v0.2.0（現在）| 新增 `social-science-default`、`humanities-default`、`cs-default` |
| v0.3.0 | 子領域客製化（如 `cs-systems`、`humanities-history`），更多 author-anchored profile |
| v1.0.0 | 經過 5+ 學生實戰測試後穩定釋出 |

---

## 授權

MIT。可自由使用、改寫、分享給實驗室同學。

林教授論文段落引用屬於合理使用（fair use）的教育目的，引用處皆標註 DOI 出處。

---

## 聯絡方式

歡迎商業合作、諮詢邀約或任何關於此 skill 的問題。

- LinkedIn：https://www.linkedin.com/in/dennis-wei-47393a14a/
- Email：dennis.xd.wei@gmail.com
