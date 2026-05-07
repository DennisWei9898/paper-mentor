# ML Terminology — Use Correctly

Common terms students misuse.

## Capacity / generalization

| Term | Correct meaning | Common misuse |
|------|-----------------|---------------|
| Model capacity | expressive power (e.g. VC dimension) | "model size" (related but distinct) |
| Generalization | performance on unseen data | "robustness" (overlapping but specific) |
| Overfitting | training accuracy > test accuracy | "memorization" (subset; overfitting can occur without memorization) |
| Lipschitz constant | max ratio of output change to input change | (often misunderstood — has formal definition) |
| OOD (out-of-distribution) | data from a distribution different from training | "edge case" (informal use; OOD is technical) |

## Training

| Term | Correct usage |
|------|--------------|
| Pre-training | initial training on broad data |
| Fine-tuning | adapting pre-trained model to task |
| Prompt tuning | learning soft prompts (PEFT method) |
| Distillation | training small model from large |
| Curriculum learning | structured ordering of training data |
| Self-supervised | training without labels (uses pretext task) |
| RLHF | reinforcement learning from human feedback |

## Evaluation

| Term | Correct usage |
|------|--------------|
| Benchmark | standardized evaluation dataset + protocol |
| Baseline | comparison method (named, cited) |
| Ablation | removal of component to test contribution |
| SoTA (state-of-the-art) | current best published on a benchmark |
| Held-out / test set | evaluation data not used in training |
| Validation set | hyperparameter selection set |
| Cross-validation | k-fold or LOOCV |
| Bootstrap | resampling for confidence intervals |

## Architectures

| Term | Notes |
|------|-------|
| Transformer | attention-based architecture (Vaswani et al. 2017) |
| MLP | multi-layer perceptron |
| CNN | convolutional neural network |
| RNN | recurrent neural network |
| LSTM | long short-term memory (RNN variant) |
| GAN | generative adversarial network |
| VAE | variational autoencoder |
| Diffusion model | iterative denoising generative model |
| Vision Transformer (ViT) | transformer for images |
| LLM (large language model) | language model with significant scale (typically >1B params) |

## Common formula notation

| Symbol | Meaning |
|--------|---------|
| $\theta$ | model parameters |
| $\Theta$ | parameter space |
| $\mathcal{D}$ | dataset |
| $f_\theta$ | parameterized model |
| $\ell$ | loss function |
| $\mathcal{L}$ | empirical risk / objective |
| $\nabla$ | gradient |
| $\eta$ | learning rate |
| $\epsilon$ | error / tolerance |
| $\sigma$ | standard deviation |
| $\mathbb{E}$ | expectation |
| $p(\cdot)$ | probability distribution |

## Hard rules

1. **Define on first use** — don't assume reader knows your acronym
2. **Use formal terms when applicable** — say "Lipschitz" not "smooth" if you mean Lipschitz
3. **Don't over-claim** — "outperforms" requires comparison, "robust" needs definition
4. **Match notation throughout** — pick conventions, stick to them
