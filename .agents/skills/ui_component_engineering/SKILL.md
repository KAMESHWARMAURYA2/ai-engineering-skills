
---
name: ui-component-engineering
description: Build reusable, composable, accessible, and maintainable UI components with clear APIs, variants, and responsibilities.
---

# UI Component Engineering

## Purpose

Establish engineering standards for building reusable UI components across frontend applications.

## When to Use

- Creating shared UI components.
- Designing component APIs.
- Refactoring large components.
- Building component libraries.
- Implementing design-system components.
- Reviewing component reusability.

## Core Principles

### 1. Single Responsibility

Each component should have a clearly defined purpose.

Avoid components responsible for unrelated UI sections, business workflows, and API operations.

### 2. Composition Over Complexity

Prefer composing smaller components over building components with excessive conditional logic.

Example:

```tsx
<Card>
  <Card.Header>
    <Card.Title>Account Balance</Card.Title>
  </Card.Header>

  <Card.Content>
    <Balance amount={25000} />
  </Card.Content>
</Card>
```

### 3. Component API Design

Component APIs should be:

- Predictable.
- Consistent.
- Easy to understand.
- Type-safe where supported.
- Flexible without unnecessary configuration.

Use explicit props and meaningful names.

### 4. Variants and States

Define supported variants intentionally.

Examples:

- Button: primary, secondary, danger.
- Input: default, focused, disabled, error.
- Card: default, elevated, outlined.

Avoid uncontrolled combinations of boolean props.

### 5. Reusability

Extract a component when:

- The same UI is used in multiple places.
- It represents a meaningful reusable concept.
- It improves consistency.
- It simplifies testing or maintenance.

Do not extract components solely to reduce line count.

### 6. Accessibility

Components must support:

- Keyboard interaction.
- Appropriate semantic roles.
- Accessible names.
- Focus visibility.
- Screen-reader announcements where required.

### 7. Styling

- Follow design-system tokens.
- Avoid arbitrary hardcoded values.
- Avoid leaking styles into unrelated components.
- Support responsive layouts.
- Keep visual variants consistent.

## Engineering Workflow

1. Identify component responsibility.
2. Identify required props and events.
3. Define supported variants.
4. Define loading, error, disabled, and empty states where relevant.
5. Implement semantic markup.
6. Add accessibility behavior.
7. Add unit and interaction tests.
8. Verify responsive behavior.
9. Document usage and limitations.

## Anti-Patterns

- Components with dozens of unrelated props.
- Deeply nested conditional rendering.
- Duplicated components with slightly different styling.
- Business logic embedded in generic components.
- Uncontrolled global styling.
- Components that cannot be tested independently.

## Review Checklist

- [ ] Component has a clear responsibility.
- [ ] Props are understandable.
- [ ] Composition is preferred over excessive configuration.
- [ ] Variants are consistent.
- [ ] Accessibility is implemented.
- [ ] Responsive behavior is considered.
- [ ] Component states are covered.
- [ ] Tests cover important behavior.

## Expected Output

Provide:

1. Component responsibility.
2. Proposed API and props.
3. Composition structure.
4. Implementation.
5. Accessibility requirements.
6. Test scenarios.
7. Usage examples.

## Related Skills

- ui-architecture
- design-system
- ui-implementation
- accessibility-review
- ui-testing
