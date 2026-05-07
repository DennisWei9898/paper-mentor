# Method / Approach Template — Computer Science

Where you formally describe your contribution. Math-heavy in ML / theoretical CS, system-design-heavy in systems.

## Standard structure

```
3. Method (or Approach)

3.1 Problem Setup
  - Formal problem definition
  - Notation: define all variables
  - Assumptions
  
3.2 Overview
  - High-level description
  - Architecture diagram (Figure)
  - Walk-through of key steps

3.3 [Key Component 1]
  - Detailed description with equations
  
3.4 [Key Component 2]
  
3.5 [Algorithm pseudocode (if applicable)]

3.6 Analysis (theorems, complexity)
```

## ML / Theoretical: define notation

```
Let $\mathcal{D} = \{(x_i, y_i)\}_{i=1}^n$ denote the training set, 
where $x_i \in \mathcal{X}$ and $y_i \in \mathcal{Y}$. 
Let $f_\theta: \mathcal{X} \to \mathcal{Y}$ be a parameterized model 
with parameters $\theta \in \Theta$. 
We minimize the empirical risk:

$$\hat{\theta} = \arg\min_{\theta \in \Theta} \frac{1}{n} \sum_{i=1}^n \ell(f_\theta(x_i), y_i),$$

where $\ell$ is a loss function.
```

Pattern: introduce one symbol per sentence; group equations; reference equations by number.

## Systems: describe components

```
TAILMIN consists of three components: (1) a request profiler, 
(2) a batch-size predictor, and (3) a control loop. We describe 
each in turn.

3.3.1 Request Profiler
The profiler maintains a sliding window of recent request 
inter-arrival times $\{t_i\}$. From these, it estimates...
```

## Algorithms

Use `algorithmic` LaTeX environment or pseudocode block:

```
Algorithm 1: EFFICIENT-IT Selection
  Input: Pool D, target budget k
  Output: Selected subset S ⊆ D, |S| = k
  
  1: Initialize S ← ∅, U ← train_utility_model(D)
  2: while |S| < k do
  3:   for each x ∈ D \ S do
  4:     score(x) ← U(x | S)
  5:   end for
  6:   x* ← argmax_{x ∈ D \ S} score(x)
  7:   S ← S ∪ {x*}
  8: end while
  9: return S
```

## Hard rules

1. **All variables defined on first use**
2. **Equations numbered** for reference
3. **Assumptions explicit** before any theorem or analysis
4. **Pseudocode for algorithms** — not just text description
5. **Architecture figure** for systems / models
6. **No hype** in method description — just describe it
