# Annotated Excerpts from Prof. Lin's Papers

Real text from the 4 representative papers, annotated to show how the 9 DNA rules and 5 layers manifest in practice. Use these as the "ground truth" reference when auditing student drafts.

> **Fair use notice**: All excerpts quoted under fair use for educational purposes. DOIs cited at each excerpt. Original works © respective publishers (ACS / Wiley / RSC).

---

## Excerpt 1: Diamond paragraph in action

**Source**: Dong et al., *J. Am. Chem. Soc.* 2025, 147, 31578–31590 (DOI: 10.1021/jacs.5c05772). Section: Results, paragraph after Figure 2.

```
The X-ray diffraction (XRD) patterns in Figures 2g and S6 show all the films
to match the expected cubic structure of Cs₀.₀₂₅FA₀.₄₇₅MA₀.₅Sn₀.₅Pb₀.₅I₂.₉₂₅Br₀.₀₇₅
perovskite; however, weak additional peaks matching to PbI₂ (at 12.7°) and In₂O₃
(at 30.6° and 35.4°) of the ITO substrate are also visible. The peak for PbI₂
reduced in intensity with increasing guanidinium cation incorporation, suggesting
the use of the additive suppresses secondary phase formation as also observed by
other reports. High intensities for the peaks centered at 14.1° and 28.4°
indicated a strong preference for the (002) and (004) planes of the perovskite.
```

**DNA Rule 1 — Diamond**:
- ① Question (implicit): does the additive change crystal structure?
- ② Data: weak PbI₂ peak at 12.7°, intense (002) at 14.1°, (004) at 28.4°
- ③ Mechanism: "the use of the additive suppresses secondary phase formation"
- ④ Significance: implied — clean phase-pure film

**DNA Rule 3 — Number precision**: angles given to 1 decimal (12.7°, 14.1°, 28.4°) — consistent.

**DNA Rule 4 — Hedging**: "suggesting" — appropriate (XRD intensity reduction is indirect evidence for the mechanism).

---

## Excerpt 2: Citation as narrative (Rule 5)

**Source**: Dong et al., *JACS* 2025, Introduction.

```
In 2016, De Marco et al. demonstrated that guanidinium-based additives could
significantly enhance carrier lifetimes and open-circuit voltages in hybrid
PSCs, setting the stage for subsequent innovations. [21] A study in 2017
showed that post-treating a MAPbI₃ film with GASCN/IPA solution significantly
improved the optoelectronic quality of the film. [14]
```

**DNA Rule 5 — Citation narrative**: each citation has [year] + [author or specific finding] + [bracketed ref]. Not a list-dump.

**DNA Rule 4 — Hedging**: "demonstrated that" — direct measurement → strong verb ✅

---

## Excerpt 3: A vs B comparison template (Rule 6)

**Source**: Du et al., *Adv. Mater.* 2022, 34, 2107850 (DOI: 10.1002/adma.202107850). Section: Stability discussion.

```
As the photographs in Figure 2a show, the TA film rapidly turned yellow within
8 h, consistent with literature report of its metastable nature. In strong
contrast, a remarkable improvement of stability is observed for the AAC films,
where nearly no degradation is seen up to 150 h.
```

**DNA Rule 6 — A vs B**: "In strong contrast" — exactly the template usage.

**DNA Rule 3 — Numbers**: 8 h vs 150 h — same precision.

**Lin's distinctive transition**: "In strong contrast" rather than the plain "In contrast" — adds emphasis without dramatizing.

---

## Excerpt 4: Hedging by evidence tier (Rule 4)

**Source**: Dong et al., *JACS* 2025, mechanism discussion.

```
The Williamson-Hall results also suggested that the GASCN additive caused an
increase in crystallite size, following the cluster size trend observed via
SEM. A maximum crystallite size of >100 nm was observed for the 10% GASCN
sample compared to <50 nm for the sample with 0% GASCN. This increase in
crystallite size observed by XRD (and cluster size by SEM) was possibly
caused by the constituent ions of GASCN stabilizing a mesophase and thus
extending the time for crystallization of the perovskite film.
```

**DNA Rule 4 — Three hedge tiers**:
- "**suggested** that" — XRD W-H analysis is indirect for size → mid-tier hedge ✅
- "was **observed**" — direct XRD measurement → strong verb ✅
- "**possibly caused by**" — mechanism is hypothesis, not directly measured → low-tier hedge ✅

This is the canonical pattern: same paragraph uses 3 different hedge tiers depending on what type of claim is being made.

---

## Excerpt 5: Mechanism schematic narrative

**Source**: Du et al., *Adv. Mater.* 2022, Section 3 (mechanism discussion).

```
The above results suggest solvent vapor reduces the energy barrier of δ-to-α
phase transition, thereby enabling lower phase transition temperature. We
speculate that this is because DMF/DMSO molecules — owing to their Lewis base
nature — have strong coordination with Pb²⁺ that facilitates the rotation of
the [PbI₆]⁴⁻ octahedra. Such coordination drives a configurational transition
of the octahedra from face-sharing into corner-sharing and thereby promoting
the formation of α-FAPbI₃.
```

**Layer 4 — Theory anchor**: "Lewis base nature" + "[PbI₆]⁴⁻ octahedra" + "face-sharing into corner-sharing" — three anchors in one paragraph.

**DNA Rule 4 — Hedging**: "We speculate that" — appropriate for unconfirmed mechanism (the hypothesis is supported by indirect evidence but not yet by DFT in this section).

---

## Excerpt 6: "Here, we report" pivot (Introduction Rule 2)

**Source**: Dong et al., *JACS* 2025, end of Introduction.

```
Although GASCN is widely used in a range of perovskite compositions to boost
performance, the underlying photophysical mechanisms through which it modulates
the crystallization in mixed Sn-Pb PSCs are yet to be understood.

In this work, we report on the use of GASCN as a chaotropic agent to improve
the film quality and device performance of mixed Sn-Pb perovskites. We discuss
trends observed in steady-state and time-resolved photoluminescence (TRPL)
spectroscopy and compare the photoluminescence quantum yields (PLQY) of the
polycrystalline films.
```

**DNA Rule 2 — Known vs unknown opener**: "Although [known], [unknown] yet to be understood." Then immediately the "**In this work, we report**" pivot.

**DNA Rule 9 — Closer**: not shown here (this is mid-paper), but the paper closes with "This work provides a fundamental understanding of additive-mediated crystal growth and transient cooldown dynamics, advancing the design of high-quality Sn-Pb perovskites for efficient and stable optoelectronics" — Pattern C.

---

## How to use these excerpts in audits

When student writes a section, compare to the relevant excerpt:
- **Diamond**: Excerpt 1
- **Citation**: Excerpt 2
- **Comparison**: Excerpt 3
- **Hedging**: Excerpt 4
- **Mechanism / theory anchor**: Excerpt 5
- **Intro pivot**: Excerpt 6

Quote the relevant excerpt to the student as a model:
> 「你看 Lin 在 [paper] 怎麼處理這個情境：
> [excerpt]
> 注意他用 [DNA rule]。你的版本可以怎麼調？」

Direct comparison with quoted reference is more useful than abstract rules.
