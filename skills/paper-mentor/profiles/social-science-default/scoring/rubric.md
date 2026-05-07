# Scoring Rubric — social-science-default (100-point, 6-dimension)

Calibrated for empirical social science. Different weighting than chem-eng — theoretical contribution and methodological rigor are weighted higher.

## Dimensions and weights

| # | Dimension | Weight |
|---|-----------|--------|
| 1 | Theoretical contribution & framing | 20 |
| 2 | Methodological rigor | 25 |
| 3 | Statistical / evidentiary precision | 15 |
| 4 | Structure & argument flow (IMRaD) | 15 |
| 5 | Citation integration (APA narrative) | 10 |
| 6 | Language purity (no AI flavor, causal discipline) | 15 |
| **Total** | | **100** |

---

## Dimension 1 — Theoretical contribution & framing (20)

| Score | Criteria |
|-------|----------|
| 18-20 | Clear theoretical claim. Engages 2+ named theorists with specific concepts. Frames against 3+ specific competing studies. Differentiator is sharp. |
| 14-17 | Theoretical contribution stated but not deeply engaged. 1 theorist cited. |
| 10-13 | Atheoretical or vague ("contributes to the literature on..."). |
| 5-9 | Empirical-only with no theoretical framing. |
| 0-4 | No theoretical engagement. |

## Dimension 2 — Methodological rigor (25)

| Score | Criteria |
|-------|----------|
| 22-25 | Sample, sampling frame, IRB, validity, reliability all reported. Pre-registered or robustness checks shown. Identification strategy explicit. |
| 17-21 | Most methods reported. 1-2 gaps (e.g. no robustness checks). |
| 12-16 | Sampling unclear, validity not addressed. Replication would be hard. |
| 6-11 | Significant methodology gaps. Causal claims without identification. |
| 0-5 | Methods section is opaque or missing. |

**Common deductions**:
- IRB / ethics not stated: -3
- No power analysis (where appropriate): -2
- Causal language without ID strategy: -5
- No robustness checks: -3

## Dimension 3 — Statistical / evidentiary precision (15)

| Score | Criteria |
|-------|----------|
| 14-15 | All coefficients reported with CIs. Effect sizes given. p-values formatted correctly. Subgroup N reported. |
| 10-13 | Stats reported but inconsistent format (some with CI, some without). |
| 6-9 | Stats present but vague ("significant", "substantial" without numbers). |
| 3-5 | Numbers appear without context. |
| 0-2 | No quantitative evidence. |

## Dimension 4 — Structure & argument flow (IMRaD) (15)

| Score | Criteria |
|-------|----------|
| 14-15 | Clean IMRaD. Hypotheses numbered. Each section answers what it should. Limitations dedicated section. |
| 10-13 | IMRaD present, hypotheses implied. Structure mostly clean. |
| 6-9 | Sections mixed (Methods bleeds into Results, etc.). |
| 3-5 | No clear structure. |
| 0-2 | Random / essay-like (use `humanities-default` if intentional). |

**Critical**: Limitations section missing → -5 automatic.

## Dimension 5 — Citation integration (APA narrative) (10)

| Score | Criteria |
|-------|----------|
| 9-10 | All citations as Author (Year) with specific finding paraphrased. Field history traced. |
| 7-8 | Most citations narrative, occasional bare (Smith, 2020). |
| 4-6 | Citation lists / dumps appear. |
| 1-3 | Mostly bare citations. |
| 0 | Missing or fabricated citations. |

## Dimension 6 — Language purity (15)

| Score | Criteria |
|-------|----------|
| 14-15 | 0 Tier 1 anti-AI hits. Causal discipline maintained. Sentence variability OK. APA tone consistent. |
| 10-13 | 1-2 Tier 2 hits (e.g. "robust" misused). Causal language tight. |
| 6-9 | Tier 1 hits present. 1 causal overreach. |
| 3-5 | Multiple Tier 1 hits. Pervasive causal language without ID. |
| 0-2 | AI signatures throughout. |

**Common deductions**:
- Each causal overreach (Tier 5): -3 (academic credibility)
- Each "significant" without p-value: -1
- Each Tier 1 anti-AI: -2

---

## Tier mapping

| Score | Tier | Equivalent venue |
|-------|------|------------------|
| 90–100 | Outstanding | AJS / APSR / QJE / Psych Science |
| 75–89 | Very Good | Mid-tier flagship (Social Forces, AJPS) |
| 60–74 | Acceptable | Specialty journals after revision |
| 0–59 | Unacceptable | Major restructure |

## Hard rules

1. Causal overreach → automatic deduction even if other dims look good
2. Missing limitations section → -5 from Dim 4 ceiling
3. p-hacking signals (only reporting significant subgroups) → flag for advisor review (academic integrity issue)
4. Always show specific line / table references for deductions
