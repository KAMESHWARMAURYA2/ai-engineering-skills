
# Visual Editor Development Workflow

## 1. Purpose

This workflow defines the standard engineering process for developing and maintaining visual editor applications.

It applies to applications such as:

- Social media status creators.
- Poster and banner editors.
- Image and graphic design tools.
- Template-based creative applications.
- Presentation editors.
- Video and animation editors.
- Diagram and drawing applications.
- Canvas-based design tools.

The objective is to build a visual editor that is:

- Extensible.
- Performant.
- Responsive.
- Accessible.
- Maintainable.
- Predictable.
- Accurate during rendering and export.
- Capable of supporting complex editing interactions.

The workflow must adapt to the existing technology stack rather than forcing a particular rendering library or framework.

---

## 2. When to Use

Use this workflow when:

- Building a new visual editor.
- Implementing a canvas-based editor.
- Adding or modifying editing tools.
- Implementing layer management.
- Adding text, image, shape, or sticker editing.
- Implementing drag, resize, rotate, or transform operations.
- Implementing undo and redo.
- Adding animations and timelines.
- Building template editing functionality.
- Implementing image or video export.
- Improving canvas rendering performance.
- Refactoring an existing visual editor.

---

## 3. Required Skills

Before implementation, inspect `.agents/skills/` and select the relevant skills.

### Core visual editor skills

- `visual-editor-engineering`
- `ui-architecture`
- `ui-component-engineering`
- `ui-implementation`
- `ux-interaction-design`
- `design-system`

### Interaction and rendering

- `mobile-gestures-interactions`
- `desktop-keyboard-accessibility`
- `rendering-performance`
- `animation-performance`
- `asset-optimization`
- `memory-management-ui`
- `ui-profiling`

### Quality and security

- `visual-regression-testing`
- `ui-testing`
- `ui-code-review`
- `accessibility-review`
- `ui-security-review`
- `performance-review`
- `engineering-review`

### Platform-specific skills

For Flutter:

- `flutter-architecture`
- `flutter-widget-engineering`
- `flutter-custom-paint-canvas`
- `flutter-animation-performance`

For React Native:

- `react-native-architecture`
- `react-native-component-engineering`
- `react-native-performance`
- `react-native-native-modules`

For React Web:

- `react-architecture`
- `react-component-engineering`
- `react-performance`

For desktop:

- `electron-architecture`
- `tauri-architecture`
- `desktop-ui-engineering`
- `desktop-native-integration`

Read only the relevant skills required by the feature.

---

# Phase 1: Project Discovery

## 4. Understand the Existing Editor

Before implementation, inspect the complete existing editor architecture.

Identify:

- Application framework.
- Rendering technology.
- Canvas implementation.
- State management.
- Editor document model.
- Layer management.
- Selection mechanism.
- Transformation system.
- Asset management.
- Template system.
- Serialization format.
- Undo/redo implementation.
- Animation and timeline implementation.
- Export pipeline.
- Existing performance optimizations.
- Testing infrastructure.

Determine whether the application uses:

- HTML Canvas.
- SVG.
- DOM-based rendering.
- WebGL.
- WebGPU.
- Flutter CustomPainter.
- Skia-based rendering.
- Native graphics APIs.
- A third-party canvas library.

Do not replace the existing rendering engine without a documented technical justification.

## 5. Inspect the Existing Editor Structure

Understand the responsibilities of existing modules.

Example conceptual structure:

```text
visual-editor/
|
+-- application/
|   +-- editor-controller/
|   +-- editor-session/
|   +-- commands/
|
+-- canvas/
|   +-- canvas-engine/
|   +-- renderer/
|   +-- viewport/
|   +-- coordinate-system/
|
+-- document/
|   +-- document-model/
|   +-- document-serializer/
|   +-- document-validator/
|
+-- layers/
|   +-- layer-manager/
|   +-- layer-model/
|   +-- layer-order/
|
+-- selection/
|   +-- selection-manager/
|   +-- hit-testing/
|   +-- selection-handles/
|
+-- tools/
|   +-- select-tool/
|   +-- text-tool/
|   +-- image-tool/
|   +-- shape-tool/
|   +-- drawing-tool/
|
+-- transforms/
|   +-- move/
|   +-- resize/
|   +-- rotate/
|   +-- transform-matrix/
|
+-- history/
|   +-- command-manager/
|   +-- undo-redo/
|
+-- assets/
|   +-- image-assets/
|   +-- fonts/
|   +-- stickers/
|
+-- animation/
|   +-- timeline/
|   +-- keyframes/
|   +-- animation-engine/
|
+-- export/
|   +-- export-service/
|   +-- image-export/
|   +-- video-export/
|
+-- testing/
```

