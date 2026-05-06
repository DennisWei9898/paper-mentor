# Sample Grading Report

> What a complete Phase 4 + 5 output looks like. Use this as a reference for what to expect when you ask the professor to grade your draft.

**Input**: a fabricated Results section about "GASCN-modified Sn-Pb perovskites" (synthetic, do not cite).

---

# Validation Report

## Per-paragraph audit

### Paragraph 1 (lines 1–8)

> "Recently, perovskite solar cells have garnered significant attention due to their high efficiency. In this paper, we present a comprehensive study of GASCN as an additive. We delve into the mechanism by which GASCN enhances device performance through a multifaceted approach involving SEM, XRD, and PL."

**Issues**:
- Layer 1 (structure): ❌ 4-step diamond completely missing
- DNA Rule 1: ❌ no question, data, mechanism, or significance — this is pure setup
- DNA Rule 2: ❌ "Recently, perovskite solar cells have garnered significant attention" — banned template opener (Tier 3)
- DNA Rule 8: ❌ "delve into" Tier 1, "comprehensive" Tier 2, "multifaceted" Tier 1
- DNA Rule 5: ⚠️ no citations where Tong 2019 or Park 2022 should be cited

**Recommended rewrite**: This paragraph should not exist as written. It belongs in the Introduction (which probably already covers this). For Results Block 1, you need:
> "To investigate the role of GASCN in modulating Sn-Pb perovskite crystallization, we fabricated p-i-n PSCs with 0%, 5%, 10%, and 20% GASCN molar additions (Figure 1a). The champion device with 10% GASCN achieved 22.34% PCE, with Voc of 0.87 V, Jsc of 31.84 mA cm⁻², and FF of 80.02%, compared to 19.12% PCE for the 0% control."

### Paragraph 2 (lines 10–17)

> "SEM images show that the GASCN films have larger grains than the control. The grain size increased significantly. This suggests that GASCN promotes grain growth, which is in qualified agreement with previous reports. The PL data confirms this picture."

**Issues**:
- Layer 1: ⚠️ partial diamond — has ②③④ but ① is implicit
- DNA Rule 3: ❌ "larger grains" / "increased significantly" — no numbers
- DNA Rule 4: ⚠️ "confirms" too strong for PL evidence; should be "supports" or "is consistent with"
- DNA Rule 8: Notably the phrase "in qualified agreement with" is correct Lin usage ✅
- DNA Rule 9: ⚠️ no Pattern A/B/C closer

**Recommended rewrite**:
> "To verify the morphological impact of GASCN, we examined SEM images (Figure 2a,b). The average cluster size increased from 0.4 μm in the 0% film to 1.1 μm at 10% GASCN — a 2.75-fold enlargement. We attribute this to slowed crystallization kinetics in the chaotropic-modified precursor, in qualified agreement with reports on GA-cation incorporation in MAPbI₃. The PL intensity increase (4× over control, Figure 2c) supports this picture, indicating reduced trap-assisted recombination at fewer grain boundaries. This morphological enhancement underpins the device improvements reported in Block 1."

---

## Anti-AI density check

Across the 8-paragraph section:
- Tier 1 hits: **6** (delve ×2, multifaceted, intricate ×2, showcasing) → ❌ critical
- Tier 1.5 hits: 4 (notably ×3, pivotal ×1) → ⚠️ over density
- Tier 2 hits: 5 (comprehensive ×2, leverage ×2, robust ×1) → ⚠️ Dim 6 deduction
- Tier 3 hits: 2 ("garnered significant attention", "It is important to note") → ❌ critical
- Tier 4 hits: 1 ("In conclusion, this study showcases...") → ❌ critical

**Sentence length CV**: 0.14 (10 paragraphs sampled) — below 0.20 threshold → AI rhythm flag.

**Active/passive distribution**: 65% passive in own-results sections (should be 30-40% max).

---

## Theory anchor check

Required for mechanism schematic block:
- ❌ No mechanism schematic block exists in this draft
- ❌ No Goldschmidt / Lewis base / Ostwald / La Mer / Williamson-Hall references found

