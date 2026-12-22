
---
name: flutter-custom-paint-canvas
description: Engineer interactive Flutter canvases, custom painting, coordinate transformations, drawing tools, layers, selections, gestures, and visual editors. Use for template editors, image editors, whiteboards, drawing applications, and custom graphics.
---

# Flutter Custom Paint and Canvas Engineering

## Purpose

Build interactive, coordinate-aware canvas experiences in Flutter, including drawing tools, image composition, selection, transformations, layers, and visual editors.

## When to Use

- Building an image or video template editor.
- Creating a drawing application or whiteboard.
- Implementing custom graphics using `CustomPainter`.
- Supporting drag, resize, rotate, zoom, and pan.
- Managing canvas layers and object selection.
- Rendering complex scenes.
- Implementing exportable designs.

## Core Concepts

Understand the distinction between:

- Viewport: the visible screen area.
- Canvas: the logical design surface.
- Scene: the collection of visual objects.
- Layer: an independently managed visual element or group.
- Object model: the persistent data describing an element.
- Renderer: the code responsible for drawing objects.
- Transform: translation, scaling, and rotation.
- Hit testing: determining which object receives an interaction.

Do not use screen coordinates as persistent design coordinates.

## Recommended Architecture

Separate the editor into these responsibilities:

```text
editor/
├── domain/
│   ├── models/
│   │   ├── editor_document.dart
│   │   ├── canvas_element.dart
│   │   └── transform_data.dart
│   └── operations/
├── rendering/
│   ├── canvas_renderer.dart
│   ├── element_painter.dart
│   └── render_cache.dart
├── interaction/
│   ├── gesture_controller.dart
│   ├── hit_test_engine.dart
│   └── selection_controller.dart
├── tools/
│   ├── selection_tool.dart
│   ├── text_tool.dart
│   └── drawing_tool.dart
└── presentation/
    ├── editor_screen.dart
    └── editor_toolbar.dart
```

Adapt the structure to the application's complexity.

## Data-Driven Canvas Objects

Represent editable elements as data rather than storing their entire behavior inside widgets.

Example model:

```dart
class CanvasElement {
  final String id;
  final String type;
  final double x;
  final double y;
  final double width;
  final double height;
  final double rotation;
  final int zIndex;

  const CanvasElement({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.rotation = 0,
    this.zIndex = 0,
  });
}
```

Extend the model with type-specific properties, constraints, opacity, visibility, locking, and asset references as needed.

Use stable identifiers for elements. Do not use list positions as persistent object identities.

## Coordinate Systems

Explicitly manage:

1. Screen coordinates.
2. Viewport coordinates.
3. Canvas coordinates.
4. Object-local coordinates.

Use transformation matrices or equivalent well-defined transformations.

A typical interaction pipeline:

1. Receive pointer position.
2. Convert screen position into canvas coordinates.
3. Identify the target object.
4. Convert into object-local coordinates if necessary.
5. Apply the requested operation.
6. Update the model.
7. Render the updated scene.

Use the inverse transformation for hit testing where required.

## Painting

Use `CustomPainter` when custom rendering is appropriate.

- Keep painting logic focused on rendering.
- Reuse `Paint` objects where beneficial.
- Avoid unnecessary allocations inside frequently executed paint methods.
- Respect clipping and canvas boundaries.
- Use repaint notifications or equivalent mechanisms to avoid unnecessary repaints.
- Keep expensive calculations out of paint methods.

Do not use custom painting for ordinary layouts that standard Flutter widgets handle better.

## Gesture Engineering

Support gestures deliberately:

- Tap: select or activate.
- Long press: secondary actions or context menus.
- Drag: move objects.
- Pinch: zoom or multi-touch transform.
- Rotate: rotate selected objects.
- Pan: move the viewport.
- Resize: change object dimensions.

Define gesture ownership and conflict resolution.

For multi-touch interactions, track pointer identities and avoid mixing viewport gestures with object manipulation accidentally.

## Selection and Hit Testing

- Define selection rules.
- Support overlapping objects.
- Determine selection priority using a documented rule.
- Use bounding-box hit testing for simple shapes.
- Use more precise geometry for irregular shapes when needed.
- Provide visible selection handles.
- Account for rotation and transforms.
- Support deselection and multi-selection where required.

## Layers and Z-Ordering

- Maintain a predictable rendering order.
- Separate visual order from object identity.
- Support visibility and locking where required.
- Keep grouping and ungrouping behavior consistent.
- Ensure selection and hit testing respect layer order.

## Editing Operations

Model operations explicitly:

- Add.
- Delete.
- Duplicate.
- Move.
- Resize.
- Rotate.
- Reorder.
- Group.
- Ungroup.
- Undo.
- Redo.

Prefer operations that can be tested independently of rendering.

## Undo and Redo

Use command history, snapshots, or another explicit history model.

- Record meaningful user operations.
- Avoid recording every intermediate pointer movement as a separate undo step.
- Group continuous gestures into one logical operation.
- Define history limits and memory behavior.
- Ensure undo restores the correct document state.

## Serialization and Export

- Keep the document model serializable.
- Store asset references rather than embedding unnecessary large binary data.
- Version the document schema.
- Validate imported documents.
- Make rendering deterministic where possible.
- Ensure preview and export use consistent layout, fonts, transforms, and assets.

## Performance

- Avoid repainting the full scene for every unrelated state change.
- Consider repaint boundaries and cached layers.
- Use image decoding and asset caching appropriately.
- Avoid excessive object allocations during gestures.
- Consider spatial indexing for large scenes.
- Profile on representative lower-end devices.
- Keep UI interaction responsive while export work runs.

## Testing

Test:
- Coordinate conversion.
- Hit testing.
- Transform calculations.
- Gesture behavior.
- Layer ordering.
- Undo and redo.
- Serialization and migration.
- Preview/export consistency.
- Large-scene performance.

## Anti-Patterns

- Treating screen coordinates as document coordinates.
- Putting all editor logic inside a single `CustomPainter`.
- Mixing gesture handling with persistent document models.
- Rebuilding the entire editor for every pointer update.
- Using list indices as element IDs.
- Ignoring rotated hit testing.
- Saving transient screen state as document geometry.
- Implementing undo as a collection of unrelated UI flags.

## Review Checklist

- [ ] Coordinate systems are explicit.
- [ ] Canvas objects are data-driven.
- [ ] Rendering and interaction are separated.
- [ ] Hit testing handles transformations.
- [ ] Gesture ownership is predictable.
- [ ] Layer order is consistent.
- [ ] Undo and redo are reliable.
- [ ] Document serialization is versioned.
- [ ] Preview and export are consistent.
- [ ] Performance is measured.

## Expected Output

Provide:

1. Canvas architecture.
2. Object and document models.
3. Coordinate transformation approach.
4. Rendering strategy.
5. Gesture and hit-testing design.
6. Layer and selection behavior.
7. Undo/redo approach.
8. Serialization and export considerations.
9. Tests and performance risks.

## Related Skills

- `flutter-architecture`
- `flutter-widget-engineering`
- `flutter-animation-performance`
- `visual-editor-engineering`
- `mobile-gestures-interactions`
- `rendering-performance`
