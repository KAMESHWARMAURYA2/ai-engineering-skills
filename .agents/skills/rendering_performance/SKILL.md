
---
name: rendering-performance
description: Optimize UI rendering, component updates, layout calculations, large lists, virtualization, and responsiveness across web, mobile, and desktop applications.
---

# Rendering Performance

## Purpose

Build responsive interfaces by minimizing unnecessary rendering, expensive layout calculations, and excessive UI updates.

## When to Use

- Fixing slow or laggy screens.
- Investigating unnecessary component re-renders.
- Optimizing large lists and tables.
- Improving scrolling performance.
- Optimizing complex dashboards.
- Building canvas-based interfaces.
- Reviewing rendering architecture.

## Core Principles

### 1. Understand the Rendering Pipeline

Identify the relevant rendering stages for the framework:

- State or data update.
- Component or widget update.
- Layout calculation.
- Paint or drawing.
- Compositing.
- Display presentation.

Different frameworks implement these stages differently. Use the actual framework's rendering model instead of assuming identical behavior everywhere.

### 2. Avoid Unnecessary Updates

Investigate:
- Frequently changing state.
- Broad state subscriptions.
- Unstable component props.
- Repeated calculations.
- Unnecessary context updates.
- Large component trees.

Use memoization and selective subscriptions only when measurement shows they help.

### 3. Large Lists and Collections

For large datasets:
- Use list virtualization.
- Render visible items incrementally.
- Use stable item identifiers.
- Avoid unnecessary item rebuilding.
- Implement pagination or incremental loading.
- Avoid expensive calculations inside item rendering.

Consider recycling or lazy construction where supported.

### 4. Layout Optimization

Avoid:
- Excessively nested layouts.
- Repeated layout calculations.
- Unnecessary measurement passes.
- Unbounded content rendering.
- Expensive layout properties changing continuously.

Prefer simpler layouts when they provide the same functionality.

### 5. State Update Frequency

Do not update the entire screen for small local changes.

Prefer:
- Localized state.
- Selective subscriptions.
- Batched updates where supported.
- Derived values instead of duplicated state.
- Debouncing for expensive input-driven operations.

### 6. Image and Media Rendering

- Use correctly sized assets.
- Load media lazily.
- Use thumbnails for previews.
- Avoid decoding large assets unnecessarily.
- Release unused media resources.
- Avoid rendering off-screen media without a reason.

### 7. Complex Visual Interfaces

For editors, dashboards, diagrams, and canvas applications:

- Separate document state from view state.
- Avoid redrawing the entire canvas for every small change.
- Use dirty-region or partial updates when supported.
- Separate static and dynamic layers.
- Avoid expensive hit-testing on every pointer event.

## Optimization Workflow

1. Reproduce the performance issue.
2. Identify the affected screen and interaction.
3. Capture a baseline.
4. Profile rendering and update behavior.
5. Identify the actual bottleneck.
6. Apply the smallest effective optimization.
7. Measure again.
8. Validate correctness.
9. Test with realistic data volumes.
10. Record the result.

## Anti-Patterns

- Memoizing everything without evidence.
- Rendering thousands of elements eagerly.
- Keeping unrelated state in one large component.
- Performing expensive calculations during every render.
- Rebuilding entire visual scenes for tiny updates.
- Optimizing before identifying a bottleneck.

## Review Checklist

- [ ] Rendering bottleneck is identified.
- [ ] Unnecessary updates are minimized.
- [ ] Large collections are optimized.
- [ ] Layout complexity is reasonable.
- [ ] State updates are appropriately scoped.
- [ ] Media rendering is efficient.
- [ ] Realistic data volumes are tested.
- [ ] Performance improvements are measured.

## Expected Output

Provide:
1. Rendering bottleneck analysis.
2. Rendering pipeline explanation.
3. Recommended optimizations.
4. Implementation changes.
5. Before-and-after measurements.
6. Regression test scenarios.

## Related Skills

- ui-architecture
- state-management
- ui-component-engineering
- mobile-performance
- desktop-performance
- ui-profiling
