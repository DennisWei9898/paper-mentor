# Anti-AI Blacklist (cs-default)

CS-tuned. Some words flagged in social science / humanities are legitimate technical terms in CS — context matters.

## Tier 1 — Always flag (instant ❌)

| Word/phrase | Why bad | Replacement |
|------------|---------|-------------|
| delve / delving into | empty | examine / analyze / investigate |
| underscore / underscores | over-used | emphasize / highlight |
| multifaceted | meaningless | specify which aspects |
| intricate | ornament | complex / detailed |
| tapestry | empty metaphor | (delete) |
| meticulous | flattery | careful / systematic |
| navigate (non-physical) | metaphor abuse | handle / address |
| tackle (in formal writing) | informal | address |
| dive into | informal | examine / analyze |
| showcase | inappropriate register | demonstrate / present |

## Tier 2 — Density warning OR context-dependent

These are **legitimate CS terms** in some uses but AI signals in others:

| Word | ✅ Legit usage | ❌ AI signal usage |
|------|---------------|-------------------|
| robust | "robust to adversarial input", "robust SE", "robust optimization" | "robust evaluation", "robust analysis", "robust framework" |
| leverage | "leverage parallelism", "leverage GPU caching" | "leverage prior research", "leverage existing methods" (vague) |
| comprehensive | (rare in CS) | always vague — replace |
| novel | "novel algorithm" with specific name | "novel approach" without specifics |
| state-of-the-art | when citing benchmarks (SoTA on X = Y%) | "state-of-the-art techniques" without naming |
| significant | only with statistical test or magnitude | as filler ("significant improvement") |
| substantial | only with quantification | as vague intensifier |
| pivotal | rarely needed | usually replaceable with "key" |

## Tier 3 — Template phrases (always flag)

| Template | Why bad |
|----------|---------|
| "In recent years, [field] has..." | use specific years and citations |
| "It is well-known that..." | unsupported assertion |
| "Recently, [topic] has gained significant attention" | use "Since [year]..." |
| "There is a growing interest in..." | who? cite specifically |
| "It is widely accepted that..." | provide citation |
| "Many existing methods..." | be specific about which |
| "Various approaches have been proposed..." | cite specific approaches |
| "It is worth noting that..." | (delete; just say it) |

## Tier 4 — ML-specific AI tells

These appear especially in ML papers and almost always indicate AI generation:

| Phrase | Why bad |
|--------|---------|
| "groundbreaking" | overclaim |
| "revolutionary" | overclaim |
| "paradigm shift" | overclaim |
| "cutting-edge" | use specific year / SoTA |
| "transformative" | overclaim |
| "unparalleled" | overclaim |
| "the next frontier" | empty hype |
| "unleashing the potential" | empty |
| "harnessing the power" | empty |
| "in the realm of [field]" | "in [field]" |

## Tier 5 — Quantitative reporting violations

CS-specific:
- Empirical claim without baseline → ❌
- Result without std dev / confidence interval → ⚠️ (depending on venue)
- "Outperforms" without statistical comparison → ❌
- Ablation missing for compound method → ❌
- "Significantly faster" without speedup factor → ❌
- "Better generalization" without OOD test → ⚠️

## Density check (per paper)

- Tier 1 hits: **0**
- Tier 2 vague-usage hits: **0** (technical-usage hits are fine)
- Tier 3 templates: **0**
- Tier 4 ML hype words: **0** (instant credibility kill)
- Tier 5 quantitative violations: **0** for empirical CS

## Active vs passive in CS

- Methods / Setup: passive convention is OK ("Models were trained on...")
- Results: active preferred ("Our method achieves...", "We observe that...")
- Theorems: stated impersonally ("Theorem 1. For all $\theta \in \Theta$, ...")
- Discussion: active ("We argue that...")

CS uses "we" heavily even single-author. Don't switch to "I."

## Sentence length

CS prose should be efficient. Sentence length CV should be 0.20-0.40 — variable but tighter than humanities. AI text has CV < 0.15.
