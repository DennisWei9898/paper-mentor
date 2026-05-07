# Methods Template — Empirical Social Science

Reproducibility-grade. A reader should be able to replicate the study.

## Required sub-sections

### 1. Data and sample
- Source (survey name, archival source, fieldwork details)
- Sampling frame and procedure
- Dates collected
- Sample size (N) and any exclusions ("We excluded N = 234 cases due to...")
- IRB / ethics approval statement

### 2. Measures (variables)
- Each variable: operational definition + how measured + reliability/validity
- For scales: Cronbach's α
- For survey items: exact question wording (or in appendix)

### 3. Analytical strategy
- What statistical model
- Identification strategy (if causal): DID, IV, RD, fixed effects, etc.
- Specify before showing results: "We estimate..."

### 4. Robustness checks (planned)
- Alternative specifications
- Different samples / sub-groups
- Sensitivity analyses

## Format conventions

- **Past tense** for actions taken ("We surveyed...", "Data were collected...")
- **Present tense** for data properties ("The sample consists of...")
- **Passive acceptable** ("Participants were recruited...")
- **All N reported as raw numbers**, not just %

## Common deductions in audit

| Issue | Deduction (Dim 2) |
|-------|------|
| IRB not stated | -3 |
| No measurement validity (Cronbach's α etc.) | -2 |
| Sample selection unclear | -3 |
| No identification strategy for causal claim | -5 |
| No robustness checks planned | -3 |

## Hard rules

1. **Reproducibility test**: a competent grad student should be able to redo your analysis from this section alone
2. **No causal verbs in Methods** — those go in Results / Discussion after evidence
3. **State hypotheses BEFORE describing analysis** to avoid HARKing signals