→ Major Dim 4 deduction (signature Lin element missing).

---

# Scoring Report

## Total: 56 / 100 — **Unacceptable** tier

This paper has structural problems. Restructure before retry.

## Per-dimension breakdown

### 1. Originality & differentiation: 12 / 20
- ⚠️ Differentiator stated ("dual function") but not substantiated by literature comparison
- ❌ No competitive papers cited specifically (Tong 2019, Kim 2024, Park 2022 missing)
- Tier reasoning: claim of novelty without proof of novelty

### 2. Evidence & mechanism depth: 14 / 20
- ✅ 3 techniques used (SEM, XRD, PL)
- ❌ Mechanism not anchored to named theory
- ❌ No DFT or self-rebuttal
- Tier reasoning: phenomenological description, no rigorous evidence chain

### 3. Data presentation precision: 6 / 15
- ❌ "Significantly improved" (×4 occurrences) without numbers
- ❌ Inconsistent decimal places: 22.3% vs 0.81 V vs 80%
- ❌ No statistical sample noted
- Tier reasoning: data exists but not presented to Lin standard

### 4. Structure & argument flow: 4 / 15
- ❌ Only 1 of 8 paragraphs follows diamond structure
- ❌ No Block 4 (mechanism schematic) — automatic -5
- ❌ DFT not present (cannot evaluate placement, but absence is a gap)
- ⚠️ Block ordering: starts with mechanism speculation before data
- Tier reasoning: structure is the strongest predictor of thesis grade (Harvard finding) — this fails

### 5. Citation narrative integration: 9 / 15
- ❌ 3 multi-ref dumps ([12, 14, 17], [22, 25-28], [31-35])
- ⚠️ Year given for 2 of 8 cited works
- ❌ Specific findings not paraphrased — citations are decorative
- Tier reasoning: citations exist but not narratively integrated

### 6. Language purity (no AI flavor): 11 / 15
- ❌ 6 Tier 1 hits (-12 if applied per-hit, capped at -8)
- ❌ 3 Tier 3-4 template hits (-6)
- ⚠️ Sentence CV 0.14 (-3)
- ⚠️ Mixed dialect (whilst/while inconsistent) (-2)
- (capped at 11/15 floor; if uncapped: -25)
- Tier reasoning: heavy AI signature throughout

## Radar profile

> Strongest: Originality (12/20). Weakest: Structure (4/15). Improving structure to 11 (basic diamond + schematic block) would lift overall to 63 — still Acceptable but not yet Very Good.

## Top 3 fix priorities (cost × impact)

1. **[+8 pts, 4 hours]** Add Block 4 mechanism schematic + theory anchors (Dim 4: +6, Dim 1: +2)
2. **[+8 pts, 2 hours]** Rewrite all paragraphs in 4-step diamond + add specific numbers everywhere (Dim 1, 3, 4 all benefit)
3. **[+5 pts, 1 hour]** Remove Tier 1 anti-AI words + standardize British English (Dim 6)

**Total potential**: 56 → 77 (Acceptable → Very Good) in ~7 hours.

## Submission readiness

At 56: **do not submit**. The structural and language problems will get this rejected at any peer-reviewed venue without major revision.

If you do the 3 fixes above and reach 77+, the paper is submittable to mid-tier (ACS Appl. Mater. Interfaces, RSC Adv.). To reach Adv. Mater. tier (85+), you also need to add literature comparison + DFT confirmation.

## Encouragement

Your 14/20 in Evidence is a real strength — the 3-technique cross-confirmation is a Lin-style move and you instinctively did it. The structure and language problems are mechanical and easy to fix systematically. The science isn't broken; the writing is.

Top 3 first. Re-submit for re-grading.

---

## How to read this report

| Symbol | Meaning |
|--------|---------|
| ✅ | Pass — keep as is |
| ⚠️ | Warning — improve if time |
| ❌ | Critical — must fix before submission |

Lines like "Dim 6: -3" mean "Dimension 6 deduction of 3 points." The points sum to your final score.

The Top 3 list is sorted by **points gained per minute of work**. Always do them in order.
