
---
name: ui-implementation
description: Translate UI requirements, mockups, and design specifications into accurate, responsive, production-ready frontend interfaces.
---

# UI Implementation

## Purpose

Implement frontend interfaces that accurately follow product requirements and approved designs.

## When to Use

- Implementing a screen from a design.
- Converting mockups into working UI.
- Building responsive pages.
- Implementing complex screen layouts.
- Matching an existing application's visual language.
- Reviewing UI implementation quality.

## Core Principles

### 1. Understand Before Coding

Before implementation:

- Understand the user journey.
- Identify screen sections.
- Identify reusable components.
- Identify interaction states.
- Identify responsive requirements.
- Understand existing design tokens.

Do not start coding based only on a screenshot when important behavior is unspecified.

### 2. Design Fidelity

Respect:

- Layout dimensions.
- Spacing.
- Typography.
- Colors.
- Borders.
- Shadows.
- Alignment.
- Component states.
- Image proportions.

Use existing design tokens wherever possible.

### 3. Production-Ready States

Consider all relevant states:

- Initial.
- Loading.
- Success.
- Empty.
- Error.
- Disabled.
- Focused.
- Hovered.
- Selected.

Do not implement only the ideal success screen.

### 4. Responsive Implementation

Use content-driven layouts and appropriate breakpoints.

Support the required devices and orientations.

Avoid fixed dimensions where flexible sizing is appropriate.

### 5. Real Content

Use realistic data and text lengths.

Test long labels, missing images, large numbers, and empty values.

### 6. Existing Project Conventions

Before modifying code:

- Inspect the project structure.
- Identify the framework and styling approach.
- Reuse existing components.
- Follow naming conventions.
- Avoid introducing unnecessary dependencies.

## Implementation Workflow

1. Inspect existing application architecture.
2. Understand requirements and design references.
3. Break the screen into sections.
4. Identify reusable components.
5. Map design tokens.
6. Implement structure and layout.
7. Implement interactions.
8. Implement all relevant states.
9. Validate responsive behavior.
10. Compare the implementation against the design.
11. Run tests and quality checks.

## Anti-Patterns

- Randomly choosing spacing and colors.
- Ignoring existing design systems.
- Hardcoding every dimension.
- Using placeholder content in final production screens.
- Ignoring empty and error states.
- Duplicating existing components.
- Replacing working architecture without justification.

## Review Checklist

- [ ] Requirements are understood.
- [ ] Existing conventions are followed.
- [ ] Design fidelity is acceptable.
- [ ] Layout works across required screen sizes.
- [ ] All relevant states are implemented.
- [ ] Interactions work.
- [ ] Accessibility is considered.
- [ ] No unnecessary dependencies were introduced.
- [ ] Tests and build checks pass.

## Expected Output

Provide:

1. Implemented screen or component.
2. Files created or modified.
3. Design decisions.
4. Responsive behavior.
5. Implemented interaction states.
6. Tests and validation results.
7. Known limitations.

## Related Skills

- ui-design-principles
- design-system
- responsive-adaptive-design
- ui-component-engineering
- ui-testing
- visual-regression-testing
