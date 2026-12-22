
---
name: ui-testing
description: Design and implement reliable UI tests covering components, user interactions, accessibility, navigation, forms, API integration, and end-to-end workflows across web, mobile, and desktop applications.
---

# UI Testing

## Purpose

Verify that the user interface behaves correctly from the user's perspective.

Testing must validate actual behavior rather than implementation details alone.

## When to Use

Use this skill when:
- Creating UI components.
- Implementing user workflows.
- Adding forms and validation.
- Integrating APIs.
- Changing navigation.
- Implementing authentication.
- Building mobile and desktop interfaces.
- Preparing production releases.

## Testing Strategy

### 1. Unit Tests

Test isolated logic:
- Formatting.
- Validation.
- State transitions.
- Calculations.
- Utility functions.
- Reducers and selectors.

Avoid unnecessary testing of framework internals.

### 2. Component Tests

Test individual components:
- Rendering.
- Props.
- User interactions.
- State changes.
- Error states.
- Loading states.
- Accessibility attributes.

Test what users can observe.

### 3. Integration Tests

Verify interactions between:
- Components.
- State management.
- API clients.
- Navigation.
- Authentication.
- Forms and validation.
- Local persistence.

Mock external systems at appropriate boundaries.

### 4. End-to-End Tests

Test complete user journeys.

Examples:
- Sign up and login.
- Create and edit a record.
- Submit a form.
- Upload an image.
- Complete a payment flow.
- Navigate between screens.
- Recover from an API failure.

### 5. Accessibility Tests

Validate:
- Keyboard navigation.
- Focus management.
- Accessible names.
- Semantic structure.
- Contrast.
- Screen reader support.
- Touch target usability.

Automated accessibility tests complement manual testing.

## Test Design Principles

### Test User Behavior

Prefer:
- Accessible roles.
- Labels.
- Visible text.
- User-observable state.

Avoid relying heavily on:
- Internal component state.
- Framework implementation details.
- Fragile CSS selectors.
- Arbitrary DOM structure.

### Cover Important States

Every important feature should consider:
- Initial state.
- Loading state.
- Success state.
- Empty state.
- Validation failure.
- API failure.
- Permission failure.
- Disabled state.

### Make Tests Deterministic

- Control test data.
- Mock network dependencies appropriately.
- Avoid arbitrary sleep statements.
- Wait for observable conditions.
- Isolate tests from each other.
- Clean up temporary resources.

### Test Error Recovery

Verify that the user can recover from:
- Network failures.
- Invalid input.
- Session expiration.
- Upload failures.
- Permission denial.
- Interrupted workflows.

## Workflow

1. Understand the feature and acceptance criteria.
2. Identify critical user journeys.
3. Define test scenarios.
4. Select unit, component, integration, or E2E coverage.
5. Prepare fixtures and dependencies.
6. Implement tests.
7. Run tests locally.
8. Check flaky behavior.
9. Integrate tests into CI.
10. Report uncovered risks.

## Platform Considerations

### Web

Consider browser compatibility, responsive behavior, keyboard access, and browser navigation.

### Mobile

Consider lifecycle events, permissions, gestures, keyboard behavior, and device differences.

### Desktop

Consider window resizing, multiple windows, keyboard shortcuts, native dialogs, and OS integration.

## Common Anti-Patterns

- Testing implementation details instead of behavior.
- Excessive snapshot testing.
- Flaky tests with fixed delays.
- Mocking the entire application.
- Testing only the happy path.
- Ignoring accessibility.
- Writing E2E tests for every small utility.
- Allowing tests to share mutable state.

## Completion Checklist

- [ ] Critical business workflows are tested.
- [ ] Component behavior is tested.
- [ ] Integration boundaries are covered.
- [ ] Error and loading states are tested.
- [ ] Accessibility is checked.
- [ ] Responsive behavior is covered.
- [ ] Tests are deterministic.
- [ ] CI executes the required test suites.

## Expected Output

Provide:
1. Test strategy.
2. Critical user journeys.
3. Test scenarios.
4. Test implementation.
5. Required test tools.
6. Execution commands.
7. Coverage gaps.
8. CI integration guidance.

## Related Skills

- visual-regression-testing
- ui-accessibility
- ui-code-review
- ui-component-engineering
- api-ui-integration
