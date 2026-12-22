
---
name: mobile-performance
description: Optimize mobile application startup, rendering, scrolling, memory, battery, network usage, and responsiveness across Android and iOS.
---

# Mobile Performance Engineering

## Purpose

Deliver smooth, responsive, resource-efficient mobile applications across different device capabilities.

## When to Use

- Investigating slow application startup.
- Fixing dropped frames or laggy scrolling.
- Optimizing animations.
- Investigating memory leaks.
- Reducing battery consumption.
- Optimizing large lists and media.
- Reviewing production performance.

## Core Performance Areas

### 1. Application Startup

Measure:
- Cold startup.
- Warm startup.
- Time to first meaningful screen.
- Initialization work.
- Dependency loading.

Avoid blocking the initial screen with unnecessary operations.

Defer nonessential work when safe.

### 2. Rendering Performance

Consider:
- Excessive component rebuilds or re-renders.
- Deeply nested layouts.
- Large lists rendered eagerly.
- Expensive calculations during rendering.
- Unnecessary state updates.

Use virtualization or lazy rendering for large collections.

### 3. Animation Performance

- Keep animations smooth.
- Avoid expensive work on the main UI thread.
- Prefer platform-optimized animation mechanisms.
- Avoid unnecessary layout recalculation.
- Test on lower-end devices.

### 4. Memory Management

Monitor:
- Memory allocation.
- Large image decoding.
- Retained references.
- Resource cleanup.
- Cache size.
- Native memory.

Release resources when no longer required.

### 5. Battery Efficiency

Avoid:
- Unnecessary background polling.
- Excessive location updates.
- Continuous high-frequency timers.
- Unnecessary network requests.
- Repeated expensive computations.

Batch work where appropriate.

### 6. Network Performance

Consider:
- Request frequency.
- Payload size.
- Image compression.
- Pagination.
- Caching.
- Request deduplication.
- Timeout behavior.

### 7. Media Performance

For image- and video-heavy applications:

- Generate appropriate image sizes.
- Use thumbnails.
- Lazy-load media.
- Release unused media resources.
- Avoid decoding unnecessarily large assets.
- Consider memory pressure during editing and export.

## Performance Workflow

1. Establish a baseline.
2. Identify the slow user journey.
3. Measure actual device performance.
4. Identify the bottleneck.
5. Prioritize user-visible issues.
6. Apply targeted optimization.
7. Measure again.
8. Test on lower-end devices.
9. Monitor production metrics.

## Measurement Principles

Use platform-appropriate tools, such as:

- Android Studio Profiler.
- Android performance tracing tools.
- Xcode Instruments.
- Flutter DevTools.
- React Native performance tooling.

Choose tools according to the actual framework.

Do not claim performance improvements without measurement.

## Anti-Patterns

- Optimizing without profiling.
- Premature caching.
- Loading every image at full resolution.
- Blocking the UI thread.
- Rendering large lists eagerly.
- Excessive background polling.
- Ignoring low-memory devices.

## Review Checklist

- [ ] Startup performance is measured.
- [ ] Scrolling is smooth.
- [ ] Large lists are optimized.
- [ ] Images and media are optimized.
- [ ] Memory usage is monitored.
- [ ] Background work is controlled.
- [ ] Battery consumption is considered.
- [ ] Network requests are efficient.
- [ ] Lower-end devices are tested.

## Expected Output

Provide:
1. Performance baseline.
2. Bottleneck analysis.
3. Optimization recommendations.
4. Implementation changes.
5. Before-and-after measurements.
6. Device test coverage.
7. Remaining performance risks.

## Related Skills

- mobile-ui-engineering
- mobile-gestures-interactions
- mobile-offline-first
- rendering-performance
- animation-performance
- memory-management-ui
