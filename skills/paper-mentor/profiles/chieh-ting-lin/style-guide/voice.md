# Voice — 9 DNA Rules + 5 Style Layers

The core of the chieh-ting-lin profile. Every audit and scoring decision references this file.

---

## Part 1 — 9 DNA Rules (Mandatory)

### Rule 1: Diamond Paragraph (4-step)

Every paragraph follows:

```
① Question sentence  — what does this paragraph answer?
② Data sentence       — present specific numbers / observations
③ Mechanism sentence  — explain why
④ Significance sentence — connect to the broader research story
```

**Bad** (skips ③):
> The 10% GASCN film showed PCE of 22.34% versus 19.12% control. This is a significant improvement.

**Good** (4 steps complete):
> To assess whether GASCN modulates crystallization, we measured device PCE with and without addition. The 10% GASCN devices reached 22.34% PCE versus 19.12% for control, with FF improving from 76.29% to 80.02%. We attribute this to the chaotropic agent slowing crystallization kinetics, allowing larger grain growth as confirmed by SEM (cluster size 890 nm → 1170 nm). These results highlight the critical role of crystallization timing in determining final film quality.

### Rule 2: Introduction opens with "known vs unknown" gap

Do **not** open with "X is important because..." (importance opener). Open with a known-vs-unknown delimiter that motivates the work.

**Bad**:
> Perovskite solar cells have attracted significant attention due to their high efficiency and low cost.

**Good**:
> Although Pb-based PSCs now exceed 26% PCE, the bandgap mismatch with the ideal narrow-gap component for tandem solar cells leaves Sn–Pb perovskites as the only viable route — yet their crystallization kinetics remain poorly understood.

### Rule 3: Number precision system

| Quantity | Precision | Example |
|----------|-----------|---------|
| PCE (%) | 2 decimals | 22.34%, 19.12% |
| Voc (V) | 2-3 decimals | 0.87 V |
| Jsc (mA cm⁻²) | 2 decimals | 31.84 mA cm⁻² |
| FF (%) | 2 decimals | 80.02% |
| Lifetime (μs / ns) | integer or 1 decimal | 11 μs, 220 ns |
| Time (h) | integer | 2500 h |
| Statistical sample | with `∼N` notation | (∼30 PSCs) |
| Negligible difference | use word, not number | "negligible change in bandgap" |
| **Control comparison** | **same precision in parallel** | "from 3.08 μs to 11.32 μs" |

### Rule 4: Hedging language by evidence tier

| Evidence strength | Verbs / phrases |
|------------------|-----------------|
| Direct measurement (certain) | demonstrate, reveal, show, confirm, indicate |
| Indirect mechanism (inferred) | suggest, likely, may be attributed to, posit that, indicative of |
| Hypothesis (not yet confirmed) | possibly, potentially, we speculate, could be related to |

❌ **Banned**: prove, undoubtedly, it is clear that, obviously, definitely

### Rule 5: Citation as narrative, not footnote-dump

Format: `[Year] + [Author(s)] + [specific finding] + [ref]`

**Bad**:
> This was also reported in previous studies. [14, 22, 23]

**Good**:
> A 2017 study by De Marco et al. demonstrated that post-treating MAPbI3 with GASCN/IPA solution improved charge carrier lifetime by an order of magnitude. [14]

### Rule 6: A vs B comparison templates

Use one of:

```
While [A's result], [B shows different result]
In contrast, [B] compared with [A]
Although [A showed X], [B instead revealed Y]
Whilst [condition A], at [condition B] [different outcome]
```

**Example**:
> While the 0% PEASCN film red-shifts from 740 nm to 765 nm after 30 min illumination, the 2% PEASCN film shows a peak shift of only 2 nm.

### Rule 7: Dialect consistency (calibrated against Lin corpus)

Lin's 4 papers are **predominantly American spelling**, with **`whilst`** (11 occurrences) as the one consistent British signal.

| Form | Lin's actual usage | Recommendation |
|------|-------------------|----------------|
| **whilst** vs while | whilst preferred (11) | use `whilst` for contrast |
| behaviour vs behavior | behavior (8) > behaviour (2) | either; be consistent |
| characterise vs characterize | characterize (1) only | either; be consistent |
| optimise vs optimize | optimize (3) only | either; be consistent |
| colour vs color | not applicable | either |
| analyse vs analyze | not applicable | either |
| favourable vs favorable | favorable (7) only | either; be consistent |

