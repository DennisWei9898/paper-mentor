# Profile: cs-default

## Who this is

A **convention-based** profile for computer science writing — broadly covering ML, systems, software engineering, HCI, security, and theoretical CS (with caveats). Calibrated against published genre conventions in top venues (NeurIPS, ICML, ICLR, SOSP, OSDI, S&P, CHI, POPL, *JACM*, *TOSEM*).

> ⚠️ **Calibration honesty**: Like the other -default profiles, this is anchored to **field conventions**, not specific advisor papers. Useful but less precise. PRs welcome for sub-area specialization (e.g. `cs-systems`, `cs-ml-theory`).

## Field coverage

✅ **Strong fit**:
- Machine learning (empirical / applied)
- Systems (OS, distributed, networking, databases)
- Software engineering (empirical or design)
- HCI (user studies + system design)
- Security
- Computer architecture
- Networking

⚠️ **Workable but adjust**:
- Pure theory (POPL, FOCS) — uses theorem-proof structure not covered here
- Computational science / scientific computing — borrow from `chieh-ting-lin` for materials applications

❌ **Other profile better**:
- Pure math papers (different conventions)
- Highly qualitative HCI / ethnographic computing → `social-science-default` for ethnography portions

## Voice in one paragraph

CS writing is **claim-and-benchmark**. Every quantitative claim is paired with metric values, baselines, and ablation. Reproducibility is taken seriously: code release, dataset specification, hyperparameters, hardware. Math notation is precise — variables defined on first use. Section numbering is explicit (often hierarchical). Tone is neutral, third person, with measured confidence. ML papers especially use "we" liberally even with single authors.

A signature CS move: **the ablation table** showing which components contribute what to performance. Without it, "we propose X" is incomplete.

## How this differs from other profiles

| Aspect | `chieh-ting-lin` | `social-science-default` | `humanities-default` | `cs-default` |
|--------|---------------|--------------------------|---------------------|--------------|
| Structure | Results 5-block | IMRaD | Thesis-driven essay | Intro / Related / Method / Experiments / Discussion |
| Evidence | Cross-characterization | p-values + CI | Close reading | Benchmarks + ablations + baselines |
| Citation | Numerical [21] narrative | (Smith, 2020) | Footnote/in-text + interlocutor | Numerical [21] often without narrative |
| Theory | Goldschmidt / Lewis base | Bourdieu / Putnam | Foucault / Derrida | Big-O / convergence theorems / capacity |
| Hedge tier | demonstrate / suggest / speculate | demonstrate / suggests | argues / proposes | achieves / outperforms / matches |
| Reproducibility section | Methods | Methods + IRB | (none) | Implementation / Setup / Hyperparameters |

## A note on "we" vs "I"

CS heavily uses "we" even for single-author papers. This is convention. Don't switch to "I" mid-paper.

## Files in this profile

```
profiles/cs-default/
├── profile.md
├── style-guide/
│   ├── voice.md                       ← 9 rules for CS writing
│   ├── anti-ai.md                     ← AI blacklist (different — "robust" is legit)
│   └── transitions.md
├── templates/
│   ├── abstract.md                    ← contribution-driven 250-word
│   ├── introduction.md                ← problem / approach / contribution bullets
│   ├── related_work.md                ← grouped by theme, not chronological
│   ├── method.md                      ← formal description
│   ├── experiments.md                 ← benchmarks + ablations
│   └── discussion.md                  ← limitations + threats to validity
├── term-bank/
│   ├── ml_terminology.md              ← capacity, ablation, baseline
│   ├── systems_terminology.md         ← throughput, latency, P99
│   └── theoretical_anchors.md         ← Big-O, NP-hardness, convergence
├── scoring/
│   └── rubric.md                      ← 100-point, 6-dimension
└── examples/
    └── synthetic_excerpts.md          ← convention-illustrating examples
```
