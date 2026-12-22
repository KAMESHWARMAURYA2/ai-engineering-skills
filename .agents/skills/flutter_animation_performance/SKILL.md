
---
name: flutter-animation-performance
description: Implement smooth Flutter animations, transitions, custom motion, and frame-efficient rendering. Use when creating animated interfaces, editor interactions, complex motion, or diagnosing jank and dropped frames.
---

# Flutter Animation and Performance

## Purpose

Build smooth, responsive Flutter experiences by using appropriate animation APIs, controlling frame work, and measuring rendering performance.

## When to Use

- Implementing screen transitions.
- Animating widgets and interactive components.
- Creating custom animations.
- Animating canvas objects.
- Building timeline-based visual editors.
- Investigating dropped frames or animation stutter.
- Optimizing expensive rendering.

## Animation Selection

Choose the simplest suitable API.

| API | Suitable use |
|---|---|
| AnimatedContainer | Simple property transitions |
| AnimatedOpacity | Opacity changes |
| AnimatedPositioned | Position changes inside Stack |
| AnimatedSwitcher | Switching between child widgets |
| AnimationController | Explicit animation lifecycle and control |
| Tween | Mapping animation progress to values |
| CurvedAnimation | Applying easing curves |
| Hero | Shared-element route transitions |
| CustomPainter | Custom animated graphics |

Avoid manually implementing an animation controller when an implicit animation already satisfies the requirement.

## Animation Workflow

1. Identify what should move or change.
2. Define start and end values.
3. Choose duration and curve.
4. Choose implicit or explicit animation.
5. Define lifecycle ownership.
6. Handle interruption and repeated interactions.
7. Test different device performance conditions.
8. Profile before optimizing.

## Explicit Animation Lifecycle

When using `AnimationController`:

- Create it in an appropriate stateful lifecycle.
- Dispose it when no longer needed.
- Avoid starting animations after disposal.
- Handle route visibility and lifecycle changes where relevant.
- Keep controller ownership clear.
- Avoid creating controllers inside `build()`.

## Motion Design

- Use motion to communicate hierarchy and state changes.
- Keep transitions purposeful.
- Use consistent timing and easing.
- Avoid unnecessary animation on every element.
- Respect reduced-motion accessibility preferences where applicable.
- Ensure animations do not block important user actions.

## Frame Performance

Flutter targets smooth frame delivery, but actual performance depends on device refresh rate and workload.

Investigate:

- UI-thread work.
- Raster-thread work.
- Shader compilation and effects.
- Image decoding.
- Layout and painting complexity.
- Excessive rebuilds.
- Large shadows, clipping, and opacity layers.
- Unnecessary compositing.

Do not assume all jank comes from widget rebuilds.

## Animation and Canvas

For custom editors and drawing applications:

- Separate animation state from persistent document state.
- Avoid serializing transient animation progress unless required.
- Use efficient repaint notifications.
- Avoid unnecessary full-scene redraws.
- Keep pointer interactions responsive during animation.
- Ensure animation and gesture transforms remain consistent.

## Profiling Workflow

1. Reproduce the issue on a representative device.
2. Run in profile mode.
3. Inspect Flutter DevTools performance timelines.
4. Determine whether the bottleneck is UI or raster work.
5. Inspect rebuild and repaint behavior.
6. Identify expensive operations.
7. Optimize one bottleneck at a time.
8. Re-measure to verify improvement.

Never claim performance improvement without measurement.

## Resource Management

- Dispose animation controllers.
- Cancel unnecessary listeners.
- Avoid retaining large image objects indefinitely.
- Release resources when features are no longer active.
- Avoid excessive concurrent animations.

## Testing

Test:
- Animation completion.
- Reversal and interruption.
- Repeated user interactions.
- Disposal behavior.
- Reduced-motion behavior.
- Performance on representative devices.

Use controlled animation time in widget tests where appropriate.

## Anti-Patterns

- Creating animation controllers inside `build()`.
- Forgetting controller disposal.
- Animating every property without a UX reason.
- Performing expensive calculations on every frame.
- Using oversized image assets unnecessarily.
- Optimizing without profiling.
- Blocking the UI isolate with expensive work.
- Ignoring accessibility preferences.

## Review Checklist

- [ ] Animation has a clear purpose.
- [ ] API choice is appropriate.
- [ ] Lifecycle is correctly managed.
- [ ] Interruptions are handled.
- [ ] Frame work is efficient.
- [ ] Heavy work is moved off the UI isolate when appropriate.
- [ ] Accessibility is considered.
- [ ] Performance has been profiled.

## Expected Output

Provide:

1. Animation approach.
2. Relevant Flutter APIs.
3. Lifecycle implementation.
4. Motion and accessibility considerations.
5. Performance risks.
6. Profiling and testing approach.

## Related Skills

- `flutter-widget-engineering`
- `flutter-custom-paint-canvas`
- `animation-performance`
- `rendering-performance`
- `mobile-performance`