**The actual rule**: pick US or UK at the start of writing, stick to it. The only mandatory British signal is **`whilst` for contrast** (Lin's distinctive choice). Mixing within a single paper → flag.

### Rule 8: AI-flavor blacklist

See `anti-ai.md` for the full list. Quick hits:

| Banned | Replace with |
|--------|--------------|
| comprehensive | detailed / systematic |
| innovative | novel / new |
| delve into | investigate / examine |
| leverage (non-technical) | utilise / employ |
| robust (non-technical) | stable / reliable |
| in conclusion | in summary / in short |
| notably | (delete; let data speak) |

### Rule 9: Paragraph closing — pick one of 3 patterns

```
Pattern A: "This [finding] paves the way for [future development]."
Pattern B: "These results highlight the critical role of [X] in [Y]."
Pattern C: "This work provides a fundamental understanding of [X], advancing the design of [Y]."
```

Do not close with weak generic statements like "This is interesting" or "Further work is needed."

---

## Part 2 — 5-Layer Style Decomposition

Used in Phase 4 audit. Each layer has its own check.

### Layer 1 — Section skeleton

**Results section follows 5-block formula**:
```
Block 1: Present new method / Figure 1 (device structure + champion J-V)
Block 2: Control vs treated core difference (SEM / XRD / morphology)
Block 3: Deeper mechanism evidence (GIWAXS / TRPL / DFT / in-situ)
Block 4: Mechanism schematic ★ (the signature move — see mechanism_schematic.md)
Block 5: Device performance closure (statistics, stability)
```

If a Results section does not have a mechanism schematic block, flag as critical.

### Layer 2 — Argument logic

```
Observation of improvement
   → Hypothesis
   → XRD initial evidence
   → Finer evidence (GIWAXS / in-situ PL)
   → DFT calculation "confirms" (★ DFT is always confirmation, never motivation)
   → Schematic visualization
   → Anchor to existing theory
```

**Critical**: DFT/calculation results come AFTER experimental evidence. If a paper opens with DFT predictions, that is a wrong-way pattern (LLMs often produce this).

### Layer 3 — Syntax preferences

High-frequency phrases (use these where appropriate):

**Attribution**:
- "We attribute X to Y"
- "X is identified as a key factor"
- "X is governed by Y"
- "X drives Y"
- "X facilitates the formation of Y"

**Data**:
- "increases from A (control) to B (treated 1) and C (treated 2), respectively"
- "exhibits a [property] of N"
- "decreases by N% upon treatment"

**Transitions**:
- "In strong contrast"
- "Accordingly,"
- "We then..."
- "Taken together,"

**Distinctive**:
- "in qualified agreement with" (more precise than "in good agreement with")

### Layer 4 — Theory anchors

Every mechanism schematic MUST cite 1-2 of these named theories/concepts:

- Goldschmidt tolerance factor
- Ostwald ripening
- Lewis base coordination
- La Mer crystallization model
- Williamson-Hall analysis
- Quasi-Fermi level splitting
- Generalized Planck's law
- Burstein-Moss shift
- Shockley-Queisser limit
- Urbach energy

If discussing mechanism without anchoring to a named concept → flag.

### Layer 5 — Anti-pattern (what is NEVER or RARELY in Lin's papers)

**Calibrated against actual Lin corpus**. See `anti-ai.md` for the verified counts.

**Truly absent (count = 0)** — must remove if found:
- ❌ Bullet points / numbered lists in body text
- ❌ Template openers: "It is important to note", "It is worth mentioning", "This paper aims to", "This study sheds light on", "garnered significant attention"
- ❌ "significantly higher/lower" without numbers
- ❌ Excessive hedging: "may potentially", "could possibly"
- ❌ AI signature words (Tier 1): delve, intricate, showcase, realm, tapestry, nuances, meticulous, encapsulates, navigate (non-physical)
- ❌ "In conclusion, this paper..."
- ❌ Subject inflation: "Our comprehensive study reveals..."

**Rare in Lin (Tier 1.5: ≤3 occurrences total across 4 papers)** — flag if density too high:
- ⚠️ underscore / underscoring (3 in corpus) — ≤1 per paper
- ⚠️ pivotal (3) — ≤1 per paper
- ⚠️ notably (9) — ≤2 per paper
- ⚠️ "In recent years" (1) — prefer specific year

If Tier 1 found in student draft → must remove.
If Tier 1.5 over-density → suggest reducing.

---

## How to use this file

Phase 4 audit references each section:
- DNA Rules 1-9 are checked sentence-by-sentence
- Layer 1-5 are checked at the section / paragraph level
- The combined output goes to Phase 5 scoring rubric

Phase 5 scoring weights map to:
- DNA 1, Layer 1 → Dimension 4 (structure)
- DNA 3 → Dimension 3 (data precision)
- DNA 4 → Dimension 2 (mechanism depth)
- DNA 5 → Dimension 5 (citation)
- DNA 7, 8, Layer 5 → Dimension 6 (language purity)
- Layer 4 → Dimension 1 (originality, partly)
