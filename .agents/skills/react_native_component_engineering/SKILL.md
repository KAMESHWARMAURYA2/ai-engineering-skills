
---
name: react-native-component-engineering
description: Build reusable, accessible, responsive, and maintainable React Native components and screens using TypeScript. Use when implementing mobile UI, designing component APIs, creating design systems, or refactoring complex component trees.
---

# React Native Component Engineering

## Purpose

Build high-quality mobile interfaces using reusable components, clear composition, typed component APIs, and consistent design-system rules.

## When to Use

- Implementing mobile screens.
- Creating reusable components.
- Building a mobile design system.
- Refactoring complex components.
- Implementing responsive layouts.
- Improving component rendering behavior.
- Reviewing React Native UI code.

## Core Principles

1. Prefer small components with focused responsibilities.
2. Use composition over unnecessary inheritance.
3. Define explicit TypeScript prop types.
4. Separate reusable UI from feature-specific UI.
5. Keep business logic outside presentation components.
6. Make accessibility part of component design.
7. Use platform-aware behavior where necessary.
8. Avoid abstraction without a clear benefit.

## Component Structure

Example:

```tsx
import React from 'react';
import { Pressable, Text, StyleSheet } from 'react-native';

type PrimaryButtonProps = {
  title: string;
  onPress: () => void;
  disabled?: boolean;
};

export function PrimaryButton({
  title,
  onPress,
  disabled = false,
}: PrimaryButtonProps) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={title}
      disabled={disabled}
      onPress={onPress}
      style={({ pressed }) => [
        styles.button,
        pressed && styles.pressed,
        disabled && styles.disabled,
      ]}
    >
      <Text style={styles.label}>{title}</Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  button: {
    padding: 16,
    borderRadius: 12,
    alignItems: 'center',
  },
  pressed: {
    opacity: 0.8,
  },
  disabled: {
    opacity: 0.5,
  },
  label: {
    fontWeight: '600',
  },
});
```

Adapt visual styling to the actual design system.

## Component API Design

- Use clear names and typed props.
- Make essential properties required.
- Provide sensible optional defaults.
- Use composition for complex customization.
- Avoid large collections of boolean flags.
- Avoid exposing internal state unnecessarily.
- Define predictable disabled and loading behavior.

## Layout Engineering

Use the appropriate React Native primitives:

- `View` for layout containers.
- `Text` for text content.
- `Image` for images.
- `ScrollView` for bounded scrollable content.
- `FlatList` or `SectionList` for large collections.
- `Pressable` for interactive surfaces.
- `SafeAreaView` or the project's selected safe-area library for safe-area handling.

Do not assume web CSS behavior is available in React Native.

Understand Flexbox defaults and platform differences.

## Responsive and Adaptive UI

- Account for different screen dimensions.
- Handle portrait and landscape layouts where required.
- Respect safe areas and system bars.
- Support dynamic text sizing.
- Handle keyboard appearance.
- Test long text and localization.
- Avoid fixed dimensions when flexible constraints are more appropriate.

## Design System Integration

Centralize:
- Color tokens.
- Typography.
- Spacing.
- Border radii.
- Elevation and shadows.
- Component variants.
- Icon definitions.
- Light and dark theme behavior.

Avoid scattering arbitrary style values throughout the application.

## Accessibility

- Provide meaningful accessibility labels.
- Use correct accessibility roles and states.
- Support screen readers.
- Ensure touch targets are usable.
- Preserve logical focus behavior.
- Avoid relying only on color to communicate status.
- Support font scaling.
- Test with platform accessibility tools.

## Rendering and Reconciliation

- Keep component state close to its consumers.
- Avoid unnecessary state and effects.
- Use stable keys for list items.
- Avoid expensive calculations during render.
- Use memoization only when it provides measurable value.
- Keep list rendering efficient.
- Avoid creating complex inline component definitions inside frequently rendered parents.

## Platform Differences

Use `Platform` or platform-specific files when behavior genuinely differs.

Examples:

```text
Button.ios.tsx
Button.android.tsx
```

Do not duplicate entire components when a small platform-specific implementation is sufficient.

## Testing

Test:
- Initial rendering.
- Props and variants.
- User interactions.
- Disabled and loading behavior.
- Accessibility properties.
- Empty and error states.
- Responsive layouts where important.

## Anti-Patterns

- One component rendering an entire complex feature.
- Duplicated UI with slightly different styles.
- Untyped component props.
- Hardcoded design values everywhere.
- Missing accessibility labels.
- Using `ScrollView` for huge data sets without considering memory.
- Overusing `useMemo` and `useCallback`.
- Assuming React Native is identical to browser React.

## Review Checklist

- [ ] Component responsibilities are clear.
- [ ] Props are typed and understandable.
- [ ] Composition is appropriate.
- [ ] Design tokens are used.
- [ ] Accessibility is covered.
- [ ] Platform differences are handled.
- [ ] Rendering behavior is reasonable.
- [ ] Tests cover key interactions.

## Expected Output

Provide:

1. Component hierarchy.
2. Typed component APIs.
3. Reusable component candidates.
4. Implementation.
5. Responsive and accessibility considerations.
6. Rendering considerations.
7. Tests.

## Related Skills

- `react-native-architecture`
- `react-native-state-management`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ui-component-engineering`
