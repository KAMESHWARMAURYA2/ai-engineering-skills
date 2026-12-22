
---
name: design-system
description: Create, implement, document, and maintain reusable design systems with design tokens, typography, colors, components, themes, and interaction states.
---

# Skill: Design System Engineering

## 1. Purpose

Help the AI agent establish a consistent and reusable visual language across an application.

A design system should provide shared foundations for:
- Colors.
- Typography.
- Spacing.
- Layout.
- Components.
- Themes.
- Accessibility.
- Interaction states.

The goal is to avoid inconsistent one-off styling and make application-wide visual changes easier.

## 2. When to Use This Skill

Use when:
- Starting a new application.
- Creating a component library.
- Establishing a visual language.
- Standardizing an existing application.
- Supporting light and dark themes.
- Building reusable UI components.
- Supporting multiple platforms.
- Creating design tokens.
- Maintaining a large application.

## 3. Scope and Responsibilities

Covers:
- Design tokens.
- Color palettes.
- Typography scales.
- Spacing scales.
- Layout tokens.
- Border and radius tokens.
- Elevation.
- Icon conventions.
- Component foundations.
- Themes.
- Semantic variants.
- Component documentation.
- Design system governance.

Related skills:
- `ui-design-principles`
- `ui-component-engineering`
- `responsive-adaptive-design`
- `accessibility-review`
- `ui-architecture`

## 4. Engineering Principles

### 4.1 Define Tokens Before Styling Every Screen

Avoid arbitrary values scattered throughout the application.

Define reusable tokens for:
- Colors.
- Typography.
- Spacing.
- Border radius.
- Elevation.
- Layout dimensions.
- Animation durations where appropriate.

### 4.2 Use Semantic Tokens

Prefer tokens that describe purpose rather than appearance.

Examples:

```text
color.text.primary
color.text.secondary
color.surface.default
color.surface.elevated
color.border.default
color.action.primary
color.status.success
color.status.error
```

Avoid making every component depend directly on raw color values.

### 4.3 Separate Primitive and Semantic Tokens

Primitive tokens define foundational values.

Example:

```text
blue.500
gray.100
spacing.4
radius.2
```

Semantic tokens define intended usage:

```text
text.primary
surface.default
action.primary
border.subtle
```

Components should generally consume semantic tokens.

### 4.4 Components Must Have Consistent Contracts

A reusable component should define:
- Purpose.
- Supported variants.
- Size options.
- Properties.
- States.
- Accessibility behavior.
- Responsive behavior.

Avoid creating many slightly different components for the same purpose.

### 4.5 Support Themes Deliberately

Light and dark themes should use semantic tokens.

Do not simply invert all colors.

Verify:
- Text contrast.
- Borders.
- Elevation.
- Focus indicators.
- Status colors.
- Charts and illustrations.

### 4.6 Build for Reuse Without Over-Generalizing

Create shared components when they represent a stable, repeated pattern.

Do not create a complex design system abstraction for a single trivial element.

## 5. Design System Workflow

### Step 1: Inspect Requirements

Identify:
- Application platforms.
- Brand direction.
- Target users.
- Existing visual conventions.
- Accessibility requirements.
- Theme requirements.

### Step 2: Define Foundations

Create:
- Color palette.
- Semantic color tokens.
- Typography scale.
- Spacing scale.
- Layout conventions.
- Radius and elevation tokens.

### Step 3: Define Component Foundations

Start with:
- Button.
- Text input.
- Select.
- Checkbox.
- Radio.
- Switch.
- Card.
- Dialog.
- Navigation.
- Tooltip.
- Feedback messages.

Select components according to the application's needs.

### Step 4: Define Variants and States

For each component define:
- Default.
- Hover, where supported.
- Focus.
- Pressed.
- Disabled.
- Loading.
- Error.
- Selected.
- Expanded or collapsed, where relevant.

### Step 5: Implement Theme Support

Map semantic tokens to theme-specific values.

### Step 6: Document Components

Document:
- Purpose.
- Properties.
- Variants.
- Usage examples.
- Accessibility requirements.
- Do and don't guidance.

### Step 7: Validate Consistency

Review screens to identify one-off values and duplicated components.

## 6. Component Standards

A component should:
- Have one clear responsibility.
- Expose a small, understandable API.
- Use design tokens.
- Support required states.
- Be accessible.
- Avoid hidden global dependencies.
- Support predictable composition.
- Have tests where appropriate.

## 7. Design Token Organization

An illustrative structure:

```text
design-system/
├── tokens/
│   ├── colors
│   ├── typography
│   ├── spacing
│   ├── radius
│   ├── elevation
│   └── motion
├── themes/
│   ├── light
│   └── dark
├── components/
│   ├── button
│   ├── input
│   ├── card
│   └── dialog
└── documentation/
```

Adapt the structure to the selected framework.

## 8. Design System Governance

When changing tokens or shared components:
- Identify affected screens.
- Evaluate breaking changes.
- Preserve compatibility where practical.
- Update component documentation.
- Review visual regressions.
- Communicate significant changes.

Avoid silently changing a shared component in a way that breaks existing consumers.

## 9. Anti-Patterns

Avoid:
- Hardcoded colors across screens.
- Arbitrary spacing values.
- Duplicate component implementations.
- Components with excessive configuration options.
- Themes based on simple color inversion.
- Inaccessible default components.
- Over-generalized component APIs.
- Design tokens without semantic meaning.
- Updating shared components without regression checks.

## 10. Review Checklist

- [ ] Design foundations are defined.
- [ ] Semantic tokens exist.
- [ ] Components use shared tokens.
- [ ] Component variants are documented.
- [ ] Interaction states are defined.
- [ ] Light and dark themes are tested where required.
- [ ] Contrast is checked.
- [ ] Components are reusable and cohesive.
- [ ] Documentation is current.
- [ ] Shared changes are regression-tested.

## 11. Expected Output

Provide:
1. Design system architecture.
2. Token taxonomy.
3. Color and typography specifications.
4. Component inventory.
5. Theme strategy.
6. Component API recommendations.
7. Implementation structure.
8. Documentation requirements.
9. Consistency and accessibility review.

## 12. Related Skills

- `ui-design-principles`
- `ui-component-engineering`
- `ui-architecture`
- `responsive-adaptive-design`
- `accessibility-review`
- `ui-design-review`
