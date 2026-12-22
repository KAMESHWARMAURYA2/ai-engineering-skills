
---
name: react-native-performance
description: Diagnose and optimize React Native application performance, including JavaScript execution, rendering, scrolling, memory, images, startup, animations, and native interactions. Use when profiling or improving mobile application responsiveness.
---

# React Native Performance Engineering

## Purpose

Build fast and responsive React Native applications by measuring bottlenecks and optimizing JavaScript execution, rendering, native integration, and resource usage.

## When to Use

- Slow application startup.
- Laggy screens or scrolling.
- Dropped animation frames.
- High memory consumption.
- Large bundle sizes.
- Slow API-driven interfaces.
- Image-heavy screens.
- Performance reviews before production.

## Core Principles

1. Measure before optimizing.
2. Identify the actual bottleneck.
3. Optimize user-perceived performance.
4. Avoid unnecessary rendering.
5. Keep expensive work away from critical interaction paths.
6. Manage memory and native resources.
7. Test on representative physical devices.
8. Verify every optimization with measurements.

## Performance Areas

### Startup Performance

- Minimize unnecessary initialization.
- Defer noncritical work.
- Review dependency and bundle size.
- Avoid loading every feature eagerly.
- Measure cold and warm startup.
- Optimize font and asset loading.

### JavaScript and Rendering

- Keep render functions lightweight.
- Avoid expensive calculations during render.
- Use stable list keys.
- Avoid unnecessary state updates.
- Apply memoization only when useful.
- Split large components when it improves rendering behavior.

Understand the impact of React reconciliation and the React Native rendering architecture. Do not assume every performance issue is caused by JavaScript.

### List Performance

For large collections:

- Prefer `FlatList` or a suitable virtualized list.
- Provide stable keys.
- Use appropriate item layouts.
- Avoid rendering large off-screen collections.
- Avoid expensive row components.
- Consider pagination and incremental loading.
- Evaluate list-specific alternatives only when measurement justifies them.

### Image Performance

- Use appropriately sized image assets.
- Avoid decoding unnecessarily large images.
- Cache remote assets appropriately.
- Show placeholders while loading.
- Handle failed image requests.
- Release references to unused large assets.
- Consider image format and compression.

### Animation Performance

- Prefer native-driven animation capabilities when supported.
- Evaluate Reanimated for complex interactive motion where appropriate.
- Avoid unnecessary JavaScript work on every animation frame.
- Keep gesture updates responsive.
- Profile animations on lower-end devices.

### Network Performance

- Avoid duplicate requests.
- Cache appropriate responses.
- Use pagination for large data sets.
- Cancel obsolete requests where possible.
- Avoid blocking screens on unrelated API calls.
- Handle slow and unreliable connections.

### Memory Management

- Clean up subscriptions and listeners.
- Clear timers.
- Cancel obsolete operations.
- Avoid retaining large image or media objects.
- Review navigation screen retention.
- Investigate native and JavaScript memory growth.
- Test long-running editor and media workflows.

## Profiling Workflow

1. Reproduce the issue.
2. Identify affected devices and application versions.
3. Use release-like or profile builds.
4. Inspect React Native DevTools and appropriate native profiling tools.
5. Determine whether the issue is JavaScript, rendering, network, or native work.
6. Change one bottleneck at a time.
7. Measure before and after.
8. Add regression checks where possible.

## Tooling

Use relevant tools based on the project setup:

- React Native DevTools.
- Hermes profiling and sampling tools.
- Android Studio Profiler.
- Xcode Instruments.
- React Profiler.
- Flipper where supported by the chosen project configuration.
- Performance monitoring services.

Verify compatibility with the project's React Native version and tooling configuration.

## Performance Budgets

Define measurable budgets for:
- Startup time.
- Screen transition responsiveness.
- Scroll smoothness.
- Image loading.
- Memory usage.
- Bundle size.
- Critical user interactions.

Set thresholds based on product requirements and target devices rather than inventing universal limits.

## Testing

- Profile on lower-end Android devices.
- Test representative iOS devices.
- Test long scrolling sessions.
- Test repeated screen navigation.
- Test large media workflows.
- Test poor network conditions.
- Monitor memory over extended sessions.

## Anti-Patterns

- Optimizing based on assumptions.
- Adding memoization everywhere.
- Rendering huge lists inside `ScrollView`.
- Performing expensive calculations during render.
- Loading original-resolution images for small thumbnails.
- Keeping unnecessary screens and resources alive.
- Running expensive JavaScript during animations.
- Measuring only on high-end devices.

## Review Checklist

- [ ] Startup has been measured.
- [ ] Rendering bottlenecks are understood.
- [ ] Large lists are virtualized.
- [ ] Images are appropriately sized.
- [ ] Animations are responsive.
- [ ] Subscriptions and resources are cleaned up.
- [ ] Network requests are efficient.
- [ ] Lower-end devices are tested.
- [ ] Improvements are supported by measurements.

## Expected Output

Provide:

1. Performance diagnosis.
2. Bottleneck classification.
3. Recommended optimizations.
4. Relevant code changes.
5. Profiling evidence or measurement plan.
6. Device coverage.
7. Regression testing strategy.

## Related Skills

- `react-native-architecture`
- `react-native-component-engineering`
- `react-native-state-management`
- `rendering-performance`
- `animation-performance`
- `asset-optimization`
- `memory-management-ui`
- `mobile-performance`
