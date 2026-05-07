# Synthetic Excerpts — Computer Science

Convention-illustrating examples (not from real papers).

## Pattern: Strong contribution list

❌ Vague:
> The contributions of this paper are:
> - We propose a new method.
> - We show it works well.
> - We provide experiments.

✅ Specific with section refs:
> The contributions of this paper are:
> - We propose **EFFICIENT-IT**, a data-selection algorithm based on a learned utility model that selects 5% of instruction data while preserving 98.7% of full-data performance (Section 3).
> - We prove that EFFICIENT-IT's selection achieves an O(1/√k) approximation to the optimal subset under the assumption of submodularity (Theorem 1, Appendix A).
> - We demonstrate 18× compute reduction across three model families (LLaMA, Mistral, Qwen) on MT-Bench and AlpacaEval, losing < 2 points absolute (Section 5).
> - We release code, selected datasets, and trained models at github.com/example/efficient-it.

## Pattern: Empirical claim

❌ AI-flavored:
> Our method achieves significantly better performance through a robust evaluation across multiple benchmarks, leveraging the cutting-edge capabilities of modern language models.

7 anti-AI words / patterns. No actual numbers.

✅ Field-tuned:
> Our method achieves 87.3 ± 0.4 accuracy on CIFAR-10 over 5 random seeds, outperforming the ResNet-50 baseline (84.1 ± 0.5) by 3.2 points (paired t-test, p < .001). Across three benchmarks (CIFAR-10, ImageNet-1K, Long-Tail CIFAR), the improvement holds (Table 2).

Concrete numbers, statistical comparison, table reference.

## Pattern: Ablation paragraph

> **Ablation: component contributions.** We ablate each component of EFFICIENT-IT (Table 3). Removing the utility model (-Util) reduces accuracy by 2.1 points (87.3 → 85.2), while replacing greedy with random selection (-Greedy) reduces it by 1.4 points (87.3 → 85.9). The combination of both removals (-Util -Greedy) drops to 84.9%, suggesting non-additive interaction between components: random + greedy + no utility together cannot be decomposed into individual contributions.

Note: each ablation has specific numbers + interpretation of interaction.

## Pattern: Theorem statement

> **Theorem 1.** Let $\mathcal{D} = \{(x_i, y_i)\}_{i=1}^n$ be the training set with $\ell_i$ being $L$-Lipschitz losses. Let $S^*$ denote the optimal subset of size $k$ minimizing the expected loss. Then EFFICIENT-IT returns a subset $\hat{S}$ satisfying:
> 
> $$\mathbb{E}[\mathcal{L}(\hat{S})] \leq (1 - 1/e) \cdot \mathbb{E}[\mathcal{L}(S^*)] + O(L\sqrt{\log n / k})$$
> 
> *Proof sketch.* The first term is the standard greedy approximation factor for submodular maximization [Nemhauser et al. 1978]. The second term arises from the utility-model approximation error, bounded via Rademacher complexity (full proof in Appendix A).

Note: assumptions stated (L-Lipschitz), result stated formally, proof sketch with citation.

## Pattern: Limitations paragraph

> **Limitations.** Three limitations should be noted. First, our utility model is trained on a fixed pool; performance may degrade under distribution shift. Second, evaluation is limited to English instruction data and 7B-parameter models; transfer to multilingual or 70B+ models is open. Third, the utility model adds ~5% overhead to selection time, amortized only across multiple training runs.

Note: 3 specific limitations, each named with specific scope.

## Pattern: Anti-AI rewrite

❌ AI-flavored:
> In this paper, we delve into the multifaceted challenges of training large language models, leveraging cutting-edge techniques to underscore the pivotal role of data selection. Our comprehensive evaluation demonstrates the robustness of our novel approach across various benchmarks, showcasing its transformative potential.

8 anti-AI patterns. No specifics.

✅ Field-tuned rewrite:
> We address the compute cost of fine-tuning large language models. We propose EFFICIENT-IT, a data-selection algorithm using a learned utility model. Across three model families and two benchmarks, EFFICIENT-IT reduces compute by 18× while losing < 2 points on MT-Bench and AlpacaEval.

Specific contribution, specific results, no hype.
