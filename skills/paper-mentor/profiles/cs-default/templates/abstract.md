# Abstract Template — Computer Science

## Length

Most CS venues: 200-250 words.

## Structure

1. **Problem context** (1-2 sentences) — what task / system / phenomenon
2. **Limitation of prior work** (1-2 sentences) — what's missing / wrong
3. **Our contribution** (1-2 sentences) — "We propose / introduce / present X"
4. **Key results** (2-3 sentences) — with specific numbers
5. **Impact / significance** (1 sentence) — what this enables

## Example (synthetic, ML)

> Training large language models on instruction-following data has driven recent progress in chat assistants, but existing approaches require millions of curated examples and tens of thousands of GPU-hours. We propose **EFFICIENT-IT**, a data-selection algorithm that identifies a small but maximally informative subset of instruction data via a learned utility model. EFFICIENT-IT selects 5% of the original data while preserving 98.7% of full-data downstream performance on MT-Bench (8.42 vs 8.54) and 96.2% on AlpacaEval (54.1 vs 56.2). Compared to random selection of 5%, EFFICIENT-IT improves MT-Bench by 1.3 points (8.42 vs 7.10). Across three model families (LLaMA-3, Mistral, Qwen-2), EFFICIENT-IT reduces training cost by 18× while losing < 2 points on standard benchmarks. We release code, selected datasets, and trained models at https://example.com/efficient-it.

## Example (synthetic, systems)

> Modern key-value stores struggle to maintain low-tail latency under bursty workloads, with P99 latencies often exceeding mean by 100x. We present **TAILMIN**, a request scheduler that reduces tail latency through adaptive batching guided by a control loop. TAILMIN achieves P99 latency reductions of 3.2x on YCSB workload A (12ms → 3.7ms) and 2.8x on workload B (9.4ms → 3.4ms) compared to FIFO scheduling, while maintaining 95% of throughput. Evaluation across three storage backends (RocksDB, LevelDB, Redis) and three hardware configurations confirms generalization. TAILMIN is implemented as a 1,200-line library and integrates with existing storage systems through a single-call API. Source code is available at https://example.com/tailmin.

## Hard rules

1. **Specific contribution name** in bold or quotes (e.g. **EFFICIENT-IT**, **TAILMIN**)
2. **All key numbers** in abstract (the abstract is the most-read part)
3. **Code release statement** if applicable
4. **No hype words** (revolutionary, groundbreaking, paradigm-shift)
5. **No "this paper aims to"** — be active
6. **Abbreviations defined on first use** even in abstract
