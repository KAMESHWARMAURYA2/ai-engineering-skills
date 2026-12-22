
---
name: ui-code-review
description: Perform structured code reviews of web, mobile, and desktop UI implementations, focusing on architecture, maintainability, correctness, accessibility, performance, security, and user experience.
---

# UI Code Review

## Purpose

Review UI code to identify correctness issues, architectural weaknesses, maintainability problems, performance bottlenecks, and user-facing defects.

The objective is to improve code quality without introducing unnecessary complexity.

## When to Use

Use this skill when:
- Reviewing pull requests.
- Reviewing newly implemented screens.
- Refactoring UI architecture.
- Evaluating component quality.
- Reviewing state management.
- Reviewing API integration.
- Preparing code for production.

## Review Dimensions

### 1. Architecture

Check:
- Separation of concerns.
- Component boundaries.
- Feature organization.
- Dependency direction.
- Reusability.
- Separation of business and presentation logic.

Avoid unnecessary abstractions.

### 2. Component Engineering

Check:
- Component responsibility.
- Prop design.
- Composition.
- Reusability.
- Naming.
- State ownership.
- Lifecycle behavior.

Components should have clear responsibilities.

### 3. State Management

Check:
- Correct state ownership.
- Derived state.
- State duplication.
- Unnecessary global state.
- Async state transitions.
- Race conditions.
- State synchronization.

### 4. UI Correctness

Check:
- Loading states.
- Empty states.
- Error states.
- Form validation.
- Navigation.
- Responsive behavior.
- User feedback.
- Edge cases.

### 5. Performance

Check:
- Unnecessary rerenders.
- Expensive computations.
- Large lists.
- Memory leaks.
- Asset loading.
- Animation performance.
- Bundle size.

Require evidence before recommending optimization.

### 6. Accessibility

Check:
- Semantic elements.
- Keyboard navigation.
- Screen reader labels.
- Focus handling.
- Color contrast.
- Touch target sizes.
- Motion preferences.

### 7. Security

Check:
- Unsafe rendering.
- Sensitive data exposure.
- Client-side authorization assumptions.
- Unsafe URLs.
- Insecure storage.
- Dependency risks.

Use ui-security-review for a deeper security assessment.

### 8. Testing

Check:
- Unit tests.
- Component tests.
- Integration tests.
- E2E tests.
- Visual regression tests.
- Important edge cases.

## Review Workflow

1. Understand the feature requirement.
2. Inspect the changed files and related implementation.
3. Understand existing project conventions.
4. Trace the user workflow.
5. Review architecture and state ownership.
6. Review correctness and edge cases.
7. Review accessibility and performance.
8. Review security-sensitive areas.
9. Check test coverage.
10. Report only actionable findings.

## Finding Format

For each finding, include:

- Severity: Critical, High, Medium, Low, or Informational.
- File and line reference.
- Problem.
- Why it matters.
- Reproduction or failure scenario.
- Recommended fix.

Prioritize findings by severity and user impact.

## Review Standards

- Focus on actual defects.
- Avoid subjective style preferences.
- Do not report issues already addressed elsewhere.
- Respect existing architecture unless it creates a real problem.
- Avoid speculative performance claims.
- Recommend the smallest reliable fix.
- Separate blockers from optional improvements.

## Common Anti-Patterns

- Rewriting the entire implementation during review.
- Reporting formatting preferences as bugs.
- Suggesting abstractions without a clear benefit.
- Ignoring error states.
- Ignoring accessibility.
- Approving code without understanding data flow.
- Reporting the same underlying defect multiple times.

## Completion Checklist

- [ ] Architecture is understandable.
- [ ] Components have clear responsibilities.
- [ ] State management is appropriate.
- [ ] UI behavior is correct.
- [ ] Error states are handled.
- [ ] Responsive behavior is acceptable.
- [ ] Accessibility is considered.
- [ ] Performance risks are evaluated.
- [ ] Security risks are evaluated.
- [ ] Tests cover important behavior.
- [ ] Findings are actionable and prioritized.

## Expected Output

Provide:
1. Review summary.
2. Critical findings.
3. High-priority findings.
4. Medium and low-priority findings.
5. Positive observations.
6. Missing tests.
7. Recommended changes.
8. Final review status.

## Related Skills

- ui-architecture
- ui-component-engineering
- ui-testing
- visual-regression-testing
- ui-security-review
- rendering-performance
