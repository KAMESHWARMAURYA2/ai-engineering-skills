
---
name: desktop-performance
description: Optimize desktop application startup, rendering, memory usage, CPU utilization, responsiveness, background processing, and resource management.
---

# Desktop Performance Engineering

## Purpose

Build desktop applications that remain responsive and resource-efficient across different hardware configurations and operating systems.

## When to Use

- Investigating slow startup.
- Optimizing large desktop workspaces.
- Fixing rendering lag.
- Managing memory consumption.
- Optimizing background processing.
- Building media-heavy applications.
- Reviewing production performance.

## Core Performance Areas

### 1. Startup Performance

Measure:
- Cold startup.
- Warm startup.
- Time to first usable screen.
- Initialization cost.
- Dependency loading.
- Native module loading.

Avoid blocking application startup with unnecessary work.

Defer nonessential initialization when safe.

### 2. Rendering Performance

Consider:
- Large tables.
- Long lists.
- Complex component trees.
- Frequent state updates.
- Expensive calculations.
- Large canvas surfaces.
- High-resolution media.

Use virtualization and incremental rendering where appropriate.

### 3. Main Thread Responsiveness

Keep expensive work away from the UI thread where appropriate.

Examples:
- Large file processing.
- Image transformations.
- Video encoding.
- Data parsing.
- Complex calculations.

Use suitable background workers, threads, or processes based on the framework.

### 4. Memory Management

Monitor:
- Heap allocation.
- Native memory.
- Large media assets.
- Retained references.
- Event listeners.
- Window lifecycle.
- Cache growth.

Release resources when no longer needed.

### 5. CPU and Background Processing

Avoid:
- Continuous polling.
- Unnecessary timers.
- Repeated expensive calculations.
- Uncontrolled background processes.
- Excessive event subscriptions.

Use event-driven processing where appropriate.

### 6. Large Files and Media

For applications involving media or documents:

- Use streaming where suitable.
- Process files incrementally.
- Avoid unnecessary copies.
- Generate previews and thumbnails.
- Manage temporary files.
- Release unused resources.

### 7. Multi-Window Performance

Consider:
- Resource consumption per window.
- Shared data and caches.
- Duplicate background tasks.
- Window initialization cost.
- Window cleanup.

Do not duplicate expensive services unnecessarily.

### 8. Runtime Monitoring

Measure real behavior instead of guessing.

Choose appropriate tools:
- Platform profilers.
- Browser developer tools for web-based shells.
- Electron performance tooling.
- Tauri and native platform diagnostics.
- Xcode Instruments.
- Visual Studio Profiler.

Use tools appropriate to the actual runtime.

## Performance Workflow

1. Define performance goals.
2. Establish a baseline.
3. Identify slow user workflows.
4. Profile CPU, memory, and rendering.
5. Identify the actual bottleneck.
6. Apply targeted optimizations.
7. Measure the result.
8. Test with realistic datasets.
9. Test on lower-end hardware.
10. Monitor production behavior.

## Anti-Patterns

- Optimizing without measurements.
- Blocking the UI thread.
- Loading all records into memory.
- Duplicating expensive resources per window.
- Unbounded caches.
- Excessive background polling.
- Ignoring memory leaks.
- Claiming performance gains without evidence.

## Review Checklist

- [ ] Startup time is measured.
- [ ] Main thread remains responsive.
- [ ] Large lists and tables are optimized.
- [ ] Memory consumption is monitored.
- [ ] Background work is controlled.
- [ ] Media processing is efficient.
- [ ] Multi-window resources are managed.
- [ ] Lower-end hardware is tested.
- [ ] Performance changes are measured.

## Expected Output

Provide:
1. Performance baseline.
2. Bottleneck analysis.
3. Optimization strategy.
4. Implementation changes.
5. Before-and-after measurements.
6. Resource management strategy.
7. Remaining performance risks.

## Related Skills

- desktop-ui-engineering
- desktop-window-management
- desktop-native-integration
- rendering-performance
- memory-management-ui
- performance-review
