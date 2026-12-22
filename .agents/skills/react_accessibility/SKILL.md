
---
name: react-accessibility
description: Build accessible React web applications using semantic HTML, keyboard navigation, screen-reader support, focus management, accessible forms, and WCAG guidance. Use when implementing or auditing web accessibility.
---

# React Accessibility Engineering

## Purpose

Ensure React applications are usable by people with different abilities, assistive technologies, input methods, and accessibility preferences.

## When to Use

- Building new React components.
- Creating forms and interactive controls.
- Implementing modals and dialogs.
- Designing navigation and menus.
- Building data tables and dashboards.
- Implementing custom widgets.
- Reviewing accessibility before production.
- Conducting accessibility audits.

## Core Principles

1. Prefer semantic HTML over custom elements.
2. Support complete keyboard interaction.
3. Make focus visible and predictable.
4. Provide meaningful screen-reader information.
5. Maintain sufficient color contrast.
6. Do not communicate information through color alone.
7. Support text resizing and zoom.
8. Follow applicable WCAG guidance, targeting WCAG 2.2 AA where appropriate.

## Semantic HTML

Use the correct element for the purpose:

- `button` for actions.
- `a` for navigation.
- `input` for user input.
- `label` for form labels.
- `nav` for navigation regions.
- `main` for primary content.
- `header` and `footer` for structural regions.
- `table` for genuinely tabular information.

Do not use clickable `div` or `span` elements when a native interactive element is appropriate.

## Keyboard Navigation

Support:
- Tab navigation.
- Shift + Tab navigation.
- Enter and Space activation where appropriate.
- Escape to close dismissible dialogs.
- Arrow-key navigation for composite widgets where expected.

Avoid:
- Keyboard traps.
- Unexpected focus jumps.
- Removing focus outlines without replacement.
- Incorrect custom keyboard behavior.

## Focus Management

For dialogs and modal interfaces:

1. Move focus into the dialog when opened.
2. Keep keyboard focus within a modal when appropriate.
3. Support Escape when dismissal is allowed.
4. Restore focus to the invoking control when closed.
5. Ensure the dialog has an accessible name.

For route transitions, decide whether focus should move to the new page heading or main content and implement consistently.

## Forms

- Associate labels with controls.
- Provide clear instructions.
- Identify required fields.
- Describe validation errors.
- Associate errors with their corresponding fields.
- Preserve entered values after validation failures.
- Announce asynchronous submission feedback.
- Avoid relying only on color for invalid fields.

## Screen Reader Support

Use semantic elements first.

Use ARIA when native semantics are insufficient.

Useful attributes include:
- `aria-label`
- `aria-labelledby`
- `aria-describedby`
- `aria-expanded`
- `aria-controls`
- `aria-live`
- `aria-invalid`
- `aria-current`

Avoid redundant or contradictory ARIA attributes.

## Accessible Dynamic Interfaces

For:
- Notifications.
- Validation feedback.
- Loading indicators.
- Dynamic search results.
- Modal dialogs.
- Expandable sections.

Ensure state changes are communicated appropriately to assistive technology.

Use live regions carefully. Avoid announcing every minor update.

## Color and Visual Accessibility

- Maintain adequate text and non-text contrast.
- Provide visible focus indicators.
- Support browser zoom.
- Avoid using color as the only indicator.
- Respect reduced-motion preferences.
- Ensure text remains readable at larger sizes.

## React-Specific Considerations

- Use native semantic elements.
- Avoid invalid HTML nesting.
- Ensure custom components forward appropriate accessibility props.
- Keep focus management predictable.
- Clean up event listeners.
- Ensure conditional rendering does not unexpectedly destroy focus.
- Test portals and dialogs with assistive technologies.

## Testing Strategy

Use a combination of:

### Automated Testing

- axe-core.
- eslint-plugin-jsx-a11y.
- Accessibility checks in component tests.
- Browser-based accessibility scans.

### Manual Testing

- Keyboard-only navigation.
- Screen reader testing.
- Browser zoom.
- High contrast settings.
- Reduced motion.
- Form validation.
- Modal and menu interaction.

Automated tools cannot identify every accessibility issue.

## Anti-Patterns

- Using clickable `div` elements without keyboard support.
- Missing form labels.
- Removing focus indicators.
- Using ARIA to compensate for incorrect HTML.
- Creating inaccessible custom dropdowns.
- Allowing modal focus to escape unexpectedly.
- Announcing excessive live-region updates.
- Assuming an automated accessibility scan proves full compliance.

## Review Checklist

- [ ] Semantic HTML is used.
- [ ] All interactions support keyboards.
- [ ] Focus order is logical.
- [ ] Focus indicators are visible.
- [ ] Forms have accessible labels and errors.
- [ ] Dialogs manage focus correctly.
- [ ] Screen-reader announcements are meaningful.
- [ ] Color contrast is sufficient.
- [ ] Reduced motion is considered.
- [ ] Automated and manual tests are performed.

## Expected Output

Provide:

1. Accessibility issues found.
2. Severity and user impact.
3. Recommended semantic and ARIA changes.
4. Keyboard interaction behavior.
5. Focus-management strategy.
6. Screen-reader considerations.
7. Automated and manual testing plan.
8. WCAG-related considerations.

## Related Skills

- `react-architecture`
- `react-component-engineering`
- `design-system`
- `accessibility-review`
- `responsive-adaptive-design`
- `ui-testing`
