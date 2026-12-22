
---
name: ui-profiling
description: Measure, investigate, diagnose, and prevent UI performance regressions using framework-specific profilers, runtime metrics, traces, and reproducible benchmarks.
---

# UI Profiling and Performance Investigation

## Purpose

Establish a measurement-driven approach to finding and fixing performance bottlenecks in web, mobile, and desktop applications.

## When to Use

- Investigating slow application behavior.
- Diagnosing rendering bottlenecks.
- Measuring startup performance.
- Investigating memory growth.
- Analyzing animation stuttering.
- Comparing performance before and after changes.
- Establishing performance regression checks.

## Core Principles

### 1. Measure Before Optimizing

Never assume the cause of a performance problem.

First establish:
- What is slow?
- Where does it happen?
- How frequently does it happen?
- Which devices are affected?
- What is the expected performance?

Use measurements to prioritize work.

### 2. Define Performance Metrics

Select metrics according to the problem.

Examples:

| Area | Metrics |
|---|---|
| Startup | Cold and warm startup time |
| Rendering | Frame duration and dropped frames |
| Interaction | Input-to-response latency |
| Memory | Heap and native memory |
| Network | Request latency and payload size |
| Assets | Loading time and asset size |
| Application | CPU usage and resource consumption |

Use platform-specific definitions for metrics such as startup time and frame timing.

### 3. Use the Right Profiling Tools

Choose tools based on the framework and runtime.

Examples:

Web:
- Browser Performance panel.
- Browser Memory tools.
- Lighthouse.
- Network inspection.

Flutter:
- Flutter DevTools.
- Performance timeline.
- Memory profiler.

React Native:
- React Native DevTools.
- React Profiler.
- Platform-native profilers.

Electron:
- Chromium DevTools.
- Node.js profiling tools.
- Operating-system diagnostics.

Native Android:
- Android Studio Profiler.
- Android performance tracing tools.

Native iOS and macOS:
- Xcode Instruments.

Do not use one profiling tool as a substitute for every platform-specific investigation.

### 4. Reproducible Investigation

Create a repeatable test scenario.

Record:
- Device model.
- Operating system.
- Application version.
- Dataset size.
- Network conditions.
- User interaction sequence.
- Profiling configuration.

Compare results under equivalent conditions.

### 5. Identify the Actual Bottleneck

Classify issues into:

- CPU-bound.
- GPU-bound.
- Layout-bound.
- Rendering-bound.
- Network-bound.
- Memory-bound.
- Storage-bound.
- Main-thread blocking.
- Excessive background processing.

A slow interface may have multiple bottlenecks.

### 6. Performance Budgets

Define measurable budgets appropriate to the product.

Examples:
- Maximum acceptable startup time.
- Maximum asset size.
- Target frame consistency.
- Memory limits.
- API response expectations.
- Interaction latency.

Budgets must reflect supported devices, workloads, and business requirements.

Do not invent universal thresholds and treat them as mandatory for every project.

### 7. Production Monitoring

Where appropriate, track:
- Startup performance.
- Application crashes.
- Slow interactions.
- Memory-related failures.
- API latency.
- Device-specific regressions.

Collect only necessary telemetry and respect user privacy.

### 8. Regression Prevention

Prevent performance degradation through:
- Automated benchmarks where practical.
- Bundle-size checks.
- Performance smoke tests.
- Representative device testing.
- Baseline comparisons.
- CI quality gates.

Avoid flaky tests that fail because of uncontrolled environmental variation.

## Profiling Workflow

1. Understand the reported problem.
2. Reproduce the issue.
3. Record environment and test conditions.
4. Establish baseline measurements.
5. Capture a profile or trace.
6. Identify the dominant bottleneck.
7. Form a testable hypothesis.
8. Implement a targeted change.
9. Repeat the same measurement.
10. Compare results.
11. Check for functional regressions.
12. Document findings.

## Performance Investigation Report

Every significant investigation should include:

- Problem description.
- Reproduction steps.
- Environment.
- Baseline metrics.
- Profiling evidence.
- Root cause.
- Implemented fix.
- Before-and-after comparison.
- Remaining limitations.

## Anti-Patterns

- Guessing performance bottlenecks.
- Optimizing based only on code appearance.
- Comparing measurements from different environments.
- Ignoring lower-end devices.
- Claiming improvements without evidence.
- Collecting unnecessary user telemetry.
- Introducing flaky performance gates.
- Optimizing one metric while damaging overall UX.

## Review Checklist

- [ ] Problem is reproducible.
- [ ] Environment is documented.
- [ ] Baseline is measured.
- [ ] Appropriate profiler is used.
- [ ] Root cause is supported by evidence.
- [ ] Optimization is targeted.
- [ ] Before-and-after metrics are available.
- [ ] Functional correctness is validated.
- [ ] Regression prevention is considered.
- [ ] Findings are documented.

## Expected Output

Provide:

1. Problem statement.
2. Reproduction scenario.
3. Environment details.
4. Baseline measurements.
5. Profiling evidence.
6. Root cause.
7. Optimization implementation.
8. Before-and-after comparison.
9. Regression prevention strategy.

## Related Skills

- rendering-performance
- animation-performance
- asset-optimization
- memory-management-ui
- mobile-performance
- desktop-performance
- engineering-review
- test-review
