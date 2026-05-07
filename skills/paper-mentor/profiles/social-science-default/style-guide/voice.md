# Voice — Empirical Social Science (9 rules)

## Rule 1: IMRaD paragraph rhythm

Each section has its own paragraph rhythm — they are NOT all 4-step diamond like chem-eng.

**Introduction**: funnel structure
- ¶1: broad social problem / phenomenon
- ¶2: prior literature, what we know
- ¶3: gap, what we don't know
- ¶4: this study's contribution + hypotheses (numbered: H1, H2)

**Methods**: reproducibility paragraph
- Sample + sampling frame
- Variables (operational definitions)
- Analytical strategy
- Robustness checks planned

**Results**: claim-evidence-stats
- Topic sentence states the finding
- Numbers immediately follow (β = .34, p < .01, 95% CI [.18, .50])
- Brief interpretive sentence
- Connection to hypothesis (supports H1 / fails to support H2)

**Discussion**: interpretation paragraph
- Restate finding in plain language
- Theoretical implication
- Alternative explanations addressed
- Limitations acknowledged

## Rule 2: Numbered hypotheses

Stated explicitly in Introduction:

> H1: Higher levels of social capital are associated with greater civic engagement, controlling for income and education.
> H2: This relationship is stronger in communities with weak formal institutions.

Cited back in Results: "Consistent with H1, the regression yielded β = .34..."

## Rule 3: Statistical reporting (mandatory format)

| Statistic | Format | Example |
|-----------|--------|---------|
| Coefficient | β = X.XX | β = .34 |
| p-value | p < .X or p = .XX | p < .01 |
| Confidence interval | 95% CI [X.XX, X.XX] | 95% CI [.18, .50] |
| Effect size | Cohen's d / R² / odds ratio | d = .50 |
| Sample size | (N = XXX) | (N = 1,247) |
| Subgroup | (n = XX) lowercase | (n = 412) |

**Always pair**: every reported coefficient must have its CI or p-value.

❌ Bad: "Income predicted voting (significant)."  
✅ Good: "Income positively predicted voting, β = .27, p < .001, 95% CI [.19, .35]."

## Rule 4: Hedging (causality discipline)

| Evidence type | Verbs allowed |
|---------------|--------------|
| Experimental / RCT | causes, demonstrates, leads to |
| Strong observational + IV / RD / DID | suggests, is consistent with, indicates |
| Cross-sectional correlation | is associated with, correlates with |
| Qualitative inference | appears to, may indicate |

❌ Forbidden in observational studies: "causes", "drives", "leads to" (without quasi-experimental design)

## Rule 5: APA citation as integrated narrative

Format: `Author (Year)` for in-text or `(Author, Year)` for parenthetical.

Multiple authors: `Smith and Jones (2020)` for in-text, up to 2; `Smith et al. (2020)` for 3+.

✅ Good: "Putnam (2000) argued that civic engagement declined post-1970 as social capital eroded."

❌ Bad: "Previous research has shown that civic engagement declined (Putnam, 2000; Smith, 2010; Jones, 2015)." — citation dump without specific finding.

## Rule 6: Theoretical anchoring (named-scholar pattern)

Discussion paragraphs anchor to named theorists and their concepts. See `term-bank/theory_anchors.md`.

Pattern:
> "These findings are consistent with [Theorist]'s (Year) argument that [concept], extending it to [new context]."

Example:
> "These findings are consistent with Bourdieu's (1986) argument that cultural capital is heritable across generations, extending it to digital cultural capital in the era of social media."

## Rule 7: Limitations are mandatory

Every empirical paper MUST have a limitations section or paragraph in Discussion. Three categories minimum:
1. **Sampling / generalizability**: who is in the sample, who is not
2. **Measurement**: known validity / reliability gaps
3. **Causal inference**: what alternative explanations remain

Empty limitations ("future research could extend this to other settings") = ❌ flag.

## Rule 8: Anti-AI blacklist

See `anti-ai.md`. Distinct from chem-eng list — some words ("robust") are legitimate stats terms in social science.

## Rule 9: Consistency with declared methodology

If you said "qualitative coding" in Methods, Results must report codes / themes (not just regression).
If you said "RCT", Discussion cannot retreat to "association."
This consistency is checked in Phase 4 audit.

---

## 5-Layer style decomposition

### Layer 1 — IMRaD section skeleton
Full IMRaD structure required for empirical papers. Absent IMRaD → flag (use `humanities-default` instead?).

### Layer 2 — Argument flow
Hypothesis → operationalization → analysis → result → interpretation → limitation. Out-of-order argument → flag.

### Layer 3 — Syntax preferences
- "These results suggest that..." (Results→Discussion bridge)
- "Controlling for X, ..." (regression talk)
- "Among [subgroup], ..." (subgroup analysis)
- "The interaction between X and Y..." (interaction effects)

### Layer 4 — Theory anchors
Named theorists in Discussion (1-2 minimum). See `term-bank/theory_anchors.md`.

### Layer 5 — Anti-pattern
- ❌ Causal language without causal identification
- ❌ "Significant" without p-value or context
- ❌ Vague effect sizes ("substantial", "considerable")
- ❌ AI signatures (see anti-ai.md)
- ❌ Missing limitations section
- ❌ p-hacking signals (e.g. only reporting significant subgroups)
