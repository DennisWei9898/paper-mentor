# Profile: chieh-ting-lin

## Who this is

This profile is modeled after **Prof. Chieh-Ting Lin** (林玠廷), Department of Chemical Engineering, National Chung Hsing University (NCHU). Trained on 4 of his representative papers (2020–2025).

| # | Paper | Role | Journal |
|---|-------|------|---------|
| 1 | Crystal Growth Modulation of Tin–Lead Halide Perovskites via Chaotropic Agent | Co-corresponding | JACS 2025 |
| 2 | Additive-Free Low-Temperature Crystallization of Stable α-FAPbI₃ | Contributing author | Adv. Mater. 2022 |
| 3 | Ambient Fabrication of Organic-Inorganic Hybrid Perovskite Solar Cells | Contributing author | Small Methods 2021 |
| 4 | Light-intensity and thickness dependent efficiency of planar PSCs | Contributing author | J. Mater. Chem. C 2020 |

## Field coverage

This profile is tuned for:
- ✅ Perovskite solar cells (n-i-p, p-i-n, all-perovskite tandem)
- ✅ Thin-film optoelectronics (LEDs, photodetectors)
- ✅ Crystallization mechanism studies (additive engineering, anti-solvent, crystallization kinetics)
- ✅ Materials characterization (SEM/XRD/PL/TRPL/GIWAXS/DFT)
- ✅ Adjacent: chemistry, applied chemistry, materials science (any field with similar paper structure)

⚠️ Less ideal but workable for:
- General chemical engineering (catalysis, separations) — diamond paragraph rule applies but term-bank is off
- Polymer / soft matter — adjust theory anchors

❌ Not applicable:
- Computational / pure ML papers (use future `cs-default` profile)
- Synthesis-only papers without device data

## Voice in one paragraph

Lin writes like a careful experimentalist who has done the calculations to back his claims. His sentences are dense but concrete: every claim is anchored to a number, every mechanism is anchored to a known theory (Goldschmidt / Lewis base / Ostwald), and every comparison is anchored to a control. He hedges deliberately based on evidence strength — `demonstrate` for direct measurement, `posit` for inference, `speculate` only for unconfirmed hypotheses. He almost never uses bullets, never uses templated openers ("In recent years..."), and never uses AI signature words.

The signature move: every Results section ends with a **mechanism schematic** that ties the observations to a named existing theory. This is the "招牌動作" — if your paper does not have one, you have not written like Lin.

## Files in this profile

```
profiles/chieh-ting-lin/
├── profile.md                          ← this file
├── style-guide/
│   ├── voice.md                        ← 9 DNA rules + 5 style layers (the core)
│   ├── anti-ai.md                      ← AI-flavor blacklist (Lin-tuned)
│   └── transitions.md                  ← transition word density rules
├── templates/
│   ├── abstract.md                     ← P1 (Adv. Mater.) + P2 (JACS) two styles
│   ├── introduction.md                 ← 3-section formula
│   ├── results.md                      ← Results 5-block formula
│   ├── mechanism_schematic.md          ← ★ the signature move
│   ├── conclusions.md                  ← 4-5 sentence formula
│   └── methods.md                      ← convention writing
├── term-bank/
│   ├── perovskite.md                   ← field-standard terminology
│   ├── characterization.md             ← how to describe characterization
│   └── theory_anchors.md               ← must-cite theoretical names
├── scoring/
│   └── rubric.md                       ← 100-point, 6-dimension grading
└── examples/
    └── paper_excerpts.md               ← annotated excerpts from the 4 papers
```

## How to load this profile

When `paper-mentor`'s Phase 0 detects chem/materials, it reads:
1. This `profile.md` (always)
2. `style-guide/voice.md`
3. `style-guide/anti-ai.md`
4. `scoring/rubric.md`

The rest (templates, term-bank, examples) are loaded on demand during the relevant phase.

## Caveats

- This is an **independent educational tool**, not officially endorsed by Prof. Lin or NCHU.
- Excerpts from his papers are quoted under fair use for educational purposes; DOIs are cited.
- The "voice" captured here is one researcher's read of the papers — it may diverge from how Lin himself would describe his style.
