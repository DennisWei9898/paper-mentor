# Profile: social-science-default

## Who this is

A **convention-based** profile for empirical social science writing. Not modeled after a specific advisor — instead calibrated against published genre conventions (APA 7, top journals like *American Journal of Sociology*, *American Political Science Review*, *Quarterly Journal of Economics*, *Psychological Science*).

> ⚠️ **Calibration honesty**: Unlike `chieh-ting-lin` which is anchored to 4 actual papers, this profile is anchored to **field conventions**. It is useful but less precise. Contributions of source-paper-anchored profiles welcome via PR.

## Field coverage

✅ **Strong fit**:
- Sociology
- Political science (positivist / quantitative)
- Psychology (quantitative)
- Economics (empirical)
- Quantitative anthropology
- Public policy / public administration

⚠️ **Workable but adjust manually**:
- Mixed-methods studies (IMRaD partially applies)
- Qualitative-only sociology / ethnography (use `humanities-default` for narrative chapters, this for analysis chapters)

❌ **Use a different profile**:
- Critical theory / cultural studies → `humanities-default`
- Computational social science with heavy ML → `cs-default` for method sections, this for theory framing

## Voice in one paragraph

Empirical social science writing is **claim-and-evidence with explicit limitations**. Every quantitative claim is paired with a p-value, effect size, or confidence interval. Every causal claim is hedged carefully (correlation ≠ causation is taken seriously). Theoretical contributions are framed against named scholars (Bourdieu, Putnam, Granovetter, etc.). Methods sections are **reproducibility-grade**: sample, sampling frame, IRB approval, measurement validity all stated. Limitations and alternative explanations are addressed explicitly — not optional. Tone is neutral, third-person, with measured confidence.

## How this differs from chem-eng

| Aspect | `chieh-ting-lin` | `social-science-default` |
|--------|---------------|--------------------------|
| Structure | Results 5-block + mechanism schematic | IMRaD (Intro/Methods/Results/Discussion) |
| Citations | Numerical [21, 22] with narrative gloss | Author-year (Smith, 2020; Jones et al., 2018) |
| Evidence | 3+ characterization techniques cross-confirm | p-values + effect sizes + robustness checks |
| Theory | Goldschmidt / Lewis base / Ostwald | Bourdieu / Putnam / regression-discontinuity |
| Hedge tier | demonstrate / suggest / speculate | demonstrate / suggest / may indicate |
| Limitations section | (not separated) | **Mandatory dedicated section** |

## Files in this profile

```
profiles/social-science-default/
├── profile.md                         ← this file
├── style-guide/
│   ├── voice.md                       ← 9 rules tuned for empirical social science
│   ├── anti-ai.md                     ← AI blacklist (field-tuned)
│   └── transitions.md
├── templates/
│   ├── abstract.md                    ← 250-word structured abstract
│   ├── introduction.md                ← funnel structure
│   ├── methods.md                     ← reproducibility-grade
│   ├── results.md                     ← tables + statistics
│   ├── discussion.md                  ← interpretation + limitations
│   └── conclusion.md
├── term-bank/
│   ├── methodology.md                 ← regression / ANOVA / qualitative coding
│   ├── theory_anchors.md              ← named scholars + concepts
│   └── statistics_conventions.md      ← p-values, effect sizes, CIs
├── scoring/
│   └── rubric.md                      ← 100-point, 6-dimension
└── examples/
    └── synthetic_excerpts.md          ← convention-illustrating excerpts
```
