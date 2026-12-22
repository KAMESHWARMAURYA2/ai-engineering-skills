
---
name: react-component-engineering
description: Build reusable, composable, typed, and maintainable React components and pages. Use when implementing UI, designing component APIs, creating design systems, or refactoring complex component trees.
---

# React Component Engineering

## Purpose

Build high-quality React interfaces through focused components, strong TypeScript contracts, reusable composition, and consistent design-system integration.

## When to Use

- Creating new React components.
- Building pages and dashboards.
- Creating reusable UI libraries.
- Refactoring large components.
- Designing component APIs.
- Implementing complex interactive interfaces.
- Reviewing React code quality.

## Core Principles

1. Components should have clear responsibilities.
2. Prefer composition over inheritance.
3. Use explicit and meaningful TypeScript props.
4. Separate presentation from business logic.
5. Keep component state local when possible.
6. Reuse components when it improves consistency.
7. Avoid premature abstraction.
8. Design for accessibility from the beginning.

## Component Design

Example:

```tsx
import type { ReactNode } from "react";

type CardProps = {
  title: string;
  children: ReactNode;
  footer?: ReactNode;
};

export function Card({
  title,
  children,
  footer,
}: CardProps) {
  return (
    <section className="card">
      <h2 className="card__title">{title}</h2>

      <div className="card__content">
        {children}
      </div>

      {footer && (
        <div className="card__footer">
          {footer}
        </div>
      )}
    </section>
  );
}
```

Keep the API small and expressive.

## Component API Design

- Use clear prop names.
- Define required and optional properties.
- Use discriminated unions for mutually exclusive variants.
- Prefer composition for complex customization.
- Avoid excessive boolean props.
- Avoid exposing internal implementation details.
- Define sensible defaults.

Use controlled or uncontrolled component patterns deliberately.

## Composition

Build complex interfaces from smaller components.

Use:
- Composition through children.
- Reusable layouts.
- Feature-specific components.
- Shared design-system primitives.
- Custom hooks for reusable behavior.

Do not create abstractions that merely rename a single HTML element without adding value.

## Hooks Engineering

Custom hooks should:
- Encapsulate reusable behavior.
- Have clear inputs and outputs.
- Respect React's Rules of Hooks.
- Clean up subscriptions and effects.
- Avoid hidden global side effects.
- Be independently testable where practical.

Avoid using effects to calculate values that can be derived during rendering.

## Forms and Controlled Inputs

- Define validation rules.
- Handle submission and errors.
- Avoid unnecessary duplicated form state.
- Provide accessible labels and descriptions.
- Prevent accidental duplicate submissions.
- Preserve useful feedback during asynchronous requests.

## Design System Integration

Centralize:
- Colors.
- Typography.
- Spacing.
- Border radii.
- Shadows.
- Component variants.
- Focus and disabled states.
- Light and dark theme behavior.

Avoid hardcoding arbitrary styles throughout components.

## Responsive UI

- Use flexible layout systems.
- Support different viewport widths.
- Handle long content and localization.
- Avoid fixed dimensions when unnecessary.
- Test mobile, tablet, and desktop layouts.
- Support browser zoom and text scaling.

## Accessibility

- Use semantic HTML.
- Prefer native buttons and links.
- Associate form labels with controls.
- Support keyboard navigation.
- Provide visible focus states.
- Use ARIA only when necessary.
- Preserve logical heading hierarchy.
- Ensure interactive elements are understandable to assistive technology.

## Rendering Considerations

- Keep render functions understandable.
- Use stable keys.
- Avoid unnecessary state updates.
- Avoid expensive calculations during rendering.
- Use memoization only when it provides measurable value.
- Split components when it improves clarity or update isolation.

## Testing

Test:
- Component rendering.
- Props and variants.
- User interactions.
- Conditional rendering.
- Keyboard behavior.
- Accessibility semantics.
- Loading and error states.
- Responsive behavior where relevant.

## Anti-Patterns

- Giant components with unrelated responsibilities.
- Excessive boolean props.
- Duplicated styling and markup.
- Unnecessary effects.
- Missing TypeScript prop definitions.
- Using clickable `div` elements instead of semantic controls.
- Overusing `useMemo` and `useCallback`.
- Creating generic abstractions for one-off use cases.

## Review Checklist

- [ ] Responsibilities are clear.
- [ ] Props are typed.
- [ ] Composition is appropriate.
- [ ] Design tokens are used.
- [ ] Accessibility is covered.
- [ ] Responsive behavior is considered.
- [ ] Effects and hooks are correct.
- [ ] Rendering is reasonable.
- [ ] Tests cover important interactions.

## Expected Output

Provide:

1. Component hierarchy.
2. Typed component APIs.
3. Reusable component candidates.
4. Complete implementation.
5. Responsive and accessibility behavior.
6. Rendering considerations.
7. Tests.

## Related Skills

- `react-architecture`
- `react-state-management`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ui-component-engineering`
