# Experiments Template — Computer Science

The most scrutinized section. Reviewers look here first to decide if your claims hold.

## Standard structure

```
5. Experiments

5.1 Setup
  - Datasets (with citations)
  - Baselines (named, cited)
  - Metrics
  - Hardware
  - Hyperparameters (or appendix reference)
  - Random seed information
  
5.2 Main Results
  - Headline table or figure
  - Brief paragraph per significant comparison
  
5.3 Ablation Studies
  - One ablation per design choice
  - Ablation table or figure
  
5.4 Analysis
  - When does it work? when does it fail?
  - Sensitivity to hyperparameters
  - Qualitative examples
```

## Setup paragraph (mandatory components)

```markdown
**Datasets.** We evaluate on three benchmarks: CIFAR-10 [Krizhevsky 2009], 
ImageNet-1K [Deng et al. 2009], and a custom long-tail subset (described 
in Appendix A.1). Sample sizes are 50K / 1.28M / 87K respectively.

**Baselines.** We compare against (1) the current SoTA on each benchmark: 
ResNet-50 [He et al. 2016] (CIFAR), ViT-B/16 [Dosovitskiy et al. 2021] 
(ImageNet); (2) the best published prior work using comparable computational 
budget; (3) random selection (a sanity baseline).

**Metrics.** We report top-1 accuracy. For long-tail data, we additionally 
report worst-group accuracy.

**Hardware.** All experiments use NVIDIA A100 (80GB) GPUs. ImageNet runs 
use 8 GPUs in parallel; CIFAR uses 1 GPU.

**Reproducibility.** All hyperparameters are listed in Appendix B. We 
report mean ± std over 5 random seeds. Code, datasets, and trained 
models are available at [URL].
```

## Main Results table

Convention:
| Method | CIFAR-10 | ImageNet-1K | Long-Tail |
|--------|----------|-------------|-----------|
| ResNet-50 [12] | 95.2 ± 0.3 | 76.1 ± 0.2 | 31.4 ± 1.1 |
| ViT-B/16 [22] | 96.1 ± 0.2 | 81.4 ± 0.2 | 32.8 ± 0.9 |
| **Ours** | **97.3 ± 0.2** | **82.7 ± 0.3** | **38.4 ± 0.7** |

Best result in **bold**. ± std over 5 seeds.

## Ablation paragraph

```markdown
**Ablation: component contributions.** We ablate each component of 
EFFICIENT-IT (Table 3). Removing the utility model (-Util) reduces 
accuracy by 2.1 points, while replacing greedy selection with random 
(-Greedy) reduces it by 1.4 points. The combination of both removals 
(-Util -Greedy) drops to 84.9%, suggesting non-additive interaction.
```

## Hard rules

1. **5+ random seeds** for ML claims (3 minimum)
2. **Std dev or CI** on all numerical claims
3. **Strong baselines**, not just your old method
4. **Ablation for any compound method** (X = Y + Z must show Y vs Z vs Y+Z)
5. **Bold for best results** in tables
6. **Cite datasets** properly (every benchmark has a paper)
7. **Failure cases** addressed in Analysis subsection — strengthens credibility

## Common deductions

| Issue | Deduction (Dim 2) |
|-------|------|
| No baselines | -8 |
| Single random seed | -3 |
| No std dev | -2 |
| Cherry-picked benchmark | -5 |
| Missing ablation for compound method | -5 |
| No failure analysis | -2 |
