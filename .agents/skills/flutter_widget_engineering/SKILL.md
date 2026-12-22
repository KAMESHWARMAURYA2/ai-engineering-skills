
---
name: flutter-widget-engineering
description: Build reusable, composable, accessible, and maintainable Flutter widgets and screens. Use when implementing Flutter UI, designing widget APIs, creating design-system components, or refactoring complex widget trees.
---

# Flutter Widget Engineering

## Purpose

Build high-quality Flutter interfaces using well-structured widgets, predictable composition, reusable components, and consistent design-system rules.

## When to Use

- Building new Flutter screens.
- Creating reusable UI components.
- Refactoring large widget trees.
- Implementing responsive layouts.
- Building design-system components.
- Improving widget rebuild behavior.
- Reviewing UI code quality.

## Core Principles

1. Prefer small widgets with clear responsibilities.
2. Use composition instead of unnecessarily deep inheritance.
3. Keep widget configuration explicit.
4. Separate reusable components from feature-specific UI.
5. Keep business logic outside presentation widgets.
6. Use `const` constructors when possible.
7. Avoid premature abstraction.
8. Make accessibility and responsive behavior part of implementation.

## Widget Design Workflow

1. Understand the screen and user interaction requirements.
2. Identify reusable design-system components.
3. Break the screen into logical sections.
4. Define clear widget responsibilities.
5. Decide which values should be passed as parameters.
6. Identify stateful behavior.
7. Implement loading, empty, error, and success states.
8. Validate different screen sizes and accessibility needs.
9. Add widget tests.

## Widget Composition

Prefer composing focused widgets:

```dart
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProfileAppBar(),
      body: const ProfileContent(),
    );
  }
}
```

Avoid placing an entire complex screen inside one enormous `build()` method.

Extract widgets when doing so improves readability, reuse, testability, or rebuild isolation.

## Widget API Design

- Use meaningful parameter names.
- Prefer required parameters for essential configuration.
- Use sensible defaults for optional configuration.
- Support customization through composition where useful.
- Avoid exposing internal implementation details.
- Avoid excessive boolean parameters that create confusing combinations.

For complex components, prefer explicit configuration objects or smaller composable widgets.

## Layout Engineering

Understand and use Flutter's layout model:

- Constraints flow down.
- Sizes flow up.
- Parents position children.

Use layout widgets appropriately:

- `Row` and `Column` for linear layouts.
- `Expanded` and `Flexible` for available-space distribution.
- `Wrap` for content that flows onto additional lines.
- `Stack` for intentional layering.
- `LayoutBuilder` for constraint-aware layouts.
- `CustomScrollView` for complex scrolling compositions.

Avoid hardcoded dimensions when constraints, intrinsic content, or flexible layouts are more appropriate.

## Responsive UI

- Design for small and large screens.
- Consider orientation changes.
- Use available constraints rather than assuming fixed screen dimensions.
- Avoid relying exclusively on device-type labels.
- Test long text, localization, and dynamic content.
- Support keyboard and safe-area insets.

## Design System Integration

Use shared definitions for:

- Colors.
- Typography.
- Spacing.
- Border radii.
- Elevation.
- Component states.
- Icons and assets.

Prefer theme-driven styling over repeating literal values throughout the application.

## Accessibility

- Provide semantic labels for meaningful controls.
- Maintain adequate contrast.
- Support screen readers.
- Ensure interactive elements have usable touch targets.
- Do not communicate state through color alone.
- Preserve logical focus order.
- Support text scaling.

## Rebuild and Rendering Considerations

- Use `const` where possible.
- Keep frequently changing state close to the widgets that need it.
- Avoid expensive computations inside `build()`.
- Use lazy lists for large collections.
- Use stable keys where widget identity matters.
- Avoid rebuilding large subtrees unnecessarily.

Do not optimize blindly. Profile before making complex rendering changes.

## Widget Testing

Test:

- Initial rendering.
- User interactions.
- Conditional content.
- Loading and error states.
- Accessibility semantics where relevant.
- Responsive behavior for important constraints.

## Anti-Patterns

- One widget containing the entire application screen.
- Duplicating the same component across features.
- Excessive nesting without meaningful extraction.
- Hardcoded styling that bypasses the design system.
- Expensive work inside `build()`.
- Using `GlobalKey` everywhere.
- Using `IntrinsicHeight` or `IntrinsicWidth` without understanding their cost.
- Replacing simple widgets with complex abstractions.

## Widget Review Checklist

- [ ] Widget responsibilities are clear.
- [ ] Component APIs are understandable.
- [ ] Shared components are reused appropriately.
- [ ] Layout handles different constraints.
- [ ] Theme and design tokens are used.
- [ ] Accessibility is considered.
- [ ] Rebuild scope is reasonable.
- [ ] Tests cover important interactions.

## Expected Output

When implementing or reviewing Flutter UI, provide:

1. Widget hierarchy.
2. Component responsibilities.
3. Reusable widget candidates.
4. Complete implementation.
5. Responsive and accessibility considerations.
6. Performance considerations.
7. Widget tests where appropriate.

## Related Skills

- `flutter-architecture`
- `flutter-state-management`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ui-component-engineering`
