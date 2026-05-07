# Voice — Computer Science (9 rules)

## Rule 1: Section structure

Standard CS paper structure (varies slightly by venue):

```
1. Introduction
2. Related Work / Background
3. Method / Approach (often math-heavy)
4. Experiments / Evaluation
   - Setup
   - Main Results (table)
   - Ablations
   - Analysis
5. Discussion / Limitations
6. Conclusion
```

Number sections explicitly (1, 2, 3 — and 3.1, 3.2 sub-sections).

## Rule 2: Explicit contribution list

Most CS papers end the Introduction with a **bulleted contribution list**:

```
The contributions of this paper are:
- We propose [Method X], a [type] that [does Y] (Section 3).
- We prove that X achieves [property] under [assumptions] (Theorem 1).
- We show empirically that X outperforms [baselines] by [N%] on [benchmarks] (Section 5).
- We release code, data, and trained models at [URL].
```

This is mandatory. Reviewers look for it.

## Rule 3: Math notation discipline

| Convention | Example |
|-----------|---------|
| Variables defined on first use | "Let $\theta \in \Theta$ denote model parameters." |
| Inline math in $...$ | $\theta$, $\mathcal{L}$ |
| Display math for important equations | $$\mathcal{L}(\theta) = ...$$ |
| Numbered equations referenced | "From (3) we have..." |
| Bold for vectors, calligraphic for sets, italic for scalars | $\mathbf{x}$, $\mathcal{D}$, $n$ |

## Rule 4: Empirical claims with baselines and significance

Every empirical claim needs:
- **Baseline(s)** clearly identified
- **Metric(s)** specified
- **Statistical reliability** — std dev across seeds (preferred 5+ seeds for ML)
- **Sample / dataset size**

❌ Bad: "Our method achieves better accuracy."
✅ Good: "Our method achieves 87.3 ± 0.4 accuracy (5 seeds) on CIFAR-10, compared to 84.1 ± 0.5 for the ResNet-50 baseline (Table 2)."

## Rule 5: Reproducibility statement

Mandatory section / paragraph specifying:
- Code release URL (or "code will be released upon acceptance" if anonymous review)
- Dataset (citation, version)
- Hardware (GPU type, count)
- Training time / inference time
- Hyperparameters (in main paper or appendix)
- Random seed information

Without this, expect reviewer pushback.

## Rule 6: Related work as conversation, not exhaustive list

Group prior work thematically, not chronologically:

```
We organize prior work into three threads.

**Approaches based on X.** Smith et al. [12] proposed... Subsequent work [13, 14, 15] extended this by... Our work differs in that we...

**Approaches based on Y.** Jones et al. [22] introduced...

**Theoretical analyses.** Brown [33] proved that... We build on this by...
```

Don't list every paper ever published. Pick the most relevant, group, position.

## Rule 7: Hedging in CS

| Confidence | Verbs |
|-----------|-------|
| Theorem/proven | proves, guarantees, ensures (with assumptions) |
| Empirical with statistical evidence | demonstrates, shows, achieves, outperforms |
| Empirical without baseline / weak | suggests, indicates, appears to |
| Ablation / case study | suggests that |

⚠️ **CS pitfall**: don't use "demonstrates" without baselines. Don't say "outperforms" without statistical comparison.

## Rule 8: Anti-AI blacklist

See `anti-ai.md`. Different from social science / humanities — "robust" and "leverage" are legitimate technical terms in CS:
- "robust to adversarial input" ✅
- "robust evaluation" ❌ (vague)
- "leverage parallelism" ✅
- "leverage existing methods" ❌ (vague)

## Rule 9: Limitations section is mandatory (especially in ML/HCI)

Top-tier ML venues now require explicit limitations sections. Cover:
- Computational cost (FLOPs, GPU-hours)
- Generalization beyond evaluation domain
- Failure modes (when does the method break?)
- Ethical / societal considerations (especially for ML systems)

---

## 5-Layer style decomposition

### Layer 1 — Section skeleton
Standard CS structure (Intro / Related / Method / Experiments / Discussion). Missing Experiments → critical for empirical paper.

### Layer 2 — Argument flow
Problem → Method → Theorem (if any) → Empirical results → Ablations → Analysis. DFT-equivalent in ML is theorem analysis or ablations: come AFTER main empirical results, not before.

### Layer 3 — Syntax preferences
- "We propose [Method] which..."
- "Our method achieves [metric] of [N], outperforming [baseline] by [Δ]."
- "Table N shows that..."
- "Figure N visualizes..."
- "We argue that..." (when arguing rather than measuring)

### Layer 4 — Theoretical / empirical anchors
ML: capacity, generalization bound, Lipschitz constants, convergence.
Systems: throughput, latency, scalability laws.
SE: empirical software engineering metrics, Mining Software Repositories.
HCI: user-study statistics, qualitative coding.

### Layer 5 — Anti-pattern
- ❌ Empirical claim without baseline
- ❌ Ablation table missing for "method = X + Y + Z"
- ❌ "Significant improvement" without effect size
- ❌ AI signatures (delve, intricate, multifaceted — see anti-ai.md)
- ❌ Missing reproducibility statement
- ❌ Theorem without proof / proof sketch
