# Term Bank — Theory Anchors

Mechanism schematics MUST cite 1-2 named theories from this list. This is what makes the writing "feel like" Lin's papers.

---

## Why theory anchors matter

Lin's mechanism descriptions are never standalone observations. Every claim is anchored to a named existing concept. This:
- Connects the work to the broader literature
- Demonstrates that the author understands the field
- Provides reviewers with a familiar conceptual hook

**Without an anchor**: "We see grain growth, probably due to slowed crystallization."  
**With an anchor**: "This grain growth is consistent with Ostwald ripening kinetics, where larger grains grow at the expense of smaller ones during the extended cooldown."

---

## Master list (chemistry / materials / device physics)

### Crystallization

| Term | When to use |
|------|------------|
| **Goldschmidt tolerance factor** | Discussing structural stability of ABX₃; t = (rA + rX) / [√2(rB + rX)] |
| **Lewis base coordination** | Solvent (DMSO/DMF) or additive interactions with Pb²⁺ |
| **Ostwald ripening** | Grain coarsening; larger grains grow at expense of smaller |
| **La Mer model** | Nucleation-growth separation (burst nucleation + growth) |
| **Williamson-Hall analysis** | Quantifying microstrain and crystallite size from XRD broadening |

### Optoelectronics

| Term | When to use |
|------|------------|
| **Quasi-Fermi level splitting (Δμ)** | Non-radiative recombination losses, V_OC limit |
| **Generalized Planck's law** | Connecting PL spectrum to detailed balance |
| **Burstein-Moss shift** | Bandgap apparent shift due to filling of conduction band |
| **Shockley-Queisser limit** | Theoretical efficiency ceiling |
| **Urbach energy** | Sub-bandgap tail, energetic disorder |

### Charge transport

| Term | When to use |
|------|------------|
| **Bimolecular recombination** | Band-to-band recombination (also non-rad shallow trap) |
| **Trap-assisted (SRH) recombination** | Recombination through deep trap states |
| **Diffusion length / drift length** | Carrier transport vs extraction |
| **Built-in potential (V_bi)** | From M-S analysis, drives charge separation |

### Surface / interface

| Term | When to use |
|------|------------|
| **Surface passivation** | Reducing dangling bonds / shallow traps at interfaces |
| **Energy level alignment** | Band offset between perovskite and transport layers |
| **Dipole formation** | Interface dipole modifying alignment |

### Stability

| Term | When to use |
|------|------------|
| **Sn²⁺ to Sn⁴⁺ oxidation** | Sn-Pb perovskite degradation |
| **Halide segregation / migration** | Wide-bandgap perovskite Br-rich / I-rich phase formation under light |
| **Hydration / proton extraction** | Moisture-induced MAPbI₃ decomposition |

### Additive engineering

| Term | When to use |
|------|------------|
| **Chaotropic agent** | Disrupts secondary bonding (e.g. GASCN, urea) |
| **Pseudohalide** | SCN⁻, OCN⁻ — replaces or complements halide |
| **2D / 3D bulk hetero structure** | Wide-bandgap 2D capping over 3D bulk |

---

## How to weave anchors into text

**Pattern 1**: As a parenthetical confirmation
> "The grain size increased from 310 nm to 1170 nm (Ostwald ripening regime)..."

**Pattern 2**: As the explanatory mechanism
> "We attribute this to Lewis base coordination between DMSO and Pb²⁺, which weakens the [PbI₆]⁴⁻ octahedral packing."

**Pattern 3**: In the schematic walk-through
> "In stage III, the corner-sharing configuration emerges as predicted by the Goldschmidt tolerance factor (t > 1 for FA⁺-rich compositions)."

---

## Audit rule

In Phase 4, when reviewing a mechanism paragraph or schematic description:
1. Search for any term from this list (case-insensitive substring match)
2. If 0 hits → ⚠️ Dimension 1 (originality): -3 points
3. If theory is cited but used incorrectly (e.g. Goldschmidt for non-perovskite): -2 + flag for content review

---

## When student does not know which anchor to use

Ask:
> 「你的 mechanism 想說的是哪一類？
> A. 結構 / 結晶相關 → Goldschmidt / La Mer / Ostwald
> B. 介面 / 鈍化 → surface passivation / energy alignment
> C. 光電性質 → Quasi-Fermi splitting / Urbach energy
> D. 穩定性 → halide migration / Sn oxidation
> 從你的數據判斷，哪個最 fit？」

If still unsure, suggest reading 2-3 papers and seeing what theory anchor they use.
