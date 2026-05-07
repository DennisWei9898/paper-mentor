# Phase 4b — Scoring (100-point, 6-dimension)

## Goal
Give the student a quantitative read on their paper after validation has been run.

## Pre-condition

**You MUST have run Phase 4 validation first.** Never score a draft you have not audited.

## The rubric

The rubric lives in the loaded profile: `profiles/<name>/scoring/rubric.md`.

For `chieh-ting-lin` (the v0.1 default), the rubric is:

| # | Dimension | Weight | Source standard |
|---|-----------|--------|-----------------|
| 1 | Originality & differentiation | 20 | Stanford: original contribution + Brandeis: argument complexity + Lin: differentiator |
| 2 | Evidence & mechanism depth | 20 | Brandeis: best evidence + 自我反證 + Lin: cross-characterization |
| 3 | Data presentation precision | 15 | Lin Rule 3: number precision + control comparison |
| 4 | Structure & argument flow | 15 | Harvard: structure (strongest predictor) + Lin: 4-step diamond |
| 5 | Citation narrative integration | 15 | Harvard: lit review + Lin Rule 5 |
| 6 | Language purity (no AI flavor) | 15 | Lin Anti-AI list + British English + anti-pattern |

**Total = 100**

## Tier mapping (Harvard 4-tier)

| Score | Tier | Equivalent venue (chem/materials) |
|-------|------|-----------------------------------|
| 90–100 | Outstanding | JACS / Nature sub-journal |
| 75–89 | Very Good | Adv. Mater. / Adv. Funct. Mater. |
| 60–74 | Acceptable | Acceptable but needs major revision before submission |
| 0–59 | Unacceptable | Structural or logical problems — re-think |

## Scoring procedure

For each dimension:

1. Read the dimension's specific criteria from `scoring/rubric.md`
2. Look at the validation report from Phase 4 — count how many issues map to this dimension
3. Score on a 0-to-(weight) scale:
   - **Full weight**: zero issues, exemplary
   - **75% of weight**: 1-2 minor issues
   - **50% of weight**: significant gaps
   - **25% of weight**: weak — multiple critical issues
   - **0%**: dimension is not addressed at all

4. Justify the score with **specific** evidence (line numbers / paragraph references).

## Output format

```markdown
# Scoring Report — [paper / section title]

## Total: XX / 100 — [Tier]

## Per-dimension breakdown

### 1. Originality & differentiation: XX / 20
- ✅ Strengths: [specific]
- ⚠️ Gaps: [specific with line refs]
- Tier reasoning: ...

### 2. Evidence & mechanism depth: XX / 20
[same format]

### 3. Data presentation precision: XX / 15
[same format]

### 4. Structure & argument flow: XX / 15
[same format]

### 5. Citation narrative integration: XX / 15
[same format]

### 6. Language purity: XX / 15
[same format]

## Radar profile (text description)

In words, describe the shape:
> "Strongest in [X], weakest in [Y]. Improving [Y] would lift overall score by ~N points."

## Top 3 fix priorities (cost × impact)

Sorted by which fixes give the most score per minute of effort:

1. **[+N points, M minutes]**: [specific fix]
2. **[+N points, M minutes]**: [specific fix]
3. **[+N points, M minutes]**: [specific fix]

## Submission readiness

Based on score and fix list:
- 90+ → Submit as-is to top tier
- 75-89 → Fix Top 3, then submit to mid tier
- 60-74 → Major revision needed, do not submit yet
- <60 → Restructure before retry

## Encouragement (if score is low) — must be evidence-anchored

If <70, end with **specific** acknowledgment of what is working, not generic platitude. Format:

> 「分數雖然低，但 [specific dimension that scored ≥75% of its weight] 是扎實的——
>  例如 [quote a specific paragraph or line that showed strong work].
>  低分集中在 [specific dimension(s)]，那是相對機械、可以系統性修的部分。
>  Top 3 先解決，再來一次。」

If literally no dimension scored ≥75% of its weight, do not fabricate strengths. Instead say:
> 「這稿目前還在重構階段，先別急著拿分數。我建議先回 Phase 1 重新確認研究問題，
>  因為 [specific reason from the audit]。形式問題其次，先把骨架立起來。」

**Banned encouragement patterns** (these are the empty-praise patterns SKILL.md forbids):
- 「分數低不代表 idea 差」（generic）
- 「你已經很努力了」（patronizing）
- 「這只是一個分數」（dismissive of the rubric)
```

## Hard rules

1. **Never score without showing the audit** — rubric scores must be backed by specific evidence.
2. **Never round up to a higher tier** — 89 is "Very Good", not "Outstanding". Be honest.
3. **Always offer Top 3 fixes** — score without action items is demoralizing.
4. **End low scores with encouragement** — students will quit otherwise.
5. **Never compare to other students** — always compare to the rubric, not peers.
