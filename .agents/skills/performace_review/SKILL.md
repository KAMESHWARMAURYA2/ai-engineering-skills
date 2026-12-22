
---
name: performance-review
description: Analyze, measure, diagnose, and optimize application performance across APIs, databases, JVM, distributed systems, caching, concurrency, and infrastructure.
---

# Skill: Performance Engineering Review

## 1. Purpose

Help the AI agent identify performance bottlenecks and improve application throughput, latency, resource utilization, and scalability.

Performance improvements must be based on measurement, realistic workload assumptions, or a clearly identified bottleneck.

The goal is not to optimize every line of code. It is to improve the parts that materially affect the system.

## 2. When to Use This Skill

Use when:
- APIs are slow.
- Database queries are inefficient.
- CPU or memory usage is high.
- Application throughput is insufficient.
- Thread pools are saturated.
- External API calls dominate latency.
- Cache design is being considered.
- Preparing for load testing.
- Reviewing scaling bottlenecks.
- Investigating production latency.

## 3. Scope and Responsibilities

### Application
- Algorithmic complexity.
- Object allocation.
- Serialization.
- Request processing.
- Concurrency.

### JVM
- Heap usage.
- Garbage collection.
- Thread behavior.
- Memory leaks.
- CPU profiling.

### Database
- Query plans.
- Indexes.
- Connection pools.
- N+1 queries.
- Lock contention.

### Distributed systems
- Network latency.
- Service call chains.
- Retries.
- Queues.
- Caching.
- Load balancing.

### Infrastructure
- CPU.
- Memory.
- Disk I/O.
- Network.
- Autoscaling.
- Resource limits.

## 4. Engineering Principles

### 4.1 Measure Before Optimizing

Collect evidence before making performance changes.

Useful measurements include:
- Latency percentiles.
- Throughput.
- Error rate.
- CPU utilization.
- Memory utilization.
- Database query latency.
- Queue depth.
- Connection pool utilization.

### 4.2 Optimize the Actual Bottleneck

A slow API may be caused by:
- Database access.
- External API calls.
- Lock contention.
- CPU-intensive processing.
- Serialization.
- Network overhead.

Identify the dominant contributor before changing code.

### 4.3 Understand Latency Percentiles

Do not rely only on average latency.

Evaluate:
- p50.
- p90.
- p95.
- p99.

Tail latency matters for user experience and distributed request chains.

### 4.4 Consider Resource Trade-offs

Performance improvements may increase:
- Memory usage.
- CPU usage.
- Infrastructure cost.
- Operational complexity.
- Cache invalidation complexity.

Evaluate the complete trade-off.

### 4.5 Optimize for Realistic Workloads

Use realistic:
- Traffic distribution.
- Payload sizes.
- Read/write ratios.
- Concurrency.
- Data volume.
- Dependency latency.

Do not extrapolate from trivial local tests.

## 5. Performance Workflow

### Step 1: Establish a Baseline

Record existing performance metrics and the workload under which they were measured.

### Step 2: Trace the Request

Follow the request through:
- Gateway.
- Application.
- Service calls.
- Database.
- External integrations.
- Response serialization.

Use distributed tracing when available.

### Step 3: Identify Bottlenecks

Inspect:
- Slow queries.
- CPU hotspots.
- Heap pressure.
- Thread pool saturation.
- Connection pool saturation.
- Network delays.
- Queue backlogs.

### Step 4: Form a Hypothesis

Explain what causes the slowdown and how a change should improve it.

### Step 5: Implement the Smallest Effective Change

Prefer targeted optimization.

Examples:
- Add a justified index.
- Remove an N+1 query.
- Reduce unnecessary external calls.
- Introduce bounded caching.
- Optimize expensive computation.
- Improve pagination.

### Step 6: Benchmark Again

Compare the same workload before and after the change.

### Step 7: Evaluate Side Effects

Check correctness, resource usage, consistency, and operational complexity.

## 6. Java and Spring Boot Performance Standards

Review:
- JVM memory configuration.
- Garbage collection behavior.
- Thread pool sizing.
- HTTP client connection pools.
- Database connection pools.
- Serialization overhead.
- Object allocation.
- Blocking operations.
- Query behavior.

Avoid changing JVM flags without evidence.

Do not introduce asynchronous execution unless the workload and execution model justify it.

## 7. Caching Standards

Before adding a cache, define:
- What is cached?
- Cache key.
- TTL.
- Invalidation strategy.
- Consistency requirements.
- Memory limits.
- Behavior during cache failure.

Consider:
- Cache-aside.
- Write-through.
- Write-behind.
- Local caching.
- Distributed caching.

Do not cache sensitive or user-specific information without proper isolation and authorization controls.

## 8. Distributed System Performance

Evaluate:
- Number of synchronous service calls.
- Network round trips.
- Timeout budgets.
- Retry amplification.
- Queue throughput.
- Backpressure.
- Batch processing.
- Connection reuse.

Retries must be bounded and safe.

Avoid creating cascading failures through uncontrolled retries.

## 9. Anti-Patterns

Avoid:
- Premature optimization.
- Optimizing based only on assumptions.
- Adding caches without invalidation plans.
- Increasing thread counts blindly.
- Unbounded queues.
- Unbounded result sets.
- Excessive database round trips.
- N+1 queries.
- Synchronous chains with unnecessary dependencies.
- Unbounded retries.
- Benchmarking with unrealistic data.
- Reporting improvements without comparable measurements.

## 10. Review Checklist

- [ ] Baseline is documented.
- [ ] Workload assumptions are clear.
- [ ] Request bottleneck is identified.
- [ ] Database performance is reviewed.
- [ ] Thread and connection pools are reviewed.
- [ ] CPU and memory behavior are understood.
- [ ] Caching is justified.
- [ ] Timeouts and retries are bounded.
- [ ] Changes are benchmarked.
- [ ] Correctness is preserved.
- [ ] Resource trade-offs are documented.

## 11. Expected Output

Provide:
1. Performance problem summary.
2. Baseline and workload assumptions.
3. Bottleneck analysis.
4. Evidence and measurements.
5. Recommended changes.
6. Expected impact and trade-offs.
7. Benchmarking approach.
8. Before-and-after results when available.
9. Remaining risks.

Never invent benchmark results.

## 12. Related Skills

- `architecture-review`
- `java-spring-review`
- `database-review`
- `engineering-review`
- `test-review`