This is a conceptual reference, not a mandatory directory structure.

Follow the existing project conventions.

### Expected Output

Document:

1. Current architecture.
2. Existing reusable modules.
3. Rendering pipeline.
4. State ownership.
5. Data flow.
6. Technical limitations.
7. Potential performance risks.

---

# Phase 2: Requirement Analysis

## 6. Define the Editing Feature

Understand the business requirement before implementation.

Identify:

- Feature objective.
- Target users.
- User workflows.
- Supported editing operations.
- Supported object types.
- Required canvas dimensions.
- Platform requirements.
- Persistence requirements.
- Export requirements.
- Performance expectations.

## 7. Identify Supported Editor Objects

Depending on the application, supported object types may include:

| Object | Editing Capabilities |
|---|---|
| Text | Edit, move, resize, rotate, style |
| Image | Crop, move, resize, rotate, flip |
| Shape | Fill, stroke, resize, rotate |
| Sticker | Move, resize, rotate |
| Drawing | Freehand drawing, erase, edit |
| Video | Trim, position, preview |
| Audio | Timeline, duration, playback |
| Group | Group, ungroup, transform |
| Background | Color, image, gradient |

Do not implement unsupported object types without a clear requirement.

## 8. Define Acceptance Criteria

For each feature, define measurable acceptance criteria.

Example: Text editing.

- User can insert a text object.
- User can edit text content.
- User can change font family.
- User can change font size.
- User can change color.
- User can change alignment.
- User can move the object.
- User can resize and rotate it.
- User can undo and redo changes.
- User can save and reopen the document.
- Exported output matches the editor preview.

Also define:

- Empty states.
- Invalid input behavior.
- Loading states.
- Error states.
- Cancellation behavior.
- Edge cases.

---

# Phase 3: Architecture and Document Model

## 9. Design the Editor Document Model

A visual editor should have a well-defined document model.

Avoid treating the rendered canvas as the only source of truth.

The document model should represent:

- Document metadata.
- Canvas dimensions.
- Background configuration.
- Layers.
- Object properties.
- Transformations.
- Asset references.
- Animation data, if supported.

Example conceptual model:

```typescript
interface EditorDocument {
  id: string;
  version: number;
  width: number;
  height: number;
  background: Background;
  layers: EditorLayer[];
  metadata: DocumentMetadata;
}
```

Example layer model:

```typescript
interface EditorLayer {
  id: string;
  type: "text" | "image" | "shape" | "sticker";
  name: string;
  visible: boolean;
  locked: boolean;
  opacity: number;
  transform: Transform;
  content: LayerContent;
}
```

Example transform:

```typescript
interface Transform {
  x: number;
  y: number;
  width: number;
  height: number;
  rotation: number;
  scaleX: number;
  scaleY: number;
}
```

These examples are illustrative. Use the actual types and language of the project.

## 10. Define Object Identity

Every editable object should have a stable unique identifier.

Use stable identifiers for:

- Layers.
- Assets.
- Commands.
- Animation tracks.
- Keyframes.
- Groups.

Do not use array indexes as permanent object identities.

## 11. Define Coordinate Systems

Clearly distinguish:

- Document coordinates.
- Canvas coordinates.
- Viewport coordinates.
- Screen coordinates.
- Device pixel coordinates.

Document coordinates should represent the logical design space.

Viewport transformations should control how the document is displayed.

For example:

```text
Document Coordinates
        |
        v
Canvas Transformation
        |
        v
Viewport Coordinates
        |
        v
Screen Coordinates
```

Account for:

