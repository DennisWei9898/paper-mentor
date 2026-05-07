# Scoring Rubric — cs-default (100-point, 6-dimension)

Calibrated for CS papers (ML, systems, SE, HCI). Reproducibility weighted heavily.

## Dimensions and weights

| # | Dimension | Weight |
|---|-----------|--------|
| 1 | Technical contribution & novelty | 20 |
| 2 | Empirical / theoretical rigor | 25 |
| 3 | Reproducibility & engineering | 15 |
| 4 | Structure & narrative | 10 |
| 5 | Related work positioning | 15 |
| 6 | Language quality (no AI flavor) | 15 |
| **Total** | | **100** |

---

## Dimension 1 — Technical contribution & novelty (20)

| Score | Criteria |
|-------|----------|
| 18-20 | Clear, specific contribution. ≥3 directly competitive prior works addressed. Differentiator stated as concrete property (faster / more accurate / less data / different formal guarantees). |
| 14-17 | Contribution clear, somewhat differentiated. 1-2 competitors. |
| 10-13 | Vague contribution ("we improve X"). Differentiator unclear. |
| 5-9 | Incremental work framed as transformative. |
| 0-4 | No clear contribution. |

**Common deductions**:
- "Novel" without naming what's specifically new: -3
- Hype words (revolutionary, groundbreaking): -3 each
- No baseline comparison: -5

## Dimension 2 — Empirical / theoretical rigor (25)

For empirical (ML, systems, SE, HCI):
| Score | Criteria |
|-------|----------|
| 22-25 | Multiple datasets / benchmarks / scenarios. Strong baselines (current SoTA). Statistical reliability (5+ seeds, error bars, CIs). Comprehensive ablations. Failure case analysis. |
| 17-21 | 1-2 benchmarks. Reasonable baselines. Some statistical reliability. Partial ablations. |
| 12-16 | Single benchmark. Weak baselines (or comparing only to own old version). No std dev / CI. |
| 6-11 | Toy experiments. No proper baselines. |
| 0-5 | No empirical evaluation. |

For theoretical:
| Score | Criteria |
|-------|----------|
| 22-25 | Theorems stated precisely, all assumptions explicit, full proofs (or rigorous proof sketches with appendix). |
| 17-21 | Theorems mostly precise. Proofs mostly complete. |
| 12-16 | Informal claims. Proof sketches that hand-wave. |
| 0-11 | Claims without proof or proof attempt. |

**Common deductions**:
- Missing ablation for compound method: -5
- Single seed (deterministic claim): -3
- Cherry-picked benchmark: -5
- Comparing to outdated baselines (>2 yrs old): -3

## Dimension 3 — Reproducibility & engineering (15)

| Score | Criteria |
|-------|----------|
| 14-15 | Code released. Dataset specified with version. Hardware listed. Hyperparameters in main paper or appendix. Training time. Random seeds. |
| 10-13 | Most reproducibility info present. 1-2 gaps. |
| 6-9 | Reproducibility info partial; would be hard to replicate. |
| 3-5 | Major gaps; replication not feasible. |
| 0-2 | No reproducibility statement. |

**Common deductions**:
- No code release statement: -4
- No hyperparameters: -3
- No hardware specs: -2
- No dataset version: -2

## Dimension 4 — Structure & narrative (10)

| Score | Criteria |
|-------|----------|
| 9-10 | Clean section structure. Contribution list in Intro. Smooth flow Method → Experiments → Discussion. Limitations section. |
| 7-8 | Mostly clean structure. Minor flow issues. |
| 4-6 | Sections out of order (e.g., Related Work after Method). |
| 1-3 | Disorganized. |
| 0 | No discernible structure. |

**Common deductions**:
- No contribution list in intro: -2
- No limitations section: -3
- Method buried inside Experiments: -2

## Dimension 5 — Related work positioning (15)

| Score | Criteria |
|-------|----------|
| 14-15 | Grouped thematically. Each thread engages 3-5 papers. Position vs each thread stated explicitly. SoTA correctly identified. |
| 10-13 | Mostly grouped. Some chronological listing. |
| 6-9 | Related work as catalog. Position unclear. |
| 3-5 | Related work missing major prior work. |
| 0-2 | No related work or fundamentally misrepresents prior work. |

**Common deductions**:
- Citation dumps without engagement: -2 each
- Missing key competitor (>500 citations): -3 to -5
- Misrepresenting cited work: -5 (academic concern)

## Dimension 6 — Language quality (15)

| Score | Criteria |
|-------|----------|
| 14-15 | 0 Tier 1/3/4 anti-AI hits. Tier 2 only when technically appropriate. Math notation consistent. Active voice used correctly. Sentence variability OK. |
| 10-13 | 1-2 Tier 2 ambiguous-usage hits. Mostly clean. |
| 6-9 | Tier 1 hits present. Inconsistent notation. |
| 3-5 | Multiple AI signatures. |
| 0-2 | Pervasive AI prose. |

**Common deductions**:
- Each Tier 1 hit (delve, intricate, etc.): -2
- Each Tier 4 ML-hype word (revolutionary, etc.): -3
- Inconsistent variable notation: -2
- "we" → "I" mid-paper: -1

---

## Tier mapping

| Score | Tier | Equivalent venue |
|-------|------|------------------|
| 90–100 | Outstanding | NeurIPS / ICML / ICLR (strong accept) / SOSP / S&P |
| 75–89 | Very Good | Mid-tier conference / journal acceptance |
| 60–74 | Acceptable | Workshop / specialty venue |
| 0–59 | Unacceptable | Not yet submittable |

## Hard rules

1. ML-hype words (Tier 4) → automatic cap at 80 (Outstanding floor)
2. Missing reproducibility → automatic cap on Dim 3 at 5
3. No baseline comparison → automatic cap on Dim 1 at 12
4. Cherry-picked benchmarks → flag for academic concern
5. Specific numbers / Table refs cited for every deduction
