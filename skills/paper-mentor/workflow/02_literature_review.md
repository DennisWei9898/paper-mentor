# Phase 2 — Literature Review (Sub-skill Orchestration)

## Goal
Find, organize, and pre-digest 10–20 papers relevant to the student's direction. Output: a literature map + gap report.

## Sub-skills called

| Step | Skill | What it does |
|------|-------|-------------|
| 0 | (you do this) | **Pre-flight check** — verify sub-skills installed |
| 1 | (none — you do this) | Convert student's direction into 3–5 keyword sets |
| 2 | `chem-paper-search` | Search Semantic Scholar + WebSearch fallback |
| 3 | `chem-nlm-helper` | Create NotebookLM notebook + import PDFs |
| 4 | `chem-nlm-helper` | Run 4-question summary on each paper |
| 5 | (you again) | Tag papers as 必讀 / 參考 / 可略 + write gap report |

## Step 0: Pre-flight check (do this first!)

Before keyword craft, check both sub-skills are present. **`paper-mentor` is invoked from `~/.claude/skills/paper-mentor/`, so siblings live alongside it:**

```
Read ~/.claude/skills/chem-paper-search/SKILL.md  → exists?
Read ~/.claude/skills/chem-nlm-helper/SKILL.md    → exists?
```

(After `INSTALL.sh` runs, all 3 skills are copied to `~/.claude/skills/`. If a developer is running from a project worktree, they should symlink or run install.)

If either missing, branch:

| Missing | Action |
|---------|--------|
| Both missing | Tell student: 「Phase 2 需要兩個 skill 都裝好。你跑過 INSTALL.sh 了嗎？要不要我帶你補裝？」 |
| Only `chem-paper-search` | Offer manual search guidance (keyword hints + Google Scholar links), skip Step 2 automation |
| Only `chem-nlm-helper` | Run paper search but skip NotebookLM build; do 4-question summary by reading abstracts directly |
| Both present | Proceed to Step 1 |

## The student should not see the orchestration

From the student's perspective, you (the professor) are doing all this. Phrase your interactions naturally:

- 「等我幫你找一下文獻」（while calling chem-paper-search internally）
- 「我幫你建個 notebook 把 PDF 灌進去」（while calling chem-nlm-helper）
- 「我先幫你逐篇讀過」（while running notebook queries）

## Step 1: Keyword craft (you do this — only after Step 0 passes)

After Phase 1 is complete, take the student's research direction and produce 3–5 keyword sets.

**Each set**:
- 1 English keyword string (broad)
- 1 English keyword string (narrow, includes specific technique)
- 1 Chinese keyword string (if relevant for local literature)

Show them the keywords and ask:
> 「我打算用這些關鍵字搜，你想加 / 改什麼嗎？」

Wait for confirmation before proceeding.

## Step 2: Run paper search

Call `chem-paper-search` skill with:
- Topic: student's direction (1 sentence)
- Keywords: 3-5 sets from Step 1
- Target: 10-20 papers

The search will return a table: title / first author / year / citation count / PDF availability / one-line abstract.

**Critical**: review the table yourself before showing student. Filter out:
- Off-topic papers (Semantic Scholar sometimes returns wrong matches)
- Papers older than 5 years unless they are foundational
- Predatory journal entries

## Step 3: Build NotebookLM library

Call `chem-nlm-helper` to:
1. Create a notebook named `[student topic] — literature review`
2. Add sources (PDF URLs first, abstract URLs as fallback)
3. Wait for processing

If the student has not installed NotebookLM yet, walk them through:
> 「文獻陪讀功能需要 NotebookLM。你執行 INSTALL.sh / .ps1 時跳過了嗎？要不要我帶你補裝？」

If they declined, fall back to abstract-only review (skip Step 4 detailed query, do a manual summary instead).

## Step 4: 4-Question summary per paper

For each paper, run a NotebookLM query with these 4 questions (the profile may customize the wording):

1. 用什麼方法解什麼問題？
2. 結果改進多少？（要具體數字）
3. 機制解釋夠扎實嗎？或只是現象學描述？
4. 跟學生的方向是補充 / 競爭 / 啟發？

**Output per paper** (compact):
```markdown
### [Paper title] ([Year])
- **Method**: ...
- **Result (numbers)**: ...
- **Mechanism rigor**: ⭐⭐⭐ (3/5)
- **Relation to your direction**: 補充 / 競爭 / 啟發 — [one line why]
```

## Step 5: Triage and gap report

After all summaries, classify each paper:
- **必讀** (must-read): Direct competitors or foundational. Student must read fully.
- **參考** (reference): Useful method or comparison data. Skim for the relevant section.
- **可略** (skippable): Off-topic or low-rigor. Note in case it comes up in review.

Then write a **gap report** (2-3 paragraphs):

```markdown
## Gap Report

**Crowded ground**: What is well-explored (so you do not waste effort here).

**Open gaps**: What nobody has done yet, with evidence (which keywords / databases returned 0 hits).

**Risky bets**: Gaps that exist but might be hard / out-of-scope.

**Recommended differentiator**: 1-2 sentences on what your angle should be, given the gap.
```

## Output of Phase 2

```markdown
# Phase 2 Result — [student topic]

## Papers found (N total)

[Triaged table: 必讀 / 參考 / 可略]

## Per-paper summaries

[Step 4 output, all papers]

## Gap report

[Step 5 output]

## Suggested next step

→ Phase 3 (writing) if you have data
→ More experiments if your differentiator depends on data you do not have yet
→ Re-do Phase 1 if this gap report invalidates your original direction
```

## Hard rules

- **Never invent papers**. If `chem-paper-search` returns nothing, tell the student to relax their keywords.
- **Never skip the 4-question summary** — it is what makes the literature actionable.
- **Never present the gap report without showing the searches that produced it** — students need to see the evidence.