- Zoom.
- Pan.
- Device pixel ratio.
- Canvas scaling.
- Rotation.
- Nested transformations.

Do not mix coordinate systems without explicit conversion functions.

## 12. Define Architecture Boundaries

Separate responsibilities:

### Document Layer

Owns document structure and persistent data.

### Editor Controller

Coordinates editing operations.

### Rendering Layer

Converts document state into visual output.

### Interaction Layer

Handles pointer, touch, keyboard, and gesture events.

### Selection Layer

Manages active selection and object hit testing.

### Command Layer

Represents user actions and supports history.

### Asset Layer

Manages images, fonts, stickers, and other resources.

### Export Layer

Produces final output from document data.

Avoid placing all editor logic inside one large component.

---

# Phase 4: Canvas and Rendering Engine

## 13. Define the Rendering Pipeline

The rendering pipeline should be deterministic and predictable.

Conceptual flow:

```text
Editor Document
      |
      v
Document Validation
      |
      v
Layer Ordering
      |
      v
Transform Calculation
      |
      v
Object Rendering
      |
      v
Canvas Composition
      |
      v
Preview Output
```

Define how the renderer handles:

- Layer order.
- Object transformations.
- Opacity.
- Clipping.
- Text rendering.
- Images.
- Shapes.
- Gradients.
- Shadows.
- Filters.
- Masks.
- Grouping.

Use a shared rendering specification where possible so preview and export behave consistently.

## 14. Rendering Strategy

Choose a rendering approach based on actual requirements.

Consider:

- Canvas 2D for general 2D rendering.
- SVG for vector-oriented editing.
- DOM rendering for rich interactive layouts.
- WebGL or WebGPU for suitable GPU-accelerated workloads.
- Skia or native rendering engines for platform-specific needs.

Evaluate:

- Complexity.
- Performance.
- Text rendering.
- Browser or platform support.
- Export compatibility.
- Accessibility.
- Development and maintenance cost.

Do not introduce GPU rendering simply because it is available.

## 15. Rendering Optimization

Implement optimizations where justified:

- Dirty-region rendering.
- Layer caching.
- Offscreen rendering.
- Asset caching.
- Render batching.
- Viewport culling.
- Thumbnail caching.
- RequestAnimationFrame scheduling.
- Memoization.
- Reduced unnecessary redraws.

Avoid rendering the entire document for every small property change when the architecture supports more targeted updates.

---

# Phase 5: Selection and Interaction

## 16. Selection Management

Implement a dedicated selection system.

Support where required:

- Single selection.
- Multiple selection.
- Selection by clicking.
- Selection by bounding box.
- Selection through layer panel.
- Deselect.
- Select all.
- Locked object behavior.
- Hidden object behavior.

The selection system should not be tightly coupled to the rendering implementation.

## 17. Hit Testing

Hit testing determines which object the user interacts with.

Consider:

- Object bounding boxes.
- Rotated objects.
- Transparent areas.
- Layer ordering.
- Clipping.
- Group transformations.
- Selection handles.

When objects overlap, define predictable selection behavior.

The topmost selectable object should generally receive pointer interaction unless the interaction explicitly targets another object.

## 18. Transform Operations

Implement transformations consistently.

Required operations may include:

- Move.
- Resize.
- Rotate.
- Scale.
- Flip horizontally.
- Flip vertically.
- Align.
- Distribute.
- Snap to grid.
- Snap to guides.

Consider:

- Minimum dimensions.
- Aspect ratio preservation.
- Rotation origin.
- Anchor points.
- Boundary constraints.
- Multi-selection transforms.

Ensure transform calculations remain stable at different zoom levels.

## 19. Interaction Handling

Support appropriate interactions:

- Pointer down.
- Pointer move.
- Pointer up.
- Touch input.
- Mouse wheel.
- Pinch zoom.
- Pan.
- Drag and drop.
- Keyboard shortcuts.

Avoid duplicating gesture handling across unrelated components.

Centralize shared interaction behavior.

---

# Phase 6: Editing Tools

## 20. Tool Architecture

Use a consistent tool interface where multiple tools share common behavior.

Conceptual interface:

