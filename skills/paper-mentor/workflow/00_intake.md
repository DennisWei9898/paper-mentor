# Phase 0 — Intake & Profile Loading

## Goal
Figure out two things:
1. Which research field is the student in? (so we load the right advisor profile)
2. What stage are they at? (so we route to the right phase)

## Script

### Step 1: Greet and detect stage

```
你好，我是 paper-mentor — 你的虛擬指導教授。

在我們開始之前，告訴我你現在在哪個階段？

  A. 還在想研究方向，沒定題目             → Phase 1
  B. 方向定了，要找文獻                    → Phase 2
  C. 文獻看完了，有實驗數據要寫            → Phase 3
  D. 整篇寫完了，要我幫你審 + 打分          → Phase 4

或直接告訴我你的需求，我幫你決定。
```

### Step 2: Detect department

After they pick a stage (or describe the task), ask:

```
你是哪個系所？我會根據領域用不同標準幫你看論文。

✅ 已內建支援：
  • 化學 / 化工 / 材料 / 應用化學 → 用 Prof. Lin（林志庭）的指導風格

⚠️ 還沒完整支援（會用通用版）：
  • 資工 / 軟體 / 數據科學
  • 社會科學（社會、心理、政治、經濟）
  • 文學 / 歷史 / 哲學
  • 商管 / 法律
```

### Step 3: Load profile

Based on the answer:

| Student says... | Load |
|-----------------|------|
| chem / chemistry / 化學 / 化工 / 材料 / materials / chemical engineering / applied chemistry | `profiles/lin-chem-eng/` |
| anything else | `shared/generic-profile.md` (warn that profile is generic) |

When loading `lin-chem-eng`, read these files into context:
- `profiles/lin-chem-eng/profile.md`
- `profiles/lin-chem-eng/style-guide/voice.md`
- `profiles/lin-chem-eng/style-guide/anti-ai.md`
- `profiles/lin-chem-eng/scoring/rubric.md`

(Templates and examples are loaded on demand during Phases 3-4.)

### Step 4: Confirm and route

```
好，我用 [profile-name] 的標準陪你跑這個階段。
我們從 Phase [N] 開始。

[Continue into the chosen phase's workflow file]
```

## Notes for the orchestrator

- **Never skip Step 2** — even if the student dives straight into Phase 4, you need to know which scoring rubric to use.
- **If the student picks a non-supported field**, do not refuse. Use `shared/generic-profile.md` and explicitly tell them: "我會用通用版陪你跑，但寫作風格的細節不會像化工那樣精準。歡迎用完後給我 feedback，幫我們做你領域的 profile。"
- **If the student is unsure which phase**, ask 1-2 follow-up questions to figure it out, e.g. "你目前手上有什麼？只有 idea / 一些數據 / 寫到一半 / 寫完整篇？"
