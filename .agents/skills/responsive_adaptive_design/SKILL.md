
---
name: responsive-adaptive-design
description: Design and implement responsive and adaptive interfaces that work across mobile phones, tablets, laptops, desktops, and varying window sizes.
---

# Skill: Responsive and Adaptive Design

## 1. Purpose

Help the AI agent build interfaces that remain usable and visually coherent across different screen sizes, orientations, resolutions, and input methods.

The goal is not simply to shrink a desktop layout for mobile. The layout and interaction model should adapt to the available space and user context.

## 2. When to Use This Skill

Use when:
- Building web applications.
- Designing tablet and mobile layouts.
- Supporting desktop window resizing.
- Creating cross-platform applications.
- Implementing responsive dashboards.
- Designing complex editors.
- Supporting portrait and landscape orientations.
- Reviewing overflow and layout problems.

## 3. Scope and Responsibilities

Covers:
- Responsive layouts.
- Adaptive layouts.
- Breakpoints.
- Fluid sizing.
- Grid and flex layouts.
- Orientation changes.
- Content prioritization.
- Navigation adaptation.
- Touch and pointer input.
- Dynamic text and content.
- Window resizing.
- Safe areas.

Related skills:
- `ui-design-principles`
- `design-system`
- `ui-architecture`
- `mobile-ui-engineering`
- `desktop-ui-engineering`

## 4. Engineering Principles

### 4.1 Design for Available Space

Use the actual available viewport or application window rather than assuming a fixed device size.

Consider:
- Width.
- Height.
- Orientation.
- Window resizing.
- Browser zoom.
- System text scaling.
- Safe areas.

### 4.2 Use Content-Driven Breakpoints

Choose breakpoints when the layout stops working well.

Do not select breakpoints only because they correspond to popular device names.

### 4.3 Adapt Information Hierarchy

On smaller screens:
- Prioritize essential information.
- Reduce unnecessary columns.
- Collapse secondary navigation.
- Reorganize complex forms.
- Use progressive disclosure where appropriate.

Do not simply hide important functionality.

### 4.4 Use Fluid Layouts

Prefer flexible sizing and constraints where appropriate.

Consider:
- Percentages.
- Flexible containers.
- Grid.
- Flexbox.
- Minimum and maximum dimensions.
- Content-driven sizing.

Avoid fixed widths that create overflow.

### 4.5 Respect Input Differences

Desktop users commonly use:
- Mouse.
- Keyboard.
- Trackpad.

Mobile users commonly use:
- Touch.
- Gestures.
- On-screen keyboard.

Do not assume hover exists on touch devices.

### 4.6 Preserve Usability

A responsive interface must retain:
- Readability.
- Accessible controls.
- Clear navigation.
- Appropriate touch targets.
- Useful feedback.
- Logical content order.

## 5. Responsive Design Workflow

### Step 1: Identify Supported Environments

Determine:
- Minimum supported width.
- Maximum expected width.
- Device classes.
- Orientation requirements.
- Input methods.
- Text scaling requirements.

### Step 2: Define the Content Hierarchy

Identify:
- Essential content.
- Secondary content.
- Optional content.
- Primary actions.

### Step 3: Design the Base Layout

Start with a layout that handles content naturally.

Choose appropriate layout systems:
- Grid.
- Flexbox.
- Stacked columns.
- Master-detail.
- Sidebar.
- Bottom navigation.

### Step 4: Identify Layout Failure Points

Test when:
- Text wraps.
- Columns become too narrow.
- Navigation no longer fits.
- Actions become inaccessible.
- Tables overflow.
- Dialogs exceed available height.

### Step 5: Define Adaptive Behavior

For each relevant breakpoint, specify:
- What changes.
- What remains.
- What collapses.
- What reorders.
- What becomes scrollable.
- What navigation pattern changes.

### Step 6: Test Realistic Content

Test:
- Long labels.
- Long names.
- Empty states.
- Large datasets.
- Multiple languages.
- Validation messages.
- Large text settings.

### Step 7: Validate Interaction

Test touch, pointer, keyboard, and orientation behavior where supported.

## 6. Responsive Standards

- Avoid horizontal overflow unless it is intentional.
- Avoid fixed heights for variable content.
- Maintain readable text sizes.
- Use minimum and maximum constraints.
- Keep primary actions accessible.
- Preserve logical content order.
- Support zoom and text scaling.
- Respect safe areas.
- Use scroll containers intentionally.
- Test narrow and wide windows.

## 7. Platform Considerations

### Web

Consider:
- CSS media queries.
- Container queries.
- Fluid typography.
- Responsive images.
- Browser zoom.
- Reflow.
- Scroll behavior.

### Mobile

Consider:
- Touch target sizes.
- Safe areas.
- Keyboard appearance.
- Orientation.
- Gesture conflicts.
- System text scaling.

### Desktop

Consider:
- Resizable windows.
- Minimum window dimensions.
- Multiple display sizes.
- Dense data layouts.
- Keyboard navigation.
- Split panels.

### Tablet

Consider:
- Portrait and landscape.
- Two-pane layouts.
- Adaptive navigation.
- Touch and keyboard combinations.

## 8. Anti-Patterns

Avoid:
- Designing only for one viewport.
- Fixed-width page layouts.
- Excessive breakpoint rules.
- Hiding essential content on mobile.
- Hover-only interactions.
- Uncontrolled horizontal scrolling.
- Fixed heights for dynamic content.
- Tiny touch controls.
- Reordering content in a confusing way.
- Testing only with empty or short content.

## 9. Review Checklist

- [ ] Supported viewports are defined.
- [ ] Layout adapts naturally.
- [ ] Breakpoints solve actual layout problems.
- [ ] No unintended overflow exists.
- [ ] Content hierarchy is preserved.
- [ ] Navigation adapts correctly.
- [ ] Touch and pointer behavior work.
- [ ] Keyboard behavior is supported.
- [ ] Text scaling is considered.
- [ ] Orientation changes are handled.
- [ ] Safe areas are respected.
- [ ] Realistic content has been tested.

## 10. Expected Output

Provide:
1. Supported viewport assumptions.
2. Responsive layout strategy.
3. Breakpoint rationale.
4. Layout behavior by screen range.
5. Navigation adaptation.
6. Interaction considerations.
7. Overflow and readability risks.
8. Testing matrix.

## 11. Related Skills

- `ui-design-principles`
- `design-system`
- `accessibility-review`
- `ui-architecture`
- `mobile-ui-engineering`
- `desktop-ui-engineering`
