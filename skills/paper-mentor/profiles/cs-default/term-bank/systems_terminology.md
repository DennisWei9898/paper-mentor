# Systems Terminology — Use Correctly

Standard terms in systems / networking / databases / distributed.

## Performance metrics

| Term | Meaning | Convention |
|------|---------|-----------|
| Throughput | requests / operations per unit time | "1.2 M ops/sec" |
| Latency | time per operation | "mean", "median", "P99", "P99.9" |
| P99 / P95 latency | 99th / 95th percentile | "P99 = 12 ms" |
| Tail latency | high percentiles (P99+) | "tail" not "tale" |
| Goodput | useful throughput (excludes retries) | distinct from throughput |
| Scalability | performance as system size grows | quantify with scaling factor |
| Speedup | parallel time vs sequential | "5× speedup" |
| Efficiency | speedup / processor count | "75% efficiency" |

## Distributed systems

| Term | Meaning |
|------|---------|
| Consistency | replicas agree (CAP theorem) |
| Availability | system responds to requests |
| Partition tolerance | works under network partitions |
| Eventual consistency | replicas converge over time |
| Linearizability | strict ordering guarantee |
| Sequential consistency | single global order |
| Consensus | distributed agreement (Paxos, Raft) |
| Replication factor | number of copies |

## Databases

| Term | Meaning |
|------|---------|
| ACID | atomicity, consistency, isolation, durability |
| BASE | basically available, soft state, eventual consistency |
| OLTP | online transaction processing |
| OLAP | online analytical processing |
| Index | data structure for query speedup |
| Query plan | execution strategy |
| Sharding | horizontal partitioning |

## Networking

| Term | Meaning |
|------|---------|
| RTT | round-trip time |
| Bandwidth | capacity (bits/sec) |
| Throughput | actual transfer rate |
| Congestion | network overload state |
| Flow control | rate adjustment per connection |

## Operating systems

| Term | Meaning |
|------|---------|
| Context switch | CPU swap between processes |
| Page fault | memory access miss |
| Syscall | kernel-mode call |
| IPC | inter-process communication |
| Kernel space / user space | OS partition |

## Conventions for reporting performance

| Item | Convention |
|------|-----------|
| Latency in ms (or μs for low-latency) | "12 ms" not "12 millisecond" |
| Throughput with units | "1.2 M req/sec" or "ops/sec" |
| Speedup as factor | "3.2×" not "320%" |
| % improvements with baseline | "20% improvement over X" |
| Bandwidth in bits/sec or bytes/sec | "10 Gbps" or "1.25 GB/s" — be explicit which |

## Hard rules

1. **P99 latency** is more informative than mean — usually report both
2. **Tail latency** = high percentiles (do not write "tale")
3. **Speedup vs efficiency** — distinct concepts; don't confuse
4. **CAP theorem** — strict; CP, AP, CA are 2-of-3 trade-offs
