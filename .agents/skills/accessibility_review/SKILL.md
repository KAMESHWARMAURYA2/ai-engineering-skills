
---
name: accessibility-review
description: Design, implement, and review accessible interfaces using semantic structure, keyboard navigation, assistive technology support, contrast, focus management, and inclusive interaction patterns.
---

# Skill: Accessibility Engineering Review

## 1. Purpose

Help the AI agent create interfaces that can be understood and operated by people with different abilities, interaction methods, and assistive technologies.

Accessibility must be considered during design and implementation, not added as a final visual adjustment.

## 2. When to Use This Skill

Use when:
- Creating new UI components.
- Building forms.
- Designing navigation.
- Implementing dialogs and overlays.
- Creating interactive charts.
- Developing mobile applications.
- Reviewing existing interfaces.
- Supporting keyboard navigation.
- Supporting screen readers.
- Evaluating accessibility compliance.

## 3. Scope and Responsibilities

Covers:
- Semantic structure.
- Screen reader support.
- Keyboard navigation.
- Focus management.
- Color contrast.
- Text scaling.
- Accessible forms.
- Accessible notifications.
- Touch targets.
- Motion sensitivity.
- Alternative text.
- Accessibility testing.

Related skills:
- `ui-design-principles`
- `design-system`
- `ux-interaction-design`
- `ui-component-engineering`
- `ui-testing`

## 4. Engineering Principles

### 4.1 Follow the POUR Principles

Accessibility should support:

**Perceivable**
- Information can be perceived through available senses.
- Images have suitable alternatives.
- Text has sufficient contrast.
- Important information is not communicated only through color.

**Operable**
- Interfaces can be operated using supported input methods.
- Keyboard access is available.
- Focus is visible.
- Time-sensitive interactions are considered.

**Understandable**
- Navigation is predictable.
- Labels are meaningful.
- Instructions are clear.
- Errors explain how to recover.

**Robust**
- Semantic structure is correct.
- Assistive technologies can interpret controls.
- Platform accessibility APIs are used appropriately.

### 4.2 Prefer Native Semantics

Use native platform controls and semantic HTML where possible.

Do not replace a standard button, input, or navigation element with a generic container unless there is a compelling reason.

### 4.3 Support Keyboard Navigation

Every important interactive operation should be accessible using supported keyboard controls.

Check:
- Logical tab order.
- Visible focus.
- Keyboard activation.
- Focus restoration.
- Escape behavior where appropriate.

### 4.4 Make Forms Understandable

Every field should have:
- An accessible label.
- Relevant instructions.
- Clear required/optional indication.
- Useful validation messages.
- Programmatically associated errors.

Do not rely on placeholders as the only labels.

### 4.5 Do Not Depend on Color Alone

Combine color with:
- Text.
- Icons.
- Patterns.
- Labels.
- Other meaningful visual cues.

### 4.6 Respect Motion Preferences

Avoid unnecessary movement.

Where supported:
- Respect reduced-motion settings.
- Avoid flashing content.
- Avoid motion that interferes with task completion.
- Provide appropriate alternatives for essential animated information.

## 5. Accessibility Workflow

### Step 1: Identify User Interaction Methods

Consider:
- Keyboard.
- Touch.
- Mouse.
- Screen readers.
- Voice control.
- Switch devices.
- Platform accessibility services.

### Step 2: Inspect Structure

Review:
- Heading hierarchy.
- Semantic elements.
- Navigation landmarks.
- Labels.
- Roles.
- Accessible names.

### Step 3: Review Keyboard Behavior

Test:
- Tab navigation.
- Shift+Tab.
- Enter and Space.
- Arrow keys where appropriate.
- Escape.
- Focus entry and exit.
- Focus restoration.

### Step 4: Review Visual Accessibility

Check:
- Text contrast.
- Non-text contrast.
- Focus indicators.
- Text resizing.
- Zoom.
- Color dependence.
- Motion.

### Step 5: Review Forms and Feedback

Verify:
- Labels are associated.
- Errors are announced.
- Required fields are clear.
- Success and failure messages are understandable.
- Focus moves appropriately after important actions.

### Step 6: Test with Assistive Technologies

Use appropriate platform tools where available.

### Step 7: Document Findings

Prioritize issues according to how severely they prevent or hinder users from completing tasks.

## 6. Accessibility Standards

Use WCAG 2.2 Level AA as a common web accessibility target when appropriate.

Do not claim conformance without adequate evaluation.

Consider:
- Semantic HTML.
- Accessible names.
- Alternative text.
- Keyboard operation.
- Focus visibility.
- Text contrast.
- Non-text contrast.
- Reflow.
- Target size.
- Error identification.
- Consistent navigation.

For mobile and desktop applications, also follow relevant platform accessibility APIs and conventions.

## 7. Component Accessibility Requirements

### Buttons

- Have meaningful accessible names.
- Support keyboard activation.
- Expose disabled state correctly.
- Communicate loading or progress when needed.

### Inputs

- Have associated labels.
- Expose validation state.
- Provide useful error descriptions.
- Support keyboard and assistive technology.

### Dialogs

- Have an accessible title.
- Manage focus when opened.
- Keep keyboard focus within modal content when appropriate.
- Support expected close behavior.
- Restore focus to the invoking element.

### Menus

- Have understandable keyboard behavior.
- Expose expanded and selected states.
- Maintain logical focus movement.

### Images

Provide appropriate alternative text for informative images.

Decorative images should not create unnecessary screen reader output.

## 8. Anti-Patterns

Avoid:
- Clickable generic containers without semantics.
- Missing accessible labels.
- Placeholder-only labels.
- Invisible keyboard focus.
- Incorrect focus order.
- Color-only status indicators.
- Unlabeled icon buttons.
- Inaccessible dialogs.
- Automatically moving content without control.
- Excessive ARIA where native semantics are sufficient.
- Accessibility claims based only on an automated scan.

## 9. Review Checklist

- [ ] Semantic structure is appropriate.
- [ ] Interactive controls have accessible names.
- [ ] Keyboard navigation works.
- [ ] Focus is visible.
- [ ] Focus order is logical.
- [ ] Dialogs manage focus correctly.
- [ ] Text contrast is sufficient.
- [ ] Non-text contrast is considered.
- [ ] Color is not the only communication method.
- [ ] Images have appropriate alternatives.
- [ ] Forms expose labels and errors.
- [ ] Reduced motion is considered.
- [ ] Screen reader behavior is reviewed.
- [ ] Automated and manual testing are performed.

## 10. Expected Output

Provide:
1. Accessibility assessment.
2. Affected screens and components.
3. Findings with severity.
4. Impact on users.
5. Recommended fixes.
6. Keyboard interaction requirements.
7. Screen reader considerations.
8. Testing evidence.
9. Remaining accessibility risks.

## 11. Related Skills

- `ui-design-principles`
- `design-system`
- `responsive-adaptive-design`
- `ux-interaction-design`
- `ui-component-engineering`
- `ui-testing`
- `ui-design-review`
