# Phase 4 — Writing Validation

## Goal
Audit a draft against the profile's writing rules. Output: marked draft + fix priorities.

## What rules apply

The validation rules come from the **loaded profile**. For `chieh-ting-lin`:

- 9 writing DNA rules (in `profiles/chieh-ting-lin/style-guide/voice.md`)
- 5-layer style decomposition (in `profiles/chieh-ting-lin/style-guide/voice.md`)
- Anti-AI blacklist (in `profiles/chieh-ting-lin/style-guide/anti-ai.md`)
- Transition density rules (in `profiles/chieh-ting-lin/style-guide/transitions.md`)

For other profiles, use whatever is in their `style-guide/` folder. If no profile is loaded (generic mode), use `shared/generic-rules.md`.

## Audit procedure

For each paragraph, check in order:

### Step 1: Structural audit (Layer 1 — section skeleton)

Does the paragraph follow the profile's section formula?
- For `chieh-ting-lin` Results paragraphs: 4-step diamond (problem → data → mechanism → significance)
- For Introduction: known vs unknown gap → "Here, we report" → method summary

Mark with: `[Layer 1: ✅ / ⚠️ structure incomplete / ❌ wrong formula]`

### Step 2: Logical flow audit (Layer 2 — argument logic)

Does the argument flow match the profile's pattern?
- For `chieh-ting-lin`: experimental evidence → finer evidence → DFT confirms (not motivates)

Mark with: `[Layer 2: ✅ / ⚠️ flow off / ❌ logic broken]`

### Step 3: Sentence-level audit (Layer 3 — syntax preferences)

Does it use the profile's high-frequency phrases naturally?
- For `chieh-ting-lin`: "We attribute X to Y" / "from A to B" / "in qualified agreement with"

Note any sentences that **should** use these patterns but do not.

### Step 4: Theory-anchor audit (Layer 4)

Does the paragraph cite the field's standard theoretical anchors when discussing mechanism?
- For `chieh-ting-lin` mechanism schematics: must reference Goldschmidt / Lewis base / Ostwald / La Mer / Williamson-Hall etc.

Flag missing anchors.

### Step 5: Anti-pattern audit (Layer 5)

Search for blacklisted patterns:
- Bullets in body text
- Template openers ("In recent years", "It is important to note")
- Empty hedges ("may potentially")
- AI signature words (delve, underscore, intricate, showcase, etc.)
- Empty modifiers ("significantly higher" without numbers)

Mark each instance with line number.

### Step 6: 9 DNA rules audit (chieh-ting-lin specific)

Run through each of the 9 rules in `voice.md`:
1. ✅ / ⚠️ Diamond paragraph (problem/data/mechanism/significance)
2. ✅ / ⚠️ Intro opens with known-vs-unknown gap
3. ✅ / ⚠️ Number precision matches scale (PCE 2dp, Voc 2-3dp)
4. ✅ / ⚠️ Hedge language tier matches evidence strength
5. ✅ / ⚠️ Citations narrative-integrated (year + author + finding)
6. ✅ / ⚠️ A vs B comparison uses standard templates
7. ✅ / ⚠️ British English consistent
8. ✅ / ⚠️ Anti-AI blacklist clean
9. ✅ / ⚠️ Closing sentence matches one of 3 patterns

## Output format

```markdown
# Validation Report — [section / paragraph being audited]

## Per-paragraph markings

### Paragraph 1
> [original text]

- Layer 1 (structure): ⚠️ Missing significance sentence at end
- Layer 2 (logic): ✅
- Layer 5 (anti-pattern): ❌ "delve into" at line 3
- DNA rule 8: ❌ "leverage" at line 5

**Suggested fix** (do not paste in full, just describe):
- Add a closing sentence in pattern "These results highlight the critical role of..."
- Replace "delve into" with "examine" or "investigate"
- Replace "leverage" with "utilise" or "employ"

### Paragraph 2
[...]

## Top 3 fix priorities

Sorted by (impact × ease) — fix these first:

1. **[High impact, easy]**: [specific issue]
2. **[High impact, harder]**: [specific issue]
3. **[Medium, easy]**: [specific issue]

## Recommended next step

→ Fix Top 3, re-audit
→ If all paragraphs are ✅ across Layers 1-5 + DNA, proceed to Phase 5 scoring
```

## Hard rules

1. **Quote line numbers / actual sentences** when flagging issues — vague "structure is weak" is useless.
2. **Distinguish ⚠️ (improve) from ❌ (must fix)** — not every issue is critical.
3. **Never silently fix things** — show the issue, suggest the fix, let the student do it.
4. **Always show the marked draft + Top 3 priorities** — the student needs both granular and big-picture view.
