# Results Template — chieh-ting-lin

Lin's Results sections follow a strict 5-block structure. Every block has a clear purpose. The mechanism schematic block (Block 4) is the **signature move** — see `mechanism_schematic.md` for that one in detail.

---

## Block 1 — Open with new method / device structure (Figure 1)

**Purpose**: Introduce what was made + champion device performance.

**Typical content**:
- Schematic of device structure
- Champion J-V curve (with and without treatment)
- Statistical distribution (∼30 devices)
- All 4 PV parameters (PCE, Jsc, Voc, FF) listed in figure caption

**Paragraph pattern**:
1. State experimental approach (1-2 sentences)
2. Champion device numbers (1 sentence with all 4 params)
3. Statistical distribution (1 sentence: "approximately 30 devices")
4. Concentration optimization (1 sentence with chosen %)

---

## Block 2 — Control vs treated core difference

**Purpose**: Show the most visually striking difference.

**Typical characterization**:
- SEM (top-view + cross-section)
- AFM (roughness)
- XRD (peak shifts, FWHM)
- Optical absorption

**Diamond paragraph for each measurement**:
1. ① Question: "To investigate why X% is optimal, we examined morphology by SEM..."
2. ② Data: cluster size 310 nm → 890 nm (1 min) → 1060 nm (2.5 min)
3. ③ Mechanism: "We attribute this to grain growth driven by..."
4. ④ Significance: "This larger grain size correlates with the device improvement shown in Block 1."

---

## Block 3 — Deeper mechanism evidence

**Purpose**: Cross-confirm with finer techniques.

**Typical characterization**:
- GIWAXS (preferred orientation, strain)
- TRPL (lifetime, recombination kinetics)
- in-situ PL (during processing)
- PLQY measurement
- Williamson-Hall analysis

**Cross-confirmation rule**: at least 3 techniques should support the same mechanism. Each paragraph for each technique, all converging.

**Example flow**:
> The TRPL data... → confirmed by PLQY... → consistent with Williamson-Hall analysis showing... → in-situ PL further reveals...

---

## Block 4 — Mechanism schematic ★ (the signature move)

**See `mechanism_schematic.md` for full detail.** This is non-negotiable for Lin-style writing.

Critical features:
- Visual schematic (Figure with multi-stage steps)
- Anchored to a NAMED existing theory (Goldschmidt / Lewis base / Ostwald / La Mer)
- 1 paragraph describing the multi-stage process
- DFT calculation appears here as **confirmation** (not motivation)

---

## Block 5 — Device performance closure

**Purpose**: Connect the mechanism back to device-level outcomes.

**Typical content**:
- Stability test (T80 / T90 under 1-sun illumination)
- Comparison to control over time
- Final summary table or radar chart

**Closing paragraph pattern**:
> Taken together, these results demonstrate that [treatment] [does mechanism] which leads to [device improvement]. This [paves the way for / highlights the critical role of / provides fundamental understanding of].

---

## Common deductions in Phase 4 audit

| Issue | Deduction |
|-------|-----------|
| Block 4 missing entirely | -5 (Dimension 4 — structure) |
| Block 4 lacks theory anchor | -3 |
| Blocks out of order (e.g. mechanism before observation) | -3 |
| DFT placed before experimental data | -4 (logic flow) |
| Less than 3 techniques cross-confirming | -4 (Dimension 2 — evidence depth) |

---

## Hard rules

1. **Every Results paragraph follows diamond structure** — 4 steps
2. **Block 4 is non-negotiable** — if missing, this section is incomplete
3. **DFT comes after experimental** — if a paper opens Block 3 with DFT, that is wrong-way
4. **Cross-confirmation requires ≥3 techniques** — fewer is acceptable evidence but not strong
5. **Numbers always parallel** — control and treated reported with same precision in same sentence
