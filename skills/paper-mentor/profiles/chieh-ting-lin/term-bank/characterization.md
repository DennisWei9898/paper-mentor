# Term Bank — Characterization Techniques

How to describe each technique correctly. Wrong descriptions are flagged in Phase 4 audit.

---

## Imaging

| Technique | First-mention spelling | Subsequent abbreviation | What it tells you |
|-----------|----------------------|--------------------------|-------------------|
| Scanning electron microscopy | (SEM) | SEM | Surface morphology, grain size |
| Atomic force microscopy | (AFM) | AFM | Surface roughness (RMS), height profile |
| Transmission electron microscopy | (TEM) | TEM | Crystal lattice, internal structure |
| Hyperspectral imaging | (HSI) | HSI | Spatial PL distribution |

## Diffraction / structure

| Technique | First-mention | Abbreviation | What it tells you |
|-----------|--------------|--------------|-------------------|
| X-ray diffraction | (XRD) | XRD | Phase identification, preferred orientation |
| Grazing-incidence wide-angle X-ray scattering | (GIWAXS) | GIWAXS | Out-of-plane / in-plane orientation, strain |
| Williamson-Hall analysis | — | W-H analysis | Crystallite size and microstrain (separate) |

## Photophysics

| Technique | First-mention | Abbreviation | What it tells you |
|-----------|--------------|--------------|-------------------|
| Photoluminescence spectroscopy | (PL) | PL | Emission wavelength, peak intensity |
| Time-resolved photoluminescence | (TRPL) | TRPL | Carrier lifetime, recombination dynamics |
| In situ photoluminescence | — | in situ PL | Real-time PL during processing |
| Photoluminescence quantum yield | (PLQY) | PLQY | Radiative efficiency |
| UV-Vis-NIR absorption | — | UV-Vis-NIR | Bandgap, absorption coefficient |

## Electrical

| Technique | First-mention | Abbreviation | What it tells you |
|-----------|--------------|--------------|-------------------|
| Current-voltage (J-V) | — | J-V | Device IV curves, PV parameters |
| External quantum efficiency | (EQE) | EQE | Spectral response of device |
| Capacitance-voltage | — | C-V | Built-in voltage, doping density |
| Mott-Schottky | — | M-S analysis | Built-in potential, depletion width |
| Maximum power point tracking | (MPPT) | MPPT | Operational stability |

## Theoretical

| Technique | First-mention | Abbreviation | What it tells you |
|-----------|--------------|--------------|-------------------|
| Density functional theory | (DFT) | DFT | Binding energies, vacancy formation energies |
| Molecular dynamics | (MD) | MD | Atomic-scale dynamics |

---

## Standard descriptive phrasings

For each technique, use these patterns when describing in text:

### SEM
> "Top-view SEM images (Figure Xa,b) show that the [treatment] film exhibits significantly larger cluster sizes than the [control]."

### XRD
> "The X-ray diffraction (XRD) patterns in Figure X show all films match the expected cubic structure of [material]; however, weak peaks at [angle] indicate [secondary phase]."

### Williamson-Hall
> "Williamson-Hall analysis (Figure X) was carried out to quantify the microstrain caused by [treatment]. A residual microstrain of A × 10⁻³ was observed for the pristine film, increasing to B × 10⁻³ for the [treated] film."

### PL / TRPL
> "Steady-state PL (Figure X) shows [N]-fold enhancement in peak intensity for [treated]. TRPL decays were fitted to a stretched exponential, yielding lifetimes of A μs and B μs for control and treated, respectively."

### DFT
> "DFT calculations confirm this picture: the binding energy of [species] on the [surface] is calculated as [N] eV, in qualified agreement with the experimental [phenomenon]."

---

## Hard rules

1. **First mention always spells out + abbreviates in parens**
2. **Subsequent mentions use abbreviation only**
3. **DFT phrasings always confirmation-style** ("confirm this picture", "in qualified agreement with")
4. **Cross-confirmation language**: when ≥3 techniques agree, use "Taken together, these measurements consistently show..."
