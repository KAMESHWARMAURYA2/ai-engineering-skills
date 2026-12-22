
---
name: visual-regression-testing
description: Detect unintended visual changes in web, mobile, desktop, and canvas-based applications through screenshot comparison, baseline management, and rendering validation.
---

# Visual Regression Testing

## Purpose

Ensure that changes to application code do not unintentionally break the visual appearance or layout of existing interfaces.

Detect:
- Layout shifts.
- Incorrect spacing.
- Typography changes.
- Missing assets.
- Color changes.
- Responsive layout regressions.
- Component rendering differences.
- Canvas and export mismatches.

## When to Use

Use this skill when:
- Building or modifying UI components.
- Changing design systems or themes.
- Updating CSS or styling.
- Refactoring frontend layouts.
- Modifying responsive behavior.
- Changing canvas rendering.
- Updating platform-specific UI.
- Preparing a release.

## Core Principles

### 1. Establish Reliable Baselines

A baseline represents an approved visual state.

Maintain baselines for:
- Important application screens.
- Critical user workflows.
- Responsive breakpoints.
- Themes.
- Relevant platform configurations.

Baselines must be reviewed and intentionally updated.

### 2. Control the Test Environment

Reduce false positives by controlling:
- Viewport dimensions.
- Browser and rendering engine.
- Device scale factor.
- Fonts.
- Animation state.
- Network-dependent content.
- Test data.
- Application state.
- Locale and timezone.

Use deterministic test fixtures.

### 3. Compare Screenshots Intelligently

Use suitable comparison techniques:
- Pixel-by-pixel comparison.
- Pixel-difference thresholds.
- Structural comparison.
- Region-based comparison.
- Perceptual image comparison.

Choose thresholds based on the application and rendering environment.

Do not hide genuine defects by making thresholds excessively permissive.

### 4. Test Responsive Layouts

Cover relevant:
- Mobile widths.
- Tablet widths.
- Desktop widths.
- Large displays.
- Orientation changes.

Verify that content does not overflow, overlap, or disappear.

### 5. Test Interaction States

Capture important states:
- Default.
- Hover.
- Focus.
- Active.
- Disabled.
- Loading.
- Error.
- Empty.
- Success.
- Expanded and collapsed.

### 6. Test Canvas and Export Rendering

For visual editors, compare:
- Canvas preview.
- Exported image.
- Exported video frames.
- Font rendering.
- Object positioning.
- Layer ordering.
- Transparency.
- Clipping.

Use fixed test projects and assets.

## Workflow

1. Identify critical screens and workflows.
2. Define deterministic test data.
3. Configure viewport and rendering environment.
4. Generate baseline screenshots.
5. Capture screenshots after changes.
6. Compare baseline and current images.
7. Inspect difference images.
8. Identify genuine regressions.
9. Fix the implementation or approve intentional changes.
10. Update baselines only after review.

## Test Quality Standards

- Keep screenshots focused on meaningful UI states.
- Avoid capturing unstable timestamps and random content.
- Use stable selectors and test fixtures.
- Store baselines in version control or a controlled artifact system.
- Make differences easy to inspect in CI.
- Ensure failures identify the affected screen and test.

## Common Anti-Patterns

- Automatically accepting every new screenshot.
- Using one screenshot for all responsive sizes.
- Ignoring font and device scale differences.
- Masking large parts of the interface.
- Using unstable production data.
- Treating every pixel difference as a defect.
- Ignoring canvas export differences.

## Completion Checklist

- [ ] Critical screens have baselines.
- [ ] Test environment is deterministic.
- [ ] Responsive layouts are covered.
- [ ] Important interaction states are covered.
- [ ] Difference images are available.
- [ ] Intentional changes are reviewed.
- [ ] Canvas and export are compared where relevant.
- [ ] CI reports failures clearly.

## Expected Output

Provide:
1. Visual test scope.
2. Baseline strategy.
3. Environment configuration.
4. Screenshot capture strategy.
5. Comparison strategy.
6. Test execution commands.
7. Failure analysis.
8. CI integration guidance.

## Related Skills

- ui-testing
- ui-code-review
- ui-architecture
- responsive-adaptive-design
- visual-editor-engineering
