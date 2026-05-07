# Scoring Rubric — chieh-ting-lin (100-point, 6-dimension)

Used by Phase 5. Pre-condition: Phase 4 validation must have run.

---

## Dimensions and weights

| # | Dimension | Weight |
|---|-----------|--------|
| 1 | Originality & differentiation | 20 |
| 2 | Evidence & mechanism depth | 20 |
| 3 | Data presentation precision | 15 |
| 4 | Structure & argument flow | 15 |
| 5 | Citation narrative integration | 15 |
| 6 | Language purity (no AI flavor) | 15 |
| **Total** | | **100** |

---

## Dimension 1 — Originality & differentiation (20 points)

**Rooted in**: Stanford "original contribution", Brandeis "argument complexity", Lin "differentiator framing"

| Score | Criteria |
|-------|----------|
| 18-20 | Clear, defensible differentiator. Three+ specific competitive papers explicitly compared. Approach diverges along a named dimension. The claim "no one has done this exactly" is substantiated with literature evidence. |
| 14-17 | Differentiator is identifiable but not sharply argued. 1-2 competitive papers compared. Some hand-waving on "what's new". |
| 10-13 | Vague claim of novelty. No specific competitive papers compared. The reader cannot tell what is new. |
| 5-9 | Reads like incremental work without acknowledgment. "Improved performance" is the only claim. |
| 0-4 | No originality claim, or claim is contradicted by basic field knowledge. |

**Common deductions**:
- "We are the first to..." without proof: -5
- Cites 0 directly competitive papers: -8
- Claim is incremental but framed as transformative: -3 to -10

## Dimension 2 — Evidence & mechanism depth (20 points)

**Rooted in**: Brandeis "best evidence + self-rebuttal", Lin "cross-characterization + DFT confirms"

| Score | Criteria |
|-------|----------|
| 18-20 | ≥3 characterization techniques cross-confirm a single mechanism. DFT or theory present and used as confirmation (not motivation). Self-rebuttal: paper considers and addresses an alternative explanation. |
| 14-17 | 2-3 techniques. Mechanism stated but not cross-confirmed. Theory may be missing or used loosely. |
| 10-13 | 1-2 techniques. Mechanism asserted without rigorous evidence chain. |
| 5-9 | Phenomenological description only — "X happened, here's a guess why." |
| 0-4 | No mechanism reasoning, just data dump. |

**Common deductions**:
- DFT used as motivation rather than confirmation: -5
- No alternative mechanism considered: -3
- Mechanism not anchored to named theory (Goldschmidt etc.): -3

## Dimension 3 — Data presentation precision (15 points)

**Rooted in**: Lin Rule 3 (number precision system)

| Score | Criteria |
|-------|----------|
| 14-15 | All numbers at correct precision (PCE 2dp, Voc 2-3dp). Control vs treated parallel-formatted with same precision. Statistical sample noted (∼N). Negligible differences described in words. |
| 10-13 | Mostly correct but 1-2 inconsistent precisions. |
| 6-9 | Multiple precision errors. Control comparison missing or wrongly formatted. |
| 3-5 | Numbers given without context, no control, no statistics. |
| 0-2 | Vague claims ("significantly higher") replace numbers. |

**Common deductions**:
- "Significantly improved" without numbers: -3 each occurrence
- Inconsistent decimal places: -2
- Control sample size missing: -2

## Dimension 4 — Structure & argument flow (15 points)

**Rooted in**: Harvard "structure is strongest predictor of thesis grade", Lin "diamond paragraph + Results 5-block"

| Score | Criteria |
|-------|----------|
| 14-15 | Every paragraph has 4-step diamond. Results section has 5-block flow including mechanism schematic. Intro opens with known-vs-unknown gap. Argument flows experimental → finer → DFT-confirms → schematic. |
| 10-13 | Most paragraphs follow diamond. Schematic present but block ordering imperfect. |
| 6-9 | Many paragraphs missing significance/mechanism step. No schematic block. |
| 3-5 | Paragraph structure ad-hoc. Argument logic unclear. |
| 0-2 | No discernible structure. |

