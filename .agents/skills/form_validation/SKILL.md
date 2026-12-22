
---
name: forms-validation
description: Design accessible, reusable, and reliable forms with client-side and server-side validation, submission workflows, and error recovery.
---

# Forms and Validation

## Purpose

Build forms that are easy to use, accessible, maintainable, and reliable.

## When to Use

- Creating registration and login forms.
- Building multi-step forms.
- Implementing complex business workflows.
- Adding validation rules.
- Handling file uploads.
- Reviewing form behavior.

## Core Principles

### 1. Form Structure

Organize fields logically.

Use:

- Clear labels.
- Helpful descriptions.
- Appropriate input types.
- Logical field grouping.
- Consistent actions.

### 2. Validation Layers

Client-side validation:

- Required fields.
- Input format.
- Length limits.
- Basic business rules.

Server-side validation:

- Authoritative business rules.
- Permission checks.
- Data integrity.
- Uniqueness constraints.
- Security validation.

Client-side validation improves usability but never replaces server-side validation.

### 3. Error Handling

Errors should:

- Explain what went wrong.
- Identify the affected field.
- Suggest how to fix it.
- Remain accessible to assistive technology.
- Preserve valid user input.

### 4. Submission Lifecycle

Handle:

- Idle.
- Validating.
- Submitting.
- Success.
- Failure.

Prevent duplicate submissions where necessary.

### 5. Complex Forms

For multi-step forms:

- Define step boundaries.
- Preserve entered values.
- Validate appropriate fields.
- Support previous and next actions.
- Handle incomplete workflows.
- Provide progress feedback.

### 6. Accessibility

- Associate labels with fields.
- Provide accessible error messages.
- Support keyboard navigation.
- Identify required fields.
- Use appropriate semantic elements.
- Avoid communicating errors through color alone.

## Form Engineering Workflow

1. Identify required information.
2. Define field types and constraints.
3. Group fields logically.
4. Define validation rules.
5. Define server error mapping.
6. Implement submission lifecycle.
7. Handle loading and duplicate submission.
8. Preserve input after failure.
9. Add accessibility support.
10. Test edge cases.

## Anti-Patterns

- Placeholder text used as the only label.
- Validation only on the frontend.
- Clearing all inputs after failure.
- Showing vague error messages.
- Ignoring loading states.
- Submitting the same request repeatedly.
- Validating only the happy path.

## Review Checklist

- [ ] Fields have clear labels.
- [ ] Validation rules are defined.
- [ ] Backend validation is respected.
- [ ] Error messages are useful.
- [ ] Input values survive recoverable errors.
- [ ] Duplicate submission is handled.
- [ ] Keyboard accessibility is supported.
- [ ] Multi-step progress is predictable.
- [ ] Edge cases are tested.

## Expected Output

Provide:

1. Form structure.
2. Field definitions.
3. Validation rules.
4. Submission lifecycle.
5. Error mapping.
6. Accessibility behavior.
7. Test scenarios.

## Related Skills

- ui-component-engineering
- state-management
- api-ui-integration
- accessibility-review
- ui-testing
- security-review
