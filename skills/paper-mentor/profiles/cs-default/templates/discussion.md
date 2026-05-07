# Discussion / Limitations Template — Computer Science

Mandatory for top-tier ML and HCI venues. Often appears as "Discussion" or "Limitations" or "Threats to Validity" (SE).

## Structure (3-5 paragraphs)

### Paragraph 1: When the method works (qualitative)
- What patterns or settings benefit most
- Specific examples or case studies
- Observed strengths

### Paragraph 2: When it doesn't (failure modes)
- Where the method fails
- Sensitivity to assumptions
- Pathological cases

### Paragraph 3: Limitations
Three categories minimum:
1. **Computational** — FLOPs, GPU-hours, scaling
2. **Generalization** — beyond evaluation domain
3. **Methodological** — assumptions, simplifications, threats to validity

### Paragraph 4 (ML-specific): Ethical / societal considerations
For ML systems:
- Bias / fairness considerations
- Privacy implications
- Misuse potential
- Energy / environmental cost

### Paragraph 5 (optional): Future directions
Specific, not vague. NOT "future research could extend this."

## Example paragraph (synthetic, ML)

> **Limitations.** Three limitations should be noted. First, our utility 
> model is trained on a fixed pool of instruction data; performance may 
> degrade if the data distribution shifts substantially during deployment 
> (e.g., new instruction formats). Second, our evaluation is limited to 
> English-language instruction data and 7B-parameter models; whether the 
> 18× compute reduction transfers to multilingual or much larger models 
> (>70B) is an open question. Third, the utility model itself adds ~5% 
> overhead to selection time, which is amortized only if the selected 
> subset is reused across multiple training runs — for one-off use, the 
> overhead may exceed the savings. We release a single-run optimized 
> variant in the codebase to address this case.

## Threats to validity (SE-specific)

For empirical software engineering:
- **Internal validity**: confounding variables, measurement bias
- **External validity**: generalization beyond studied projects
- **Construct validity**: do measures capture intended concepts
- **Conclusion validity**: statistical reliability

## Hard rules

1. **Limitations section mandatory** — missing → -3 (Dim 4) and credibility hit
2. **3+ specific limitations** — vague "future work could extend" insufficient
3. **Specific future work** — name the question, not "more research"
4. **Address known weaknesses** — reviewers will catch unaddressed obvious gaps
5. **Honest about computational cost** — don't hide GPU-hour figures