**Common deductions**:
- Missing mechanism schematic block: -5 (this is Lin's signature; cannot be missing)
- Intro uses importance-opener instead of gap: -3
- DFT placed before experiments (motivation pattern): -4

## Dimension 5 — Citation narrative integration (15 points)

**Rooted in**: Harvard "literature review depth", Lin Rule 5 "year + author + specific finding"

| Score | Criteria |
|-------|----------|
| 14-15 | All citations integrated as narrative ("In 2017, X et al. showed that..."). Field history traced chronologically. Citations support specific claims. |
| 10-13 | Some narrative, some footnote-style ([14, 22, 23] dumps). |
| 6-9 | Mostly footnote-style. Citations not tied to specific findings. |
| 3-5 | Citation lists without context. |
| 0-2 | Citations missing where they should be, or fabricated. |

**Common deductions**:
- Multi-ref dumps ([14, 22, 23]) without context: -2 each occurrence
- Year not given: -1 each
- Finding not paraphrased: -1 each

## Dimension 6 — Language purity (15 points)

**Rooted in**: Lin Rule 7 (British English) + Rule 8 (anti-AI) + Layer 5 (anti-pattern)

| Score | Criteria |
|-------|----------|
| 14-15 | Zero Tier 1/3/4 anti-AI hits. Tier 2 hits ≤2 across whole document. Consistent British English. Sentence length CV >0.30. Active/passive voice used correctly. |
| 10-13 | 1-2 Tier 2 hits. American/British inconsistent. CV 0.20-0.30. |
| 6-9 | Tier 1 or Tier 3 hits present. Mixed dialects. CV <0.20. |
| 3-5 | Multiple Tier 1 hits. Reads obviously like AI output. |
| 0-2 | Pervasive AI signature throughout. |

**Common deductions** (from anti-ai.md, calibrated):
- Each Tier 1 hit (delve, intricate, showcase, etc., count=0 in Lin): -2
- Each Tier 1.5 over-density (>1 underscore / >1 pivotal / >2 notably per paper): -1 each
- Each Tier 3 always-flag template phrase: -2
- Each Tier 3 conditional ("In recent years" >1 per paper): -1
- Mixed dialect (US ↔ UK within same paper, except `whilst`): -2
- Sentence length CV <0.20: -3
- `whilst` not used at all (missing Lin's signature British signal): -1

---

## Tier mapping (Harvard 4-tier)

| Total | Tier | Equivalent venue (chem/materials) |
|-------|------|-----------------------------------|
| 90–100 | **Outstanding** | JACS / Nature sub-journal level |
| 75–89 | **Very Good** | Adv. Mater. / Adv. Funct. Mater. level |
| 60–74 | **Acceptable** | Submittable after major revision |
| 0–59 | **Unacceptable** | Restructure before retry |

---

## Output format (after audit)

```markdown
# Scoring Report

## Total: 78 / 100 — Very Good (Adv. Mater. tier)

## Per-dimension breakdown

### 1. Originality & differentiation: 16 / 20
- ✅ Strong: GASCN dual-mechanism framing is genuinely novel (D-1 strength).
- ⚠️ Gap: Only Tong et al. 2018 cited as direct competitor; missing Wu 2019 and Tong 2021 which are closer.
- Tier reasoning: differentiator clear but literature comparison shallow.

### 2. Evidence & mechanism depth: 17 / 20
- ✅ Cross-confirmed: SEM + XRD + PLQY + TRPL + in-situ PL all converge on grain-size mechanism.
- ⚠️ Gap: No DFT to confirm GA-cation surface binding; theory anchor (Lewis base coord.) cited but not quantified.
- ✅ Self-rebuttal in last paragraph (rules out compositional alone effect).

### 3. Data presentation precision: 13 / 15
- ✅ All PCE/Voc/Jsc/FF at correct precision.
- ⚠️ "PL intensity 4× greater" should be "(intensity X → Y)"
- ⚠️ Sample size N=30 noted in Fig 1c but not in Sec 3 ("≈30 PSCs" missing).

### 4. Structure & argument flow: 13 / 15
- ✅ Diamond paragraph in 7/8 paragraphs.
- ❌ Mechanism schematic block — exists but is one paragraph not full block.
- ✅ DFT correctly placed as confirmation.

### 5. Citation narrative integration: 11 / 15
- ⚠️ Two multi-ref dumps: [26, 38-40] in para 4, [54-56] in para 6.
- ✅ De Marco 2016, Ren 2023 narratively integrated.

### 6. Language purity: 8 / 15
- ❌ "delve into" at line 47 — Tier 1 hit (-2)
- ❌ "comprehensive understanding" at line 89 — Tier 2 (-1)
- ❌ "leverage" at line 102 — Tier 2 (-1)
- ⚠️ Mixed: "characterise" + "characterization" both used (-2)
- ⚠️ Sentence CV = 0.18 in Sec 3 (-3)

## Radar profile
Strongest: Evidence depth (17/20). Weakest: Language purity (8/15). Improving language purity to 13 would lift overall to 83 (Very Good → near Outstanding).

## Top 3 fix priorities

1. **[+5 pts, 30 min]** Replace 3 anti-AI hits + standardize British English (Dim 6)
2. **[+2 pts, 15 min]** Replace [26, 38-40] dumps with narrative citations (Dim 5)
3. **[+2 pts, 60 min]** Expand mechanism schematic into full block with theory anchor (Dim 4)

## Submission readiness
At 78 (Very Good): submit to Adv. Funct. Mater. or similar mid-tier. Fix Top 3 to push toward Adv. Mater.

## Encouragement
你的 evidence chain (17/20) 是扎實的——尤其 SEM+XRD+PLQY+TRPL 四連印證寫得很有說服力。
低分集中在 Language purity，那是相對機械、可以一次修完的部分。Top 3 先解決，1.5 小時內可以從 78 拉到 85+。
```

---

## Hard rules

1. Score **must** be backed by specific line / paragraph references — never just a number.
2. Tier ceilings are honest — 89 is Very Good, not Outstanding. No rounding up.
3. Encouragement (if <70) **must** be evidence-anchored — see `workflow/05_scoring.md` for banned generic patterns.
4. Top 3 fixes always sorted by `points_gained / minutes_required`.