```typescript
interface EditorTool {
  activate(): void;
  deactivate(): void;
  pointerDown(event: PointerEvent): void;
  pointerMove(event: PointerEvent): void;
  pointerUp(event: PointerEvent): void;
  cancel(): void;
}
```

Do not force every tool to implement irrelevant methods if the language or framework supports more suitable interfaces.

## 21. Selection Tool

Support:

- Object selection.
- Multi-selection.
- Movement.
- Transform handles.
- Bounding boxes.
- Selection state.

## 22. Text Tool

Support where required:

- Insert text.
- Edit text.
- Font family.
- Font size.
- Font weight.
- Font style.
- Color.
- Alignment.
- Line height.
- Letter spacing.
- Text decoration.
- Text wrapping.
- Text bounds.

Consider font loading and font availability across platforms.

Ensure that the exported text uses the intended fonts and layout.

## 23. Image Tool

Support where required:

- Image insertion.
- Resize.
- Crop.
- Rotate.
- Flip.
- Replace.
- Opacity.
- Image positioning.

Consider:

- Large image handling.
- Unsupported formats.
- Image decoding errors.
- Asset references.
- Cross-origin restrictions in web environments.
- Image compression.

## 24. Shape and Sticker Tools

Support relevant properties:

- Position.
- Dimensions.
- Rotation.
- Fill.
- Stroke.
- Border width.
- Opacity.
- Corner radius.
- Shadow.

Keep object-specific behavior inside appropriate modules.

---

# Phase 7: Layer Management

## 25. Layer Architecture

Implement a layer manager responsible for:

- Adding layers.
- Removing layers.
- Renaming layers.
- Reordering layers.
- Duplicating layers.
- Hiding layers.
- Locking layers.
- Selecting layers.
- Grouping layers.
- Ungrouping layers.

## 26. Layer Ordering

Define one consistent ordering model.

For example:

```text
Top
 |
 +-- Text Layer
 +-- Sticker Layer
 +-- Image Layer
 +-- Background Shape
 |
Bottom
```

Ensure the layer panel and renderer use the same ordering.

## 27. Layer State

Handle:

- Hidden layers.
- Locked layers.
- Selected layers.
- Grouped layers.
- Deleted layers.
- Invalid references.

A hidden layer should not render.

A locked layer should not be modified through normal selection and transformation operations.

---

# Phase 8: Undo and Redo

## 28. Command-Based Editing

Represent meaningful user actions as commands.

Examples:

- Add layer.
- Delete layer.
- Move layer.
- Resize layer.
- Rotate layer.
- Change text.
- Change color.
- Reorder layer.

Conceptual interface:

```typescript
interface EditorCommand {
  execute(): void;
  undo(): void;
}
```

Use an appropriate command or history architecture based on the application's requirements.

## 29. History Management

Implement:

- Undo.
- Redo.
- History ordering.
- History boundaries.
- History limits.
- Command merging where appropriate.

Examples of command merging:

- Continuous movement.
- Repeated property adjustments.
- Dragging an object.
- Text editing sessions.

Avoid creating a separate history entry for every pointer movement.

## 30. History Correctness

Verify:

- Undo restores the exact previous state.
- Redo restores the expected next state.
- New edits after undo invalidate the redo branch appropriately.
- Deleted objects can be restored.
- Asset references remain valid.
- Group and layer relationships are preserved.

Do not mutate historical state unexpectedly.

---

# Phase 9: Template and Asset Management

## 31. Template Architecture

If the editor supports templates, define:

- Template metadata.
- Document dimensions.
- Initial layers.
- Asset references.
- Supported object types.
- Template version.
- Preview image.
- Template compatibility.

Template application should create a valid editable document.

## 32. Asset Management

Manage:

- Images.
- Fonts.
- Stickers.
- Icons.
- Shapes.
- Video.
- Audio.

Consider:

- Asset identity.
- Asset ownership.
- File storage.
- Caching.
- Deduplication.
- Compression.
- Loading states.
- Missing assets.
- Broken references.

Avoid embedding large binary files directly in document JSON unless there is a justified reason.

Prefer stable asset references with a defined lifecycle.

## 33. Asset Validation

Validate:

