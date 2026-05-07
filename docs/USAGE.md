# Usage Guide

> How to use paper-mentor effectively across the 4 phases.

## The 4 phases at a glance

```
Phase 1: Research direction      → 6 questions
Phase 2: Literature review       → find + summarize papers
Phase 3: Writing                 → draft (3 modes)
Phase 4: Validation + scoring    → 9 rules + 100-point rubric
```

You can enter at any phase. The professor will ask which phase you're at, then route accordingly.

---

## Phase 1 — Research direction

**Trigger**: "我想研究 X but 不知道從哪切" / "幫我想想方向"

The professor asks 6 questions in order:

1. **Concrete phenomenon** — what specific mechanism are you trying to explain?
2. **Known vs unknown** — what's the literature gap?
3. **Unique angle** — how does your approach differ from prior work?
4. **Evidence chain** — which 3+ techniques will cross-confirm?
5. **Minimum publishable unit** — which figures will you have?
6. **Counterfactual** — what would falsify your hypothesis?

**Tips**:
- Take your time. The point is to think, not finish fast.
- It's OK to say "I don't know yet" for Q3 if you haven't done literature review — the professor will route you to Phase 2 first.
- The professor will refuse to let you skip Q4 and Q6. These catch the most weak proposals.

**Output**: a summary of your direction with a strength assessment (strong / mid / needs work).

---

## Phase 2 — Literature review

**Trigger**: "幫我找 X 主題的文獻" or after Phase 1 completes.

What happens:
1. The professor turns your direction into 3-5 keyword sets
2. You confirm the keywords
3. `chem-paper-search` runs Semantic Scholar searches
4. `chem-nlm-helper` builds a NotebookLM library
5. The professor reads each paper using 4 standard questions
6. You get a triaged table: 必讀 / 參考 / 可略 + a gap report

**Tips**:
- Make sure NotebookLM is set up first (`nlm login` should have run during install)
- If you don't have NotebookLM, you can still get keyword suggestions and a triaged list, just no auto-summaries
- Read the 必讀 papers fully. The professor's summaries are starting points, not substitutes

**Output**: ~10-20 papers triaged + gap report identifying open research opportunities.

---

## Phase 3 — Writing (3 modes)

**Trigger**: "我有實驗數據，要寫 Results 段落" or after Phase 2.

You pick one of three modes:

### Mode A — Socratic (default, learn the most)
You write, the professor asks questions. After each paragraph, the professor audits and gives feedback. You revise until it passes.

**Best for**: PhD students, anyone who wants to develop their writing voice.

### Mode B — Co-writing (deadline mode)
You give data + 1-sentence intent. The professor produces a draft. You **must** rewrite (≥3 sentences restructured, all numbers anchored to your data, ≥1 new insight). The professor checks if you actually rewrote.

**Best for**: Tight deadlines, but you must be honest about rewriting.

### Mode C — Pure validation (post-hoc check)
You paste a finished draft. The professor only audits and scores. No drafting.

**Best for**: Pre-submission final pass; reviewing AI-generated drafts.

**Tips**:
- Start with Mode A. You'll learn faster.
- Switch modes anytime by saying "改用 Mode B" or "我要 Mode C 純校驗".
- Mode B has anti-cheating logic. Don't paste back the professor's draft unchanged.

---

## Phase 4 — Validation + scoring

**Trigger**: "幫我審" or "幫我打分" or after Phase 3.

What happens:
1. The professor runs each paragraph through the loaded profile's rules:
   - For chieh-ting-lin: 9 DNA rules + 5 style layers
2. Marks each issue with ✅ / ⚠️ / ❌ at line level
3. Lists Top 3 fix priorities sorted by (points × ease)
4. Optionally: 100-point score across 6 dimensions

**Output format**:
```
Total: 78 / 100 — Very Good (Adv. Mater. tier)

Per-dimension breakdown:
  1. Originality: 16/20 — strong differentiator, missing 1 competitor citation
  2. Evidence: 17/20 — cross-confirmed, no DFT
  3. Data precision: 13/15 — 2 anti-pattern hits
  4. Structure: 13/15 — schematic block partial
  5. Citation: 11/15 — 2 multi-ref dumps
  6. Language purity: 8/15 — 4 anti-AI hits

Top 3 fixes:
  1. [+5 pts, 30 min] Replace 4 anti-AI words
  2. [+2 pts, 15 min] Replace [26, 38-40] dumps with narrative
  3. [+2 pts, 60 min] Expand mechanism schematic
```

**Tips**:
- Don't argue with the score — argue with the line citations. If you disagree on a specific call, ask.
- Top 3 is sorted by efficiency. Do them in order for max score gain.
- Below 70 → restructure before submitting. Above 75 → fix Top 3 then submit.

---

## Switching phases mid-session

You can jump around:
- "等等，我要回 Phase 1 重新想方向" → goes back
- "先別審，我要再寫一段" → returns to Phase 3
- "我換個 idea 了，從頭開始" → restart Phase 1

The professor handles state cleanly.

---

## Working across multiple sessions

Each conversation is independent (Claude Code doesn't persist context across sessions). To continue work:
- Save the professor's outputs (especially Phase 1 summary, Phase 4 reports) as markdown files
- Next session, paste the previous summary at the start
- The professor will pick up from there

---

## When to use this vs your real advisor

**paper-mentor is good at**:
- Structural / stylistic feedback
- Anti-AI word detection
- Citation format check
- Counter-pattern detection
- Numeric / scoring assessment

**Your real advisor is good at**:
- Whether your science is correct
- Whether your differentiator is actually novel (not just sounds novel)
- Whether your data interpretation is right
- Strategic decisions about journal choice

**Use paper-mentor for the first 70% of polish; use your real advisor for the last 30%.**

---

## When the professor will refuse

There are some things the professor explicitly will not do:
- Write the entire paper for you (only Mode B with hand-off contract)
- Score without checking the audit first
- Pretend it knows your specific data when it doesn't
- Give empty praise like "great job" without evidence

If you ask for these, expect a polite refusal with explanation.

---

## Profile system (advanced)

The professor loads a "profile" based on your department:

| Profile | Coverage | Status |
|---------|----------|--------|
| `chieh-ting-lin` | Chemistry, chemical engineering, materials | ✅ v0.1.0 |
| `cs-default` | Computer science, software | 🚧 v0.2.0 |
| `social-science-default` | Social sciences | 🚧 v0.3.0 |
| `humanities-default` | Humanities | 🚧 v0.3.0 |

If your field isn't covered, you'll get a **generic profile** that's less precise but still useful.

To contribute a new profile, see the `profiles/` folder structure and submit a PR.
