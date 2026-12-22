
---
name: animation-performance
description: Optimize UI animations, frame rendering, GPU and CPU workload, transitions, gestures, and frame consistency across platforms.
---

# Animation Performance

## Purpose

Implement smooth, consistent animations without excessive CPU usage, GPU workload, memory consumption, or dropped frames.

## When to Use

- Animations stutter or lag.
- Implementing complex transitions.
- Building drag and gesture interactions.
- Animating canvas objects.
- Optimizing scrolling and parallax.
- Building video or timeline editors.
- Reviewing animation performance.

## Core Principles

### 1. Understand Frame Budgets

A display running at 60 Hz has approximately 16.67 ms per frame.

A display running at 120 Hz has approximately 8.33 ms per frame.

These are presentation intervals, not guaranteed application execution budgets. Actual usable time depends on the rendering pipeline and platform scheduling.

Avoid work that prevents frames from being presented consistently.

### 2. Separate Animation Work

Distinguish between:
- Animation state updates.
- Layout calculations.
- Painting or drawing.
- Compositing.
- GPU rendering.

Choose the most appropriate animation mechanism for the framework.

### 3. Prefer Efficient Properties

On web interfaces, transform and opacity are generally efficient animation choices.

Avoid continuously animating expensive layout properties when an alternative is possible.

For Flutter, React Native, and native applications, use the platform's optimized animation APIs where appropriate.

### 4. Avoid Expensive Per-Frame Work

Do not perform unnecessary:
- API requests.
- Database operations.
- Large object allocations.
- Complex filtering.
- Full-screen state updates.
- Expensive image decoding.

Keep frame-by-frame work small and predictable.

### 5. Gesture and Animation Coordination

For drag, swipe, zoom, and rotation:

- Process input efficiently.
- Avoid unnecessary state propagation.
- Maintain stable coordinate transformations.
- Handle interrupted gestures.
- Avoid conflicting animation controllers.
- Cancel obsolete animations.

### 6. Animation Lifecycle

Manage:
- Start.
- Update.
- Completion.
- Cancellation.
- Interruption.
- Component unmount.
- Application backgrounding.

Clean up animation resources and callbacks.

### 7. Accessibility

- Respect reduced-motion preferences.
- Avoid excessive movement.
- Provide alternatives for essential animated feedback.
- Do not make critical information dependent on motion.

## Optimization Workflow

1. Reproduce the animation issue.
2. Identify the target device and refresh rate.
3. Measure frame timing.
4. Profile CPU and GPU activity where supported.
5. Identify layout, paint, or compositing bottlenecks.
6. Simplify animation work.
7. Use optimized animation mechanisms.
8. Test interrupted interactions.
9. Measure again on real devices.
10. Validate accessibility.

## Anti-Patterns

- Updating the entire application every frame.
- Running expensive business logic during animation.
- Animating layout unnecessarily.
- Creating animation controllers repeatedly.
- Leaving animations active after component disposal.
- Ignoring high-refresh-rate devices.
- Using motion without a user benefit.

## Review Checklist

- [ ] Frame performance is measured.
- [ ] Appropriate animation APIs are used.
- [ ] Expensive per-frame work is avoided.
- [ ] Gesture interactions remain responsive.
- [ ] Animation lifecycle is managed.
- [ ] CPU and GPU usage are considered.
- [ ] Reduced-motion support exists.
- [ ] Real-device testing is completed.

## Expected Output

Provide:
1. Animation performance diagnosis.
2. Frame timing measurements.
3. CPU/GPU bottleneck analysis.
4. Recommended implementation.
5. Before-and-after measurements.
6. Accessibility considerations.
7. Regression tests.

## Related Skills

- ui-animation-motion
- mobile-gestures-interactions
- rendering-performance
- mobile-performance
- desktop-performance
- ui-profiling
