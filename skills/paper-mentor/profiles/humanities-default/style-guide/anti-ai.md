# Anti-AI Blacklist (humanities-default)

Field-tuned. Some AI signals overlap with chem-eng and social science, but humanities has unique tells — particularly abstract nominalizations and "exploration" language.

## Tier 1 — Always flag (instant ❌)

| Word/phrase | Why bad in humanities | Replacement |
|------------|----------------------|-------------|
| delve / delves into | empty exploration verb | engage / examine / interpret |
| explore (as primary verb) | weak "I will look at" | argue / interpret / read |
| navigate | non-physical metaphor | engage / address / handle |
| multifaceted | no information | specify which facets |
| nuanced (without specifying) | empty hedge | be specific about the nuance |
| meticulous | flattery | careful (rare) |
| intricate | ornament | complex / detailed |
| tapestry | empty metaphor | (delete) |
| showcase | inappropriate register | demonstrate / present |
| underscore | over-used | emphasize / show |
| dive into | informal | examine / engage |
| journey (metaphorical) | cliché | trajectory / development |

## Tier 2 — Density warning

| Word | Acceptable | Flag if over |
|------|-----------|--------------|
| reveal / reveals | ≤1 per page | "shows" / specify what is revealed |
| comprehensive | 0 | (always vague in humanities) |
| profound | ≤1 per paper | specify the depth |
| significant (interpretive) | only when paired with reasoning | be specific |
| demonstrate (over-claim) | only with strong textual evidence | "argue" / "suggest" |
| problematize | ≤1 per paper (over-used in critical theory) | "challenge" / "complicate" |
| interrogate (metaphorical) | ≤1 per paper | examine / question |

## Tier 3 — Template phrases (always flag)

| Template | Why bad |
|----------|---------|
| "In this paper, I will explore..." | weak thesis (use "argue", "show", "contend") |
| "This essay aims to..." | replace with the actual claim |
| "Throughout history,..." | vague temporality |
| "Since time immemorial..." | (no) |
| "It is important to note that..." | just say it |
| "It is undeniable that..." | unsupported |
| "The complexity of..." | always a lazy opener |
| "In recent years..." | use specific dates |
| "Many scholars have argued..." | who? cite specifically |

## Tier 4 — Abstract nominalization (humanities-specific AI tell)

AI text in humanities often inflates with abstract nouns. Example:

❌ AI: "The deconstruction of binaries through the destabilization of subjectivity reveals the constructedness of identity."

✅ Rewrite: "Deconstructing binaries — particularly the subject/object split — shows that identity is socially constructed."

Watch for stacked abstract nouns: `the X of Y through the Z of W reveals the Q of R`.

Density check: if a paragraph has >5 abstract nouns ending in -tion, -ity, -ness, -ism, consider rewriting with concrete subjects and active verbs.

## Tier 5 — Citation-as-decoration (humanities-specific)

In humanities, every citation should advance the argument. Flag:

- Citing 5+ scholars in one parenthetical without engaging any
- Citing famous scholars (Foucault, Derrida) without using their concepts
- "As X has argued..." followed by no actual argument
- Footnotes that contain only references with no commentary

## Active vs passive

Humanities is more active-voice than social science:
- "I argue that..." ✅
- "Woolf's narrative challenges..." ✅
- "It is argued that..." ❌ (passive evasion)
- "This passage reveals..." ✅

## Density check (per paper)

- Tier 1 hits: **0**
- Tier 2 hits: **≤2 per major section**
- Tier 3 templates: **0**
- Tier 4 nominalization stacks: **0** (any flagged paragraph needs rewrite)
- Tier 5 decorative citations: **0**

## Sentence variability

Humanities embraces variability — CV should be 0.30-0.50. AI text < 0.20.

If your paragraph has 5 consecutive medium-length sentences (15-25 words), break the rhythm with a short emphatic sentence. This is an explicit craft technique.
