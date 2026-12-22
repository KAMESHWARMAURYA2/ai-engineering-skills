
---
name: ui-animation-motion
description: Implement purposeful, accessible, and performant UI animations, transitions, micro-interactions, and gesture-driven motion.
---

# UI Animation and Motion

## Purpose

Create motion that improves usability, feedback, continuity, and perceived quality without compromising accessibility or performance.

## When to Use

- Implementing screen transitions.
- Adding micro-interactions.
- Animating components.
- Building gesture-based interactions.
- Creating loading animations.
- Reviewing animation performance.
- Implementing motion in mobile and desktop applications.

## Core Principles

### 1. Purposeful Motion

Every animation should have a reason.

Common purposes:

- Communicate state changes.
- Provide interaction feedback.
- Explain spatial relationships.
- Guide user attention.
- Make transitions understandable.

Avoid decorative motion that distracts users.

### 2. Motion Consistency

Define consistent:

- Duration.
- Easing.
- Direction.
- Transition behavior.
- Motion hierarchy.

Use shared motion tokens where appropriate.

### 3. Performance

Prefer animating properties that the rendering platform can handle efficiently.

For web interfaces, transform and opacity are generally preferable to repeatedly animating layout-affecting properties.

Avoid:

- Expensive layout recalculation.
- Excessive simultaneous animations.
- Unnecessary JavaScript-driven frame updates.
- Animations that block interaction.

### 4. Accessibility

Respect reduced-motion preferences.

Provide an alternative for users who prefer less motion.

Avoid flashing effects and motion that can cause discomfort.

### 5. Lifecycle Management

Handle:

- Animation start.
- Completion.
- Cancellation.
- Component unmount.
- Interrupted transitions.
- Gesture cancellation.

Prevent animation callbacks from updating disposed components.

### 6. Interaction Feedback

Provide appropriate feedback for:

- Press.
- Hover.
- Focus.
- Drag.
- Swipe.
- Selection.
- Success.
- Failure.

Do not make essential information available only through animation.

## Animation Workflow

1. Identify the purpose of motion.
2. Define the triggering interaction.
3. Select the appropriate animation technique.
4. Define duration and easing.
5. Implement lifecycle behavior.
6. Handle interrupted interactions.
7. Support reduced motion.
8. Measure performance.
9. Test on target devices.
10. Verify that the interface remains usable without animation.

## Anti-Patterns

- Animating everything.
- Excessively long transitions.
- Blocking user interaction.
- Ignoring reduced-motion preferences.
- Animating expensive layout properties unnecessarily.
- Running animations after components are removed.
- Using motion as the only way to communicate state.

## Review Checklist

- [ ] Animation has a clear purpose.
- [ ] Motion is consistent.
- [ ] Timing is appropriate.
- [ ] Reduced motion is supported.
- [ ] Animation does not block essential actions.
- [ ] Lifecycle cleanup is handled.
- [ ] Performance is measured.
- [ ] Target devices are tested.

## Expected Output

Provide:

1. Animation purpose.
2. Trigger and interaction behavior.
3. Technique and implementation.
4. Timing and easing.
5. Reduced-motion behavior.
6. Performance considerations.
7. Test scenarios.

## Related Skills

- ui-component-engineering
- ux-interaction-design
- accessibility-review
- rendering-performance
- animation-performance
- mobile-gestures-interactions
