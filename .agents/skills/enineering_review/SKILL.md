
---
name: engineering-review
description: Review software implementations for correctness, maintainability, readability, reliability, modularity, and production engineering quality.
---

# Skill: Engineering Review

## 1. Purpose

Evaluate software implementations using practical engineering standards.

The agent should identify correctness issues, design problems, maintainability risks, reliability gaps, and unnecessary complexity.

The goal is to produce software that is understandable, testable, maintainable, and safe to operate.

## 2. When to Use This Skill

Use when:
- Reviewing pull requests.
- Reviewing new features.
- Evaluating existing implementations.
- Preparing code for production.
- Identifying technical debt.
- Investigating recurring defects.
- Improving code quality.

## 3. Scope and Responsibilities

Covers:
- Correctness.
- Readability.
- Maintainability.
- Modularity.
- Error handling.
- Dependency management.
- Logging.
- Testing quality.
- Code organization.
- Production readiness.

This skill is language-independent.

Use technology-specific skills for detailed framework guidance.

## 4. Engineering Principles

### 4.1 Correctness First

Readable code that produces incorrect results is still defective.

Verify:
- Business rules.
- Input validation.
- Boundary conditions.
- State transitions.
- Concurrency behavior.
- Failure scenarios.

### 4.2 Keep Responsibilities Focused

A class, method, module, or component should have a clear responsibility.

Avoid implementations where one method handles validation, database access, business rules, external API calls, and notifications without a good reason.

### 4.3 Prefer Readability

Code is maintained more often than it is written.

Prefer:
- Meaningful names.
- Small cohesive methods.
- Explicit control flow.
- Clear domain terminology.
- Consistent conventions.

Avoid unnecessary cleverness.

### 4.4 Fail Explicitly and Safely

Errors should be handled at the appropriate boundary.

Do not silently swallow exceptions or return misleading success responses.

### 4.5 Avoid Unnecessary Complexity

Do not introduce abstractions, design patterns, dependencies, or frameworks without a meaningful benefit.

### 4.6 Make Behavior Observable

Important business operations should provide useful logs, metrics, and traces without exposing sensitive information.

## 5. Engineering Workflow

### Step 1: Understand the Change

Identify:
- Expected behavior.
- Business requirements.
- Acceptance criteria.
- Existing behavior that must remain unchanged.

### Step 2: Inspect the Implementation

Review:
- Relevant files.
- Call hierarchy.
- Dependencies.
- Data flow.
- Existing tests.
- Error handling.
- Related modules.

### Step 3: Review Correctness

Check:
- Happy paths.
- Invalid inputs.
- Empty and null values.
- Boundary conditions.
- Duplicate requests.
- Concurrent execution.
- Partial failures.

### Step 4: Review Design

Evaluate:
- Responsibility boundaries.
- Coupling.
- Cohesion.
- Abstraction quality.
- Duplication.
- Dependency direction.

### Step 5: Review Operational Quality

Check:
- Logging.
- Metrics.
- Error reporting.
- Configuration.
- Resource cleanup.
- External dependency behavior.

### Step 6: Review Tests

Evaluate:
- Test coverage of important behavior.
- Assertions.
- Edge cases.
- Isolation.
- Determinism.
- Regression protection.

### Step 7: Report Findings

Prioritize findings by severity and impact.

Use:
- Critical: security, data loss, or severe production risk.
- High: major correctness or reliability issue.
- Medium: meaningful maintainability or behavior issue.
- Low: minor improvement.
- Informational: optional suggestion.

Do not report stylistic preferences as defects.

## 6. Engineering Standards

- Follow existing project conventions.
- Use meaningful names.
- Avoid duplicated business logic.
- Keep methods and classes focused.
- Validate untrusted input.
- Handle errors intentionally.
- Avoid hardcoded secrets and environment-specific configuration.
- Use structured logging where supported.
- Add tests for important behavior.
- Avoid unrelated code changes.
- Document non-obvious decisions.

## 7. Decision Making and Trade-offs

Prioritize:
1. Correctness.
2. Security.
3. Reliability.
4. Maintainability.
5. Performance.
6. Simplicity.

Performance optimizations must be supported by evidence or a credible bottleneck.

Do not sacrifice correctness for speculative optimization.

## 8. Anti-Patterns

Avoid:
- God classes.
- Long methods with multiple responsibilities.
- Deeply nested conditionals.
- Catching and ignoring exceptions.
- Duplicated business rules.
- Excessive abstractions.
- Magic numbers and unexplained constants.
- Logging passwords, tokens, or sensitive personal data.
- Tests that only verify implementation details.
- Large unrelated changes.

## 9. Review Checklist

- [ ] Business requirements are satisfied.
- [ ] Implementation is correct.
- [ ] Names and structure are understandable.
- [ ] Responsibilities are focused.
- [ ] Dependencies are appropriate.
- [ ] Error handling is correct.
- [ ] Input validation is present.
- [ ] Sensitive data is protected.
- [ ] Logging is useful and safe.
- [ ] Tests cover important scenarios.
- [ ] No unnecessary complexity is introduced.
- [ ] No unrelated changes are present.

## 10. Expected Output

Provide:
1. Overall assessment.
2. Critical and high-priority findings.
3. Medium- and low-priority findings.
4. File and location references.
5. Explanation of impact.
6. Recommended correction.
7. Positive observations.
8. Validation performed.
9. Remaining risks.

For code review, do not modify files unless the user explicitly requests implementation or fixes.

## 11. Related Skills

- `architecture-review`
- `solid-oop-review`
- `design-pattern-review`
- `java-spring-review`
- `database-review`
- `security-review`
- `test-review`
- `performance-review`
- `refactoring`
