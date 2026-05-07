# Anti-AI Blacklist (chieh-ting-lin tuned)

Words / patterns calibrated against actual frequency in Lin's 4 representative papers. Tiers reflect both AI-correlation strength AND Lin's own usage. **Calibrated 2026-05** by grep against source PDFs — do not edit the count column without re-grep.

---

## Tier 1 — Strongest signal (instant flag, count = 0 in Lin corpus)

These appear in zero of Lin's 4 papers AND are universal AI markers. Always flag.

| Word / phrase | Count in Lin papers | Replacement |
|---------------|---------------------|-------------|
| delve / delves / delving into | 0 | investigate / examine / analyze |
| intricate / intricacies | 0 | complex / detailed / specific aspects |
| showcase / showcasing | 0 | show / demonstrate / present |
| realm | 0 | field / area / domain |
| tapestry | 0 | (delete; usually empty metaphor) |
| nuances | 0 | (be specific about which nuance) |
| meticulous | 0 | careful / detailed |
| encapsulates | 0 | summarizes / contains / represents |
| navigate (non-physical) | 0 | address / handle / work through |

---

## Tier 1.5 — Use sparingly (Lin uses, but at low density)

These appear in Lin's papers but at density that suggests deliberate, scarce use. Flag if **>2 per paper** in student draft.

| Word | Count in Lin corpus (4 papers) | Acceptable density | If over |
|------|-------------------------------|---------------------|---------|
| underscore / underscoring / underscored | 3 | ≤1 per paper | replace with emphasize / show |
| pivotal | 3 | ≤1 per paper | replace with key / central |
| notably / Notably | 9 | ≤2 per paper | (delete; let data speak) |

## Tier 2 — Density warning (flag if over per-paragraph density)

These can appear legitimately but become AI signal at high density.

| Word / phrase | Per-paper acceptable density | Replace if over |
|---------------|------------------------------|-----------------|
| comprehensive | ≤1 per section | detailed / systematic / specify what |
| innovative | 0 (Lin: 0 hits) | novel / new |
| robust (non-technical) | 0 (use only for "robust statistical test") | stable / reliable / consistent |
| leverage (non-technical) | 0 | utilise / employ / use |
| state-of-the-art | only when citing others | best-performing / current |
| crucial | ≤1 per paper (Lin: 4) | key / important + specific reason |
| critical | ≤2 per paper | key + specific reason |
| essential | ≤2 per paper (Lin: 7) | needed for / required for + specific |
| significantly | only when paired with quantified delta | quantify the difference |

## Tier 3 — Template phrases (flag — most always, some at density)

Sentence-level templates that mark AI-generated openers.

| Template | Lin count | Action |
|----------|-----------|--------|
| "In recent years, ..." | 1 | ⚠️ flag if >1 per paper; prefer specific year |
| "It is important to note that ..." | 0 | ❌ always flag |
| "It is worth mentioning that ..." | 0 | ❌ always flag |
| "In this paper, we present ..." | 0 | ❌ always flag (use "Here, we report") |
| "This paper aims to ..." | 0 | ❌ always flag (use "We report on") |
| "This study sheds light on ..." | 0 | ❌ always flag (weak metaphor) |
| "X has garnered significant attention" | 0 | ❌ always flag |
| "There is a growing need for ..." | 0 | ❌ always flag |

## Tier 4 — Closing patterns (flag if used)

| Banned closer | Replace with |
|---------------|--------------|
| "In conclusion, this paper ..." | "In summary," / "In short," |
| "Further research is needed" | (specify what research, why) |
| "This is an interesting finding" | (delete; let result speak) |
| "These results are very promising" | Specify what "promising" means quantitatively |

---

## Density check

A clean Lin-style paragraph (200-400 words) should have:
- Tier 1 hits: **0**
- Tier 1.5 hits: **0** in any single paragraph (use sparingly across the paper)
- Tier 2 hits: **≤1**
- Tier 3 always-flag (❌) hits: **0**
- Tier 3 conditional (⚠️) hits: **0** preferred, ≤1 acceptable
- Tier 4 hits: **0**

If any Tier 1, 3-always-flag, or Tier 4 hit → automatic ❌ in Phase 4 audit.
Tier 1.5 / Tier 3-conditional → ⚠️ warning, deduct in Dimension 6 scoring.

---

## Sentence-length variability check

Real human writing has variable sentence lengths. AI output often has uniformly medium-length sentences.

**Lin paper sample** (from JACS 2025): sentence lengths in one paragraph were [12, 28, 8, 35, 19, 22, 15] — coefficient of variation ≈ 0.42.

**AI sample** typically: [22, 24, 21, 25, 23, 22, 24] — coefficient of variation ≈ 0.06.

If audited paragraph has CV < 0.20 across sentence lengths → flag for "AI rhythm."

---

## Active vs passive voice

- **Own work**: active voice ("We report", "We find", "We examined")
- **Established facts**: passive ("has been shown", "was reported by")

If student's own results are written passively ("It was found that..."), flag.

---

## How Phase 4 uses this file

For each paragraph in student draft:
1. Search for any Tier 1 word → ❌ critical
2. Count Tier 2 words → ⚠️ if >density limit
3. Search for any Tier 3 / 4 phrase → ❌ critical
4. Compute sentence length CV → ⚠️ if <0.20
5. Check active/passive distribution

Output as part of the validation report (see `workflow/04_validation.md`).
