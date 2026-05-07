# Profile: humanities-default

## Who this is

A **convention-based** profile for argumentative humanities scholarship — literature, history, philosophy, intellectual history, cultural studies. Calibrated against published genre conventions in top journals (e.g. *PMLA*, *American Historical Review*, *Critical Inquiry*, *Mind*, *Journal of the History of Ideas*).

> ⚠️ **Calibration honesty**: Like `social-science-default`, this profile is anchored to **field conventions**, not to a specific advisor's papers. Useful but less precise. Field-specific source-paper-anchored profiles welcome via PR.

## Field coverage

✅ **Strong fit**:
- Literary studies (English, comparative literature)
- History (cultural, intellectual, social, but NOT quantitative)
- Philosophy (analytic and continental)
- Intellectual history
- Cultural studies / critical theory
- Religious studies
- Art history (textual portions)

⚠️ **Workable but adjust**:
- Quantitative history / digital humanities → use `social-science-default` for empirical sections
- Linguistics (formal) → some IMRaD adoption; mix profiles

❌ **Use a different profile**:
- Psycholinguistics / experimental → `social-science-default`
- Computational text analysis → `cs-default` for method, this for argument

## Voice in one paragraph

Humanities writing is **argument by interpretation**. The author advances a thesis, develops it through close engagement with primary sources (texts, archives, artifacts), and addresses counter-arguments. Evidence is qualitative and inseparable from its analysis. Language is more discursive than empirical writing — sentences are longer, theoretical concepts are introduced and defined, register is more formal. Citations engage in conversation with prior scholars (not just credit). The "so what" is interpretive significance, not statistical magnitude.

## How this differs from chem-eng AND social science

| Aspect | `chieh-ting-lin` | `social-science-default` | `humanities-default` |
|--------|---------------|--------------------------|--------------------|
| Structure | Results 5-block | IMRaD | Thesis-driven essay |
| Evidence | Cross-characterization | Statistics + ID strategy | Close reading of primary sources |
| Citation | Numerical [21] + narrative | (Author, Year) | Author year footnote (Chicago) or in-text (MLA) |
| Theory placement | Anchor in mechanism | Frame in Discussion | **Often integrated throughout** |
| Hedging | demonstrate / suggest / speculate | demonstrate / suggests / may indicate | argues / contends / proposes |
| Limitations | (in Discussion) | **Mandatory section** | Often in conclusion as caveats |
| Voice | Third person, neutral | Third person, neutral | Third person; "I" sometimes accepted (philosophy) |

## A note on "I" vs "we"

| Field | Convention |
|-------|-----------|
| Most empirical social science | "we" (even single author historically) — though this is shifting |
| Philosophy (analytic) | "I" is standard |
| Literary studies | varies by journal; "I" for thesis-statement, "we" for interpretation |
| History | Third person dominant; "I" for archival positioning |

## Files in this profile

```
profiles/humanities-default/
├── profile.md
├── style-guide/
│   ├── voice.md                       ← 9 rules for argumentative humanities
│   ├── anti-ai.md                     ← AI blacklist (different from social science)
│   └── transitions.md
├── templates/
│   ├── abstract.md                    ← argument-driven, longer than social science
│   ├── introduction.md                ← thesis + roadmap
│   ├── body_argument.md               ← close reading + citation conversation
│   ├── counter_argument.md            ← addressing opposing views
│   └── conclusion.md
├── term-bank/
│   ├── theoretical_frameworks.md      ← Foucault, Derrida, Said, etc.
│   ├── analytical_terms.md            ← close reading, hermeneutics, discourse
│   └── citation_styles.md             ← Chicago / MLA conventions
├── scoring/
│   └── rubric.md                      ← 100-point, 6-dimension (different weights)
└── examples/
    └── synthetic_excerpts.md          ← convention-illustrating examples
```
