# Mechanism Schematic — The Signature Move ★

The most distinctive feature of Lin's papers. Every Results section ends with one. If a student's draft does not have this, their paper will not "feel" like a Lin-style paper, regardless of other quality.

---

## What it is

A **multi-stage visual schematic** placed near the end of Results, accompanied by a paragraph that:

1. Walks through the schematic stages I → II → III → IV
2. Anchors each stage to a named existing theory or concept
3. Uses DFT or theoretical calculations as **confirmation**, not motivation

## Real examples from Lin's papers

### From Adv. Mater. 2022 (Du et al.) — Figure 3j
4-stage schematic of FAPbI₃ crystallization under aerosol-assisted conditions:
- I: Initial yellow δ-FAPbI₃ formed at 100°C
- II: Solvent vapor ingresses, [PbI₆]⁴⁻ octahedra rotate (Lewis base coordination)
- III: Octahedra transition from face-sharing to corner-sharing
- IV: Phase-pure α-FAPbI₃ with relaxed strain

Theory anchors: Lewis base coordination, Goldschmidt tolerance factor.

### From JACS 2025 (Dong et al.) — Figure 5a-c
3-stage schematic of GASCN-modulated crystallization:
- a: GASCN dissociation in precursor — chaotropic disruption of secondary bonds
- b: Slowed nucleation kinetics — extended crystallization window
- c: Larger grain growth via Ostwald ripening during cooldown

Theory anchors: chaotropic effect, Ostwald ripening, La Mer model.

---

## Structure of the accompanying paragraph

**Opening sentence**: "To visualize the proposed mechanism, we depict the [process] in [N] stages (Figure X)."

**Body**: For each stage:
- "In stage I, [observation] occurs, consistent with [theory anchor]."
- "Stage II shows [transformation], driven by [mechanism]."
- (etc.)

**DFT confirmation** (if present, comes here):
- "DFT calculations confirm this picture: the binding energy of [species] on [surface] is calculated as [value], in qualified agreement with the observed [phenomenon]."

**Closing**: "This stage-wise picture provides a unified explanation of the observations in Figures X-Y."

---

## Theory anchors (must use 1-2 per schematic)

From `term-bank/theory_anchors.md`:

- **Goldschmidt tolerance factor** (for ABX₃ structural stability)
- **Lewis base coordination** (for solvent / additive interactions with Pb²⁺)
- **Ostwald ripening** (for grain growth)
- **La Mer model** (for nucleation-growth)
- **Williamson-Hall analysis** (for strain quantification)
- **Quasi-Fermi level splitting** (for non-radiative loss)
- **Generalized Planck's law** (for radiative limit)
- **Burstein-Moss shift** (for doping-induced bandgap shift)
- **Shockley-Queisser limit** (for theoretical efficiency ceiling)

---

## Common student mistakes

| Mistake | Fix |
|---------|-----|
| No schematic at all | Cannot pass Phase 4 audit. Must add. |
| Schematic without theory anchor | Add 1-2 named concepts to the description |
| DFT placed BEFORE experimental data | Move DFT to be confirmation in Block 4 |
| Single-stage schematic | Should be multi-stage (3-4 minimum) |
| "I-II-III-IV" without explanation | Each stage needs 1-2 sentence narrative |

---

## How Phase 4 audits this

For each Results section:
1. Look for Figure with multi-stage process diagram
2. Check accompanying paragraph for stage-by-stage narrative
3. Search for theory anchor terms (use term-bank list)
4. Verify DFT (if present) appears AFTER experimental data

If 1 fails → ❌ critical (Dimension 4: -5)
If 2 fails → ⚠️ Dimension 4: -3
If 3 fails (no anchor) → ⚠️ Dimension 1: -3
If 4 fails (DFT first) → ❌ Dimension 2: -4

---

## When student says "我沒有 schematic figure 怎麼辦"

This is a real situation. Ask:
> 「你的數據有沒有支撐多階段機制？如果有，schematic 應該畫得出來。如果沒有，可能不是論文的問題，是研究設計的問題。我們先看你的證據鏈：你能畫出 [x→y→z] 三階段嗎？」

If the answer is "I cannot fill in the stages": flag as a Phase 1 issue (research design), not Phase 3 (writing). Route them back.
