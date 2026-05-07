# Transition Word Density (chieh-ting-lin tuned)

Lin's papers use transitions sparingly. Over-transitioning is a strong AI signal.

## Density target

- **Per 200-word paragraph**: 1-2 transition words maximum
- **Per Results section** (~1500 words): 6-8 transitions total
- AI-generated text typically has 4-6 per paragraph → flag as too dense

## Allowed transitions (high-frequency in Lin's papers)

### Causal / consequence
- Accordingly,
- As such,
- Therefore,
- Thus,

### Contrast
- However,
- In contrast,
- In strong contrast,
- Whilst (British, preferred over "while" for contrast)
- Nevertheless,
- Although [clause]

### Sequence / addition
- We then...
- We further...
- Subsequently,
- In addition,

### Synthesis
- Taken together,
- Combined,
- Together,
- Overall,

## Discouraged transitions (over-used in AI text)

| AI-favorite | Why avoided | Replacement |
|-------------|-------------|-------------|
| Furthermore | Over-used | "We further" or simply omit |
| Moreover | Over-used | "In addition" or omit |
| Additionally | Over-used | omit; let next sentence stand |
| Consequently | Stiff | "As such," / "Accordingly," |
| In light of this | Verbose | "Given this," / omit |

## When NOT to use a transition

- Between two sentences in the same logical thread (just continue)
- At the start of a paragraph (the topic sentence carries the transition)
- After every comma or period (over-signposting)

## Audit rule

In Phase 4 audit, count transition words per paragraph:
- 0-2: ✅
- 3: ⚠️ borderline, suggest tightening
- 4+: ❌ flag as AI-pattern, recommend rewrite
