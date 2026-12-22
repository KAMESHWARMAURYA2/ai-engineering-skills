
---
name: mobile-gestures-interactions
description: Design and implement touch-based mobile interactions including tap, long press, swipe, drag, pinch, zoom, rotation, multi-touch, and gesture conflicts.
---

# Mobile Gestures and Interactions

## Purpose

Implement intuitive, predictable, and performant touch interactions on mobile devices.

## When to Use

- Implementing swipe interactions.
- Building drag-and-drop interfaces.
- Creating image or canvas editors.
- Supporting pinch-to-zoom and rotation.
- Implementing bottom sheets and interactive panels.
- Resolving gesture conflicts.
- Building drawing or design applications.

## Gesture Types

### 1. Tap

Used for:
- Selecting an item.
- Opening a screen.
- Activating a button.
- Selecting a canvas object.

Provide immediate visual feedback.

### 2. Long Press

Used for:
- Opening contextual actions.
- Selecting objects.
- Starting drag operations.
- Showing additional options.

Avoid using long press as the only way to access essential functionality.

### 3. Swipe

Used for:
- Navigating between pages.
- Dismissing items.
- Revealing contextual actions.
- Moving through galleries.

Provide clear thresholds and predictable completion behavior.

### 4. Drag and Drop

Used for:
- Reordering items.
- Moving canvas elements.
- Dragging objects between containers.
- Adjusting timeline elements.

Consider:
- Drag start threshold.
- Drag preview.
- Valid drop zones.
- Collision and overlap.
- Cancellation.
- Drop feedback.

### 5. Pinch and Zoom

Used for:
- Image viewers.
- Maps.
- Canvas editors.
- Document viewers.

Support:
- Minimum and maximum zoom.
- Stable zoom center.
- Pan after zoom.
- Reset or fit-to-screen.
- Smooth gesture transitions.

### 6. Rotation

Used for:
- Rotating images.
- Rotating canvas objects.
- Manipulating visual elements.

Define rotation origin and snapping behavior where appropriate.

### 7. Multi-Touch

Handle:
- Multiple simultaneous pointers.
- Pointer tracking.
- Gesture cancellation.
- Touch ownership.
- Platform-specific gesture behavior.

## Core Principles

### Gesture Discoverability

Users should understand which interactions are available.

Provide visible controls or onboarding hints for non-obvious gestures.

### Gesture Conflict Resolution

A screen may support multiple gestures.

Define:
- Gesture priority.
- Parent-child gesture ownership.
- Directional thresholds.
- Gesture cancellation.
- Simultaneous gesture rules.

Do not allow competing recognizers to produce unpredictable behavior.

### Coordinate Systems

For canvas and drag-based interfaces, distinguish:

- Screen coordinates.
- View coordinates.
- Local component coordinates.
- Content coordinates.
- Transformed coordinates.

Apply transformations consistently.

### Feedback

Provide feedback during:
- Gesture recognition.
- Drag start.
- Valid and invalid drop.
- Selection.
- Zoom.
- Rotation.
- Gesture cancellation.

### Accessibility

Do not make critical functionality available only through complex gestures.

Provide accessible alternative controls.

## Engineering Workflow

1. Identify the intended interaction.
2. Define gesture start, update, and end behavior.
3. Identify coordinate systems.
4. Define thresholds and boundaries.
5. Resolve competing gestures.
6. Implement visual feedback.
7. Handle cancellation and interruption.
8. Test with multiple fingers and different devices.
9. Validate performance.
10. Add accessible alternatives.

## Anti-Patterns

- No gesture thresholds.
- Conflicting swipe handlers.
- Unstable zoom centers.
- Incorrect coordinate transformations.
- Dragging without cancellation behavior.
- Gesture-only navigation without alternatives.
- Excessive work on every touch event.

## Review Checklist

- [ ] Gesture purpose is clear.
- [ ] Start and end conditions are defined.
- [ ] Gesture conflicts are handled.
- [ ] Coordinates are transformed correctly.
- [ ] Boundaries and thresholds are defined.
- [ ] Cancellation is supported.
- [ ] Visual feedback is available.
- [ ] Accessibility alternatives exist.
- [ ] Real-device testing is completed.

## Expected Output

Provide:
1. Gesture interaction specification.
2. Gesture lifecycle.
3. Coordinate system explanation.
4. Conflict-resolution strategy.
5. Implementation.
6. Accessibility alternatives.
7. Test scenarios.

## Related Skills

- mobile-ui-engineering
- ux-interaction-design
- ui-animation-motion
- visual-editor-engineering
- mobile-performance
- accessibility-review
