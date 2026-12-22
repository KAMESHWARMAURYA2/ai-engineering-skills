
---
name: desktop-keyboard-accessibility
description: Build keyboard-first desktop workflows with shortcuts, focus management, accessible controls, screen-reader support, and predictable navigation.
---

# Desktop Keyboard and Accessibility

## Purpose

Make desktop applications efficient for keyboard users and accessible to users with different interaction needs.

## When to Use

- Building desktop productivity applications.
- Implementing keyboard shortcuts.
- Creating command palettes.
- Designing accessible menus.
- Managing focus across dialogs and panels.
- Supporting assistive technologies.
- Reviewing desktop accessibility.

## Core Principles

### 1. Keyboard-First Workflows

Important actions should be available without requiring a mouse.

Support:
- Tab navigation.
- Shift + Tab navigation.
- Enter and Space activation.
- Escape to dismiss appropriate UI.
- Arrow-key navigation where expected.
- Platform-standard shortcuts.

### 2. Shortcut Architecture

Define shortcuts centrally.

Consider:
- Shortcut naming.
- Platform differences.
- Modifier keys.
- Scope.
- Conflicts.
- Context-sensitive actions.
- User customization where appropriate.

Do not assign the same shortcut to unrelated actions within the same context.

### 3. Focus Management

Focus must remain predictable.

Handle:
- Initial focus.
- Focus movement.
- Dialog focus trapping where appropriate.
- Focus restoration.
- Focus after navigation.
- Focus after deleting or replacing an element.

Avoid losing focus when UI updates.

### 4. Command Palette

For complex applications, consider a command palette.

It can support:
- Searchable commands.
- Navigation.
- Quick actions.
- Recent commands.
- Keyboard discovery.

Commands must respect authorization and current application context.

### 5. Accessible Components

Provide:
- Accessible names.
- Appropriate roles.
- Keyboard behavior.
- Visible focus indicators.
- Meaningful status announcements.
- Logical reading order.

Do not rely on color or position alone to communicate meaning.

### 6. Screen Reader Support

Use platform-appropriate accessibility APIs.

Ensure:
- Controls have meaningful labels.
- State changes are announced.
- Dialogs are identified correctly.
- Dynamic content is understandable.
- Decorative elements are not unnecessarily announced.

### 7. Shortcut Discoverability

Expose shortcuts through:
- Menu labels.
- Tooltips.
- Help documentation.
- Command palette results.

Do not require users to memorize hidden shortcuts.

## Engineering Workflow

1. Identify common user workflows.
2. Identify keyboard-accessible actions.
3. Define shortcut mappings.
4. Resolve shortcut conflicts.
5. Define focus order.
6. Implement focus restoration.
7. Add accessible names and roles.
8. Test with keyboard only.
9. Test with screen readers.
10. Validate platform-specific behavior.

## Anti-Patterns

- Mouse-only actions.
- Invisible focus indicators.
- Unpredictable tab order.
- Keyboard shortcut conflicts.
- Dialogs that lose focus.
- Screen readers receiving meaningless labels.
- Shortcuts that bypass security or authorization.

## Review Checklist

- [ ] Important actions are keyboard accessible.
- [ ] Shortcuts follow platform conventions.
- [ ] Conflicts are resolved.
- [ ] Focus order is logical.
- [ ] Focus restoration works.
- [ ] Dialogs manage focus correctly.
- [ ] Screen-reader labels are meaningful.
- [ ] Status changes are announced.
- [ ] Keyboard-only testing is completed.

## Expected Output

Provide:
1. Keyboard interaction specification.
2. Shortcut mapping.
3. Focus management strategy.
4. Accessibility implementation.
5. Screen-reader behavior.
6. Platform-specific differences.
7. Test scenarios.

## Related Skills

- desktop-ui-engineering
- desktop-window-management
- accessibility-review
- ui-component-engineering
- ux-interaction-design