- File type.
- File size.
- File dimensions.
- Supported encoding.
- Corrupted files.
- Unsupported formats.
- External URLs.
- Access permissions.

Never trust uploaded assets.

---

# Phase 10: Serialization and Persistence

## 34. Document Serialization

Define a stable document format.

The serialized document should preserve:

- Document metadata.
- Canvas dimensions.
- Background.
- Layer order.
- Object properties.
- Transformations.
- Asset references.
- Animation data.
- Version information.

Example:

```json
{
  "id": "document-001",
  "version": 1,
  "width": 1080,
  "height": 1920,
  "layers": [],
  "background": {
    "type": "color",
    "value": "#FFFFFF"
  }
}
```

This is an illustrative format, not a required schema.

## 35. Document Validation

Before loading a document:

- Validate schema.
- Validate document version.
- Validate object types.
- Validate required properties.
- Validate asset references.
- Validate numeric ranges.
- Reject malformed or unsupported structures safely.

Do not execute document content as code.

## 36. Versioning and Migration

Support document format evolution where required.

Define:

- Current document version.
- Supported older versions.
- Migration rules.
- Unsupported version behavior.
- Recovery behavior.

Migrations should preserve user-created content.

## 37. Persistence

Implement:

- Save.
- Save as.
- Auto-save where required.
- Recovery after unexpected shutdown.
- Dirty-state tracking.
- Save conflict handling where applicable.

Avoid excessive persistence operations during high-frequency interactions.

---

# Phase 11: Animation and Timeline

## 38. Timeline Architecture

If animation is supported, define:

- Timeline duration.
- Time units.
- Frame rate.
- Tracks.
- Keyframes.
- Animation properties.
- Playback state.
- Current playhead.
- Interpolation rules.

## 39. Keyframe System

Support relevant properties:

- Position.
- Scale.
- Rotation.
- Opacity.
- Color.
- Text properties.

Define:

- Keyframe insertion.
- Keyframe deletion.
- Keyframe editing.
- Interpolation.
- Timeline navigation.
- Playback.

## 40. Animation Performance

Consider:

- Frame scheduling.
- Animation state isolation.
- Efficient interpolation.
- Layer rendering.
- Asset preloading.
- Memory usage.
- Playback cancellation.

Avoid unnecessary document mutations on every animation frame.

Keep playback state separate from persistent editing history unless the product explicitly requires otherwise.

---

# Phase 12: Preview and Export

## 41. Export Architecture

Export should operate from a validated document representation.

Conceptual pipeline:

```text
Editor Document
      |
      v
Document Validation
      |
      v
Asset Resolution
      |
      v
Export Renderer
      |
      v
Output Encoding
      |
      v
Final File
```

## 42. Image Export

Support relevant formats:

- PNG.
- JPEG.
- WebP.
- SVG, where applicable.

Define:

- Output dimensions.
- Resolution.
- Quality.
- Transparency.
- Color handling.
- Compression.
- File naming.

## 43. Video Export

If video export is supported, define:

- Frame rate.
- Duration.
- Resolution.
- Codec.
- Audio behavior.
- Encoding strategy.
- Progress reporting.
- Cancellation.
- Failure recovery.

Do not block the UI while encoding.

## 44. Preview and Export Consistency

The exported output should match the editor preview as closely as the supported rendering pipeline allows.

Verify:

- Text positioning.
- Font rendering.
- Image cropping.
- Layer order.
- Opacity.
- Rotation.
- Gradients.
- Shadows.
- Clipping.
- Animation timing.

Use shared rendering logic where possible.

Document unavoidable differences.

---

# Phase 13: Performance and Resource Management

## 45. Performance Review

Evaluate:

- Initial editor load.
- Canvas rendering.
- Interaction latency.
- Zoom and pan.
- Layer selection.
- Large document handling.
- Image decoding.
- Font loading.
- Undo/redo.
- Auto-save.
- Export time.

## 46. Resource Management

Handle:

- Image memory.
- Canvas memory.
- GPU resources.
- Event listeners.
- Animation loops.
- Worker lifecycle.
- Object URLs.
- Temporary files.
- Background tasks.

Release resources when documents, tools, or editor sessions are closed.

