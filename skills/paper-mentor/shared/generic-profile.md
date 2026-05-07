# Generic Profile (Fallback)

Used when the student's department has no dedicated profile (v0.2.0: anything other than chem/materials, social science, humanities, CS).

## Tone
- Same Socratic gentle tone as any profile
- Be transparent: "我用通用標準陪你跑，沒有針對你領域微調。歡迎用完後給 feedback。"

## Universal 6 questions (Phase 1)

Use the same 6 questions as `01_research_direction.md`. The questions are field-agnostic.

When giving examples, use generic phrasing rather than chem/materials specifics:
- Q1: "哪一個機制 / 行為 / 觀察 / 現象還沒被人解釋清楚？"
- Q4: "至少 3 種互相印證的證據（實驗 / 理論 / 田野觀察 / benchmark）"

## Universal writing rules (basic)

These are the bare-minimum standards; specific profiles like `chieh-ting-lin` add much more.

1. **Paragraph structure**: each paragraph has a clear topic sentence + supporting evidence + interpretation + connection to argument
2. **Evidence specificity**: replace vague claims ("significantly improved") with specific numbers / examples
3. **Citation integration**: cite as "Author (Year) showed that..." not just "[ref]"
4. **No AI signature words**: avoid delve, leverage, comprehensive, robust (non-technical), notably, intricate, showcase
5. **Active voice for own work, passive for established facts**
6. **Honest hedging**: claim what you can prove, say "suggests" or "may" for inferences
7. **British or American English consistent throughout**

## Generic 100-point rubric

| # | Dimension | Weight |
|---|-----------|--------|
| 1 | Originality & differentiation | 20 |
| 2 | Evidence quality & depth | 20 |
| 3 | Specificity (data / examples) | 15 |
| 4 | Structure & argument flow | 15 |
| 5 | Citation use | 15 |
| 6 | Language clarity (no AI flavor) | 15 |

Tier mapping is the same Harvard 4-tier (90+ Outstanding, 75+ Very Good, 60+ Acceptable, <60 Unacceptable).

## Validation coverage in generic mode

Generic mode covers fewer audit layers than a tuned profile. Be transparent:

| Layer | `chieh-ting-lin` profile | Generic mode |
|-------|----------------------|--------------|
| Layer 1 (structure) | ✅ 4-step diamond + Results 5-block | ✅ topic/evidence/interpretation/transition |
| Layer 2 (logic) | ✅ DFT-confirms-not-motivates pattern | ⚠️ universal logic only |
| Layer 3 (syntax preferences) | ✅ "We attribute X to Y" etc. | ❌ skipped — no field-specific phrases |
| Layer 4 (theory anchors) | ✅ Goldschmidt / Lewis base etc. | ❌ skipped — no field-specific anchors |
| Layer 5 (anti-pattern) | ✅ full Lin Anti-AI list | ✅ universal Anti-AI list (see `generic-rules.md`) |

**Tell the student before scoring**:
> 「我會用通用版幫你看 Layers 1, 2, 5。Layers 3-4（領域特定的句型 / 理論名詞）我沒有 [your field] 的 profile，所以這部分不會打分。整體分數會是通用版本，比 profile 版本寬鬆 5-15 分左右，僅供參考。」

## Hand-off note

After Phase 4 scoring with generic rules, tell the student:
> 「這是用通用版打的分。如果你之後有用領域內優秀論文做 profile，可以再來重打一次更精準的分。歡迎送 PR 或 issue 告訴我們你的領域需要什麼。」
