# Introduction Template — Computer Science

Structure: problem → existing approaches → limitations → our approach → contribution list.

## 5-paragraph formula

### Paragraph 1: Problem context
- What task / system / phenomenon
- Why does it matter (with quantification: market size, user impact, performance gap)
- Hook: a recent achievement, a specific failure mode, or surprising finding

### Paragraph 2: Existing approaches
- Group prior work into 2-3 threads
- Cite representative papers per thread
- Pattern: "Prior work falls into two categories. The first... [1, 2, 3]. The second... [4, 5, 6]."

### Paragraph 3: Limitations / gap
- What both threads fail to address
- Specifically what gap remains
- Why this matters

### Paragraph 4: Our approach
- "We propose [Method X] that..." — high-level idea
- Key insight or trick (1-2 sentences)
- Brief result preview (1 sentence)

### Paragraph 5: Contribution list (BULLETED — mandatory)

```markdown
The contributions of this paper are:

- We propose [Method X], a [type] that [does Y] (Section 3).
- We prove [property] under [assumptions] (Theorem 1).
- We empirically show that X outperforms [baselines] by [N%] on [benchmarks A, B, C] (Section 5).
- We release code, data, and models at [URL].
```

This is the only place in CS papers where bullets are encouraged. They are expected.

## Hard rules

1. **Contribution list mandatory** — most ML reviewers look for it specifically
2. **No "this paper aims to"** — use "We propose"
3. **Cite specific papers** in Para 2, not "various studies"
4. **Section references** (Section 3, Section 5) help reviewer navigate
5. **One sentence per contribution** in the list — no rambling

## Common deductions

| Issue | Deduction |
|-------|-----------|
| No contribution list | -3 (Dim 4) |
| Vague contributions ("we improve X") | -2 each |
| Hype words in intro | -3 each |
| No mention of baselines / comparison setup | -2 (sets up Dim 1 problem) |