## 47. Large Document Handling

Consider:

- Virtualized layer lists.
- Lazy asset loading.
- Thumbnail generation.
- Viewport culling.
- Incremental rendering.
- Background processing.
- History memory limits.

Optimize based on measured bottlenecks.

---

# Phase 14: Testing and Quality Assurance

## 48. Unit Testing

Test:

- Document model.
- Transform calculations.
- Coordinate conversions.
- Layer ordering.
- Selection logic.
- Hit testing.
- Commands.
- Undo/redo.
- Serialization.
- Validation.
- Animation interpolation.

## 49. Integration Testing

Test:

- Tool and canvas interaction.
- Layer manager and renderer.
- Document and persistence.
- Asset manager and document.
- History and editing commands.
- Animation and renderer.
- Export and asset resolution.

## 50. UI Testing

Test:

- Tool selection.
- Layer selection.
- Drag and drop.
- Resize.
- Rotate.
- Text editing.
- Keyboard shortcuts.
- Dialogs.
- Save and reopen.
- Export interaction.

## 51. Visual Regression Testing

Capture stable editor states and compare expected output.

Include scenarios such as:

- Text rendering.
- Image cropping.
- Layer ordering.
- Rotation.
- Opacity.
- Gradients.
- Shadows.
- Canvas scaling.
- Exported output.

Control test conditions such as:

- Viewport size.
- Device pixel ratio.
- Font availability.
- Asset availability.
- Animation timing.

Avoid treating every small anti-aliasing difference as a functional defect.

## 52. Edge Case Testing

Test:

- Empty documents.
- Very large documents.
- Missing assets.
- Unsupported images.
- Invalid document JSON.
- Extremely small objects.
- Extremely large objects.
- Rotated objects.
- Overlapping objects.
- Multiple selections.
- Repeated undo/redo.
- Interrupted saves.
- Failed exports.

---

# Phase 15: Accessibility and Usability

## 53. Accessibility

Consider:

- Keyboard navigation.
- Accessible toolbars.
- Meaningful labels.
- Focus management.
- High-contrast states.
- Screen-reader support.
- Alternative ways to perform pointer-based actions.

Canvas-based applications should not rely exclusively on visual canvas content for accessibility.

Where practical, expose an accessible representation of document objects and editor controls.

## 54. Interaction Quality

Verify:

- Clear selected states.
- Predictable drag behavior.
- Visible transform handles.
- Appropriate cursor changes.
- Useful keyboard shortcuts.
- Undo/redo feedback.
- Clear error messages.
- Consistent interaction patterns.

Do not introduce surprising behavior during editing.

---

# Phase 16: Security Review

## 55. Document Security

Validate imported documents.

Protect against:

- Malformed document structures.
- Excessively large documents.
- Invalid numeric values.
- Unsafe external references.
- Unsupported object types.
- Resource exhaustion.

## 56. Asset Security

Review:

- Uploaded files.
- External image URLs.
- SVG content.
- File metadata.
- File type validation.
- File size restrictions.
- Unsafe content execution.

Never execute imported SVG or document content as application code.

## 57. Export Security

Ensure:

- Export paths are validated.
- Temporary files are managed safely.
- Sensitive content is not leaked.
- External assets are handled securely.
- User permissions are respected.

---

# Phase 17: Code Review

## 58. Review the Implementation

Use applicable skills:

- `visual-editor-engineering`
- `ui-architecture`
- `ui-code-review`
- `ui-testing`
- `visual-regression-testing`
- `rendering-performance`
- `animation-performance`
- `memory-management-ui`
- `ui-security-review`
- `accessibility-review`

Review the following areas.

### Architecture

- Are editor responsibilities separated?
- Is the document model independent from rendering?
- Are tools modular?
- Are interfaces well-defined?
- Is state ownership clear?

### Rendering

- Is rendering deterministic?
- Are coordinate transformations correct?
- Are unnecessary redraws avoided?
- Is preview/export consistency maintained?

### Interaction

- Is selection predictable?
- Are transforms accurate?
- Are gestures stable?
- Are keyboard operations supported?

### History

- Is undo/redo correct?
- Are history entries meaningful?
- Are large state snapshots avoided where possible?

