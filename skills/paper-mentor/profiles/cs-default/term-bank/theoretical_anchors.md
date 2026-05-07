# Theoretical Anchors — Computer Science

Named theorems / concepts to anchor analysis to.

## Algorithm analysis

| Concept | Originator | Use case |
|---------|-----------|---------|
| Big-O notation | Bachmann, Landau | upper bound on runtime |
| Big-Theta | tight bound |
| NP-hardness | Cook (1971) | computational intractability |
| Reduction | many | proving hardness |
| Approximation ratio | many | approximate algorithms |

## ML theory

| Concept | Originator | Use case |
|---------|-----------|---------|
| VC dimension | Vapnik & Chervonenkis | model capacity |
| Rademacher complexity | many | generalization bounds |
| PAC learning | Valiant (1984) | learnability |
| Bias-variance decomposition | many | error analysis |
| Convergence rate | many | optimization |
| Lipschitz continuity | many | smoothness |
| Convergence to stationary point | many | non-convex optimization |
| No free lunch theorem | Wolpert (1996) | impossibility result |

## Information theory

| Concept | Originator | Use case |
|---------|-----------|---------|
| Shannon entropy | Shannon (1948) | information content |
| Mutual information | Shannon | dependency between variables |
| KL divergence | Kullback-Leibler | distance between distributions |
| Cross-entropy | many | classification loss |
| Channel capacity | Shannon | transmission limit |

## Distributed systems

| Concept | Originator | Use case |
|---------|-----------|---------|
| CAP theorem | Brewer (2000) | trade-offs in distributed systems |
| FLP impossibility | Fischer, Lynch, Paterson (1985) | consensus under failures |
| Two-phase commit | Gray | atomic transactions |
| Lamport timestamps | Lamport (1978) | partial ordering |
| Paxos / Raft | Lamport / Ongaro & Ousterhout | consensus algorithms |
| Byzantine fault tolerance | Lamport, Shostak, Pease | adversarial faults |

## Cryptography / security

| Concept | Originator | Use case |
|---------|-----------|---------|
| One-way function | Diffie & Hellman | hardness assumption |
| Public-key cryptography | Diffie & Hellman; RSA | asymmetric crypto |
| Indistinguishability | Goldwasser & Micali | semantic security |
| Zero-knowledge proof | Goldwasser, Micali, Rackoff | proving without revealing |
| Differential privacy | Dwork et al. | privacy guarantees |

## Programming languages

| Concept | Originator | Use case |
|---------|-----------|---------|
| Lambda calculus | Church | computation model |
| Type theory | many | programming language semantics |
| Hoare logic | Hoare (1969) | program verification |
| Operational semantics | many | language behavior |

## How to anchor in your paper

When proving a property or analyzing a method:

> "Theorem 2 establishes that EFFICIENT-IT converges at rate $O(1/\sqrt{T})$, 
> which is optimal under the assumption of $L$-Lipschitz losses [Nesterov 2018]. 
> This matches the convergence rate of standard SGD..."

Or:

> "We adopt the differential privacy framework of Dwork et al. [2006], 
> which guarantees that no individual data point can be inferred from the 
> released model with probability greater than $e^\epsilon$..."

## Hard rules

1. **Cite originator** when invoking a major theorem / framework
2. **State assumptions** when using a theorem
3. **Don't decorate** — theorems should do real work in your argument
4. **Match formal language** — use technical terms precisely
