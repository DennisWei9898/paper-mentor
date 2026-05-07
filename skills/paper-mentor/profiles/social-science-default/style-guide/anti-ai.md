# Anti-AI Blacklist (social-science-default)

Field-tuned. Some words that are AI signals in chem-eng are **legitimate technical terms** in social science (e.g. "robust" = robust standard errors).

## Tier 1 — Always flag (instant ❌)

| Word | Replacement |
|------|-------------|
| delve / delving into | examine / analyze / investigate |
| underscore / underscores | emphasize / show |
| intricate | complex / specific |
| tapestry | (delete; empty metaphor) |
| nuances (without specifying which) | be specific |
| meticulous | careful / systematic |
| meaningful (about findings) | "statistically significant" / specify the meaning |
| navigate (non-physical) | address / handle |

## Tier 2 — Density warning

| Word | Acceptable | Flag if over |
|------|-----------|--------------|
| comprehensive | ≤1 per section | replace with "extensive" or specify what |
| significant | ONLY paired with p-value or qualifier ("substantively significant") | `p < ...` always |
| robust | ✅ legit if: "robust SE", "robust to specification" | flag if: "robust evidence", "robust finding" (vague) |
| substantial | ≤1 per paper | quantify with effect size |
| considerable | 0 (vague) | quantify |
| growing body of literature | 0 | cite specific studies |
| sheds light on | 0 | "demonstrates" / "shows" |

## Tier 3 — Template phrases (always flag)

| Template | Why bad | Replacement |
|----------|---------|-------------|
| "In recent years..." | vague, no temporal anchor | "Since [Year], ..." with specific anchor |
| "It is well-known that..." | unsupported assertion | cite specific source |
| "It has been argued that..." | who argued? | `[Author] (Year) argued that...` |
| "Numerous studies have shown..." | how many? which? | cite ≥3 specific studies |
| "There is a need for..." | who needs it, why | specify gap with evidence |
| "This study sheds light on..." | weak metaphor | "examines" / "tests" |
| "More research is needed" (as conclusion) | empty filler | specify what research |

## Tier 4 — Quantitative reporting violations

These mark either AI generation OR sloppy human writing — both flag:

- "**significantly higher/lower**" without p-value → ❌
- "**substantial increase**" without effect size → ❌
- "Most participants..." without N or % → ❌
- "The majority..." without exact figure → ❌
- "A small number..." without N → ❌
- Effect size word ("strong", "weak") without value → ⚠️

## Tier 5 — Causal overreach (field-specific)

In observational social science, certain verbs are misuse:

| In observational study | Forbidden | Acceptable |
|------------------------|-----------|------------|
| Cross-sectional correlation | causes, drives, leads to | is associated with, correlates with |
| Pre-post without control | causes | is associated with change in |
| Natural experiment / IV | (causes only with strong design) | suggests causal effect of |
| RCT | (full causal language OK) | causes, demonstrates effect of |

## Density check (per paper)

Clean empirical social science paper should have:
- Tier 1 hits: **0**
- Tier 2 vague-usage hits: **≤1 per section** (exclude legit "robust SE")
- Tier 3 template hits: **0**
- Tier 4 quantitative violations: **0**
- Tier 5 causal overreach: **0** (this is academic credibility, not just style)

## Sentence variability

Empirical writing has more uniform sentence length than humanities, but still should have CV > 0.20. AI text typically has CV < 0.15.

## Active vs passive voice

- Methods: passive is convention ("Participants were recruited...", "Data were collected...")
- Results: active OK ("We found that...", "The model yielded...")
- Discussion: active preferred ("These results suggest...")
- Don't be 100% passive throughout — that's an AI signature.