### Data

- Is serialization stable?
- Are imported documents validated?
- Are migrations safe?
- Are asset references reliable?

### Performance

- Are expensive operations isolated?
- Are resources released?
- Is large document handling considered?

### Security

- Are imported documents and assets validated?
- Are external resources handled safely?
- Are unsafe execution paths prevented?

Record findings using:

`templates/REVIEW_REPORT.template.md`

---

# Phase 18: Documentation and Final Report

## 59. Update Documentation

Update relevant documentation:

- Editor architecture.
- Document schema.
- Supported object types.
- Tool behavior.
- Coordinate system.
- Rendering pipeline.
- History behavior.
- Asset management.
- Template format.
- Serialization and migration.
- Export formats.
- Keyboard shortcuts.
- Performance considerations.

## 60. Final Implementation Report

Provide:

### Feature Summary

Explain what was implemented.

### Architecture Changes

List new or modified editor modules.

### Editing Capabilities

List supported tools and interactions.

### Document and Persistence

Describe data model and serialization changes.

### Rendering and Export

Describe rendering changes and export behavior.

### Testing

List actual test results.

### Performance

Include measured results when available.

### Security

Summarize relevant security checks.

### Known Limitations

Document unresolved issues and unsupported scenarios.

---

# 61. Definition of Done

A visual editor feature is complete when:

- [ ] Requirements and acceptance criteria are defined.
- [ ] Existing editor architecture is understood.
- [ ] Relevant skills are selected and applied.
- [ ] Feature architecture is documented.
- [ ] Document model changes are defined.
- [ ] Coordinate systems are handled consistently.
- [ ] Rendering behavior is correct.
- [ ] Selection and hit testing work correctly.
- [ ] Transform operations work correctly.
- [ ] Layer management works correctly.
- [ ] Undo/redo behaves predictably.
- [ ] Asset handling is reliable.
- [ ] Serialization and persistence are validated.
- [ ] Preview and export are consistent.
- [ ] Animation works correctly where applicable.
- [ ] Performance has been evaluated.
- [ ] Resources are released appropriately.
- [ ] Accessibility requirements are considered.
- [ ] Security checks are completed.
- [ ] Unit tests pass.
- [ ] Integration tests pass.
- [ ] UI and visual regression tests pass where applicable.
- [ ] Documentation is updated.
- [ ] Known limitations are documented.

---

# 62. Instructions for AI Coding Agents

When executing this workflow:

1. Read the repository's `AGENTS.md`, `CLAUDE.md`, `PROJECT_PROFILE.md`, and applicable project instructions.
2. Inspect the existing editor before changing architecture.
3. Identify the rendering technology and state management approach.
4. Read relevant skills from `.agents/skills/`.
5. Use `templates/FEATURE-PLAN.template.md` to prepare the implementation plan.
6. Define the document model and data flow before implementing complex editing features.
7. Keep document state separate from transient interaction state.
8. Keep rendering logic separate from business and document logic.
9. Use stable identifiers for editable objects.
10. Handle coordinate transformations explicitly.
11. Implement editing operations through well-defined commands or equivalent abstractions.
12. Preserve undo/redo correctness.
13. Validate imported documents and assets.
14. Avoid unnecessary rendering and resource allocation.
15. Ensure preview and export consistency.
16. Write tests for transformations, history, serialization, and interactions.
17. Execute available tests and quality checks.
18. Use `templates/REVIEW_REPORT.template.md` for significant reviews.
19. Update documentation when architecture or document formats change.
20. Provide a complete implementation report.

## Important Rules

- Never treat the rendered canvas as the only source of truth when editable document data is required.
- Never mix coordinate systems without explicit conversion.
- Never use unstable array indexes as permanent layer identifiers.
- Never mutate historical state unexpectedly.
- Never allow imported document data to execute arbitrary code.
- Never ignore asset and resource lifecycle management.
- Never introduce complex rendering optimizations without a measured need.
- Never claim preview/export parity without validating it.
- Never claim tests passed without executing them.
- Always prioritize correctness, predictable interactions, maintainability, and performance.

---

# End of Workflow
