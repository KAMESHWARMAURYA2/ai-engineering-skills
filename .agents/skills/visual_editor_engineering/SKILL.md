
---
name: visual-editor-engineering
description: Design, implement, and review interactive visual editors involving canvas rendering, layers, objects, text, images, gestures, transformations, timelines, undo/redo, serialization, and export.
---

# Visual Editor Engineering

## Purpose

Build production-quality visual editing applications such as:
- Social media post and story editors.
- Image and poster editors.
- Video and animation editors.
- Presentation and document editors.
- Diagram and whiteboard applications.
- Template-based design applications.

The editor must remain predictable, responsive, accurate, and maintainable as complexity increases.

## When to Use

Use this skill when implementing:
- Canvas-based editors.
- Object selection and manipulation.
- Text, image, shape, and sticker editing.
- Drag, resize, rotate, crop, and transform.
- Layers, grouping, and alignment.
- Zoom, pan, and viewport management.
- Undo/redo and editing history.
- Animation timelines and keyframes.
- Project saving and loading.
- Preview and export functionality.

## Core Engineering Principles

### 1. Separate the Editor Architecture

Keep these responsibilities independent:

- Editor state: Current project and document state.
- Rendering engine: Drawing objects on the canvas.
- Interaction engine: Pointer, touch, keyboard, and gestures.
- Command system: Editing operations and history.
- Asset manager: Images, fonts, videos, and other assets.
- Serialization: Saving and restoring projects.
- Export engine: Generating final output.

Avoid placing all editor logic inside a single component.

### 2. Establish a Coordinate System

Define explicit coordinate spaces:

- Screen coordinates: Actual device pixels.
- Viewport coordinates: Visible editor area.
- Canvas coordinates: Logical document coordinates.
- Object coordinates: Position relative to the document or parent group.

Implement reliable conversions between coordinate spaces.

Account for:
- Zoom.
- Pan.
- Device pixel ratio.
- Rotation.
- Nested groups.
- Canvas scaling.

Never mix coordinate systems implicitly.

### 3. Use a Consistent Object Model

Every editable object should have a predictable model.

Typical properties:
- Unique ID.
- Object type.
- Position.
- Width and height.
- Rotation.
- Scale.
- Opacity.
- Visibility.
- Lock state.
- Z-index or layer order.
- Transformation origin.

Object-specific properties should be modeled separately for text, image, shape, video, and sticker objects.

### 4. Design the Rendering Pipeline

Rendering should be deterministic.

Responsibilities:
- Determine visible objects.
- Resolve object transformations.
- Apply clipping and opacity.
- Render objects in correct layer order.
- Handle selection and editor overlays.
- Avoid unnecessary redraws.

Separate editor-only controls from exported document content.

### 5. Implement Interaction Correctly

Support:
- Selection and deselection.
- Dragging.
- Resizing.
- Rotation.
- Multi-selection.
- Grouping and ungrouping.
- Snapping and alignment.
- Keyboard shortcuts.
- Touch gestures.

Use pointer capture or equivalent mechanisms where appropriate.

Handle cancellation, pointer exit, and interrupted gestures safely.

### 6. Build Undo and Redo

Use a command or transaction-based history model.

Each command should:
- Describe an operation.
- Preserve the information required to reverse it.
- Support redo.
- Avoid unnecessary full-document copies.
- Maintain consistent state.

Group continuous operations such as dragging into a single history entry.

### 7. Support Reliable Serialization

Define a versioned project format.

It should include:
- Document dimensions.
- Background configuration.
- Objects and layers.
- Object properties.
- Asset references.
- Animation information.
- Version metadata.

Support validation, migrations, and graceful handling of unsupported versions.

### 8. Ensure Preview and Export Parity

The exported result should match the editor preview.

Validate:
- Fonts.
- Image positioning.
- Scaling.
- Rotation.
- Clipping.
- Transparency.
- Layer ordering.
- Color handling.
- Animation timing.
- Output dimensions.

Do not allow editor controls or selection borders to appear in exported output.

## Engineering Workflow

1. Identify editor requirements and supported object types.
2. Define the document and object models.
3. Establish coordinate transformations.
4. Design rendering and interaction boundaries.
5. Implement selection and manipulation.
6. Add history and keyboard controls.
7. Add asset management.
8. Implement serialization.
9. Implement preview and export.
10. Profile performance and memory.
11. Add automated interaction and rendering tests.

## Performance Standards

- Avoid rerendering the entire editor for every pointer movement.
- Use spatial indexing when object counts justify it.
- Use caching for expensive rendering operations.
- Release unused image, texture, and GPU resources.
- Avoid unnecessary object cloning.
- Virtualize non-visible timeline or layer items where appropriate.
- Profile before introducing complex optimizations.

## Common Anti-Patterns

- One giant editor component.
- Mixing screen and document coordinates.
- Mutating document state unpredictably.
- Storing selection overlays inside exported content.
- Creating a history snapshot for every pointer event.
- Re-rendering every object for every interaction.
- Duplicating transformation logic.
- Saving temporary UI state as permanent project data.
- Implementing export independently without preview parity tests.

## Completion Checklist

- [ ] Architecture responsibilities are separated.
- [ ] Coordinate systems are explicit.
- [ ] Object models are consistent.
- [ ] Selection and transformations work.
- [ ] Gestures behave correctly.
- [ ] Undo and redo are reliable.
- [ ] Serialization is versioned.
- [ ] Asset lifecycle is managed.
- [ ] Preview and export are consistent.
- [ ] Performance has been measured.
- [ ] Critical editor operations have automated tests.

## Expected Output

Provide:
1. Architecture overview.
2. Document and object models.
3. Rendering strategy.
4. Interaction and gesture strategy.
5. History implementation.
6. Serialization format.
7. Export strategy.
8. Performance considerations.
9. Testing strategy.
10. Risks and trade-offs.

## Related Skills

- ui-architecture
- ui-component-engineering
- ui-performance
- mobile-gestures-interactions
- flutter-custom-paint-canvas
- ui-testing
- visual-regression-testing
