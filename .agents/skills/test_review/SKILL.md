
---
name: test-review
description: Design, implement, and review unit, integration, API, contract, end-to-end, performance, and regression tests for reliable software.
---

# Skill: Software Testing and Quality Engineering

## 1. Purpose

Help the AI agent build confidence in software correctness through effective, maintainable, and repeatable testing.

The goal is to verify observable behavior, business rules, integration boundaries, and important failure scenarios.

Test quality matters more than maximizing the number of tests.

## 2. When to Use This Skill

Use when:
- Implementing a new feature.
- Fixing a bug.
- Reviewing test coverage.
- Refactoring existing code.
- Designing test architecture.
- Integrating external services.
- Validating API behavior.
- Preparing for production.
- Investigating flaky tests.
- Protecting critical business workflows.

## 3. Scope and Responsibilities

### Unit testing
- Business logic.
- Domain rules.
- Utility behavior.
- Edge cases.

### Integration testing
- Database integration.
- Spring application context.
- Message brokers.
- External integration boundaries.

### API testing
- HTTP status.
- Request validation.
- Response contracts.
- Authorization.
- Error behavior.

### End-to-end testing
- Complete business workflows.
- User journeys.
- Cross-service behavior.

### Quality testing
- Regression.
- Contract testing.
- Load and performance testing.
- Reliability testing.
- Test automation.

## 4. Engineering Principles

### 4.1 Test Behavior, Not Implementation Details

Tests should verify what a component promises to do.

Avoid tightly coupling tests to private method names, internal field structures, or incidental implementation choices.

### 4.2 Follow the Testing Pyramid

A typical strategy:

```text
          E2E
        /     \
      API / Integration
     /             \
          Unit
```

Use:
- Many focused unit tests.
- A suitable number of integration and API tests.
- A smaller number of high-value end-to-end tests.

The exact distribution depends on application architecture and risk.

### 4.3 Cover Important Failure Scenarios

Test:
- Invalid input.
- Missing data.
- Duplicate requests.
- Dependency failures.
- Concurrent operations.
- Partial failures.
- Boundary conditions.

### 4.4 Keep Tests Deterministic

Tests should not depend on:
- Uncontrolled external services.
- Random timing.
- Shared mutable state.
- Unmanaged system clocks.
- Execution order.

Use controlled test data and appropriate isolation.

### 4.5 Test Business Invariants

Critical business rules should be explicitly verified.

For example, a payment workflow should not create duplicate successful payment records for the same idempotent operation.

## 5. Testing Workflow

### Step 1: Understand Expected Behavior

Identify:
- Requirements.
- Acceptance criteria.
- Business invariants.
- Important edge cases.

### Step 2: Identify Test Boundaries

Determine which parts need:
- Unit tests.
- Integration tests.
- API tests.
- Contract tests.
- End-to-end tests.

### Step 3: Design Test Cases

Include:
- Happy paths.
- Validation failures.
- Boundary values.
- Dependency failures.
- Concurrency.
- Regression scenarios.

### Step 4: Implement Tests

Follow project conventions and use appropriate test frameworks.

### Step 5: Execute Tests

Run targeted tests first, then relevant broader test suites.

### Step 6: Diagnose Failures

Distinguish:
- Actual implementation defects.
- Incorrect expectations.
- Test data problems.
- Environment problems.
- Flaky test behavior.

Never weaken a valid assertion just to make a test pass.

### Step 7: Report Coverage and Risks

Describe what was tested and what remains unverified.

## 6. Java and Spring Boot Testing Standards

Use appropriate tools already established in the project.

Common choices include:
- JUnit 5.
- Mockito.
- AssertJ.
- Spring Boot Test.
- MockMvc.
- WebTestClient.
- Testcontainers.

### Unit Tests

Test business behavior without starting unnecessary infrastructure.

### Service Tests

Mock external collaborators where isolation is appropriate.

### Repository Tests

Verify queries, persistence mappings, constraints, and transaction behavior against a suitable test database.

### Controller Tests

Verify:
- Request validation.
- HTTP status codes.
- Response contracts.
- Exception mapping.
- Security behavior.

### Integration Tests

Use realistic integration boundaries when correctness depends on actual framework or database behavior.

Avoid mocking every component in tests intended to validate integration.

## 7. Test Data and Isolation

- Keep test data understandable.
- Use unique identifiers where appropriate.
- Avoid order-dependent tests.
- Clean up resources.
- Avoid shared mutable fixtures.
- Control time where relevant.
- Avoid relying on production data.
- Keep test environments isolated.

## 8. Mocking Guidelines

Mock external or expensive dependencies when the test needs isolation.

Do not mock the class or behavior being tested.

Prefer real implementations for simple value objects and deterministic business logic.

Avoid excessive mocking that makes tests verify mock interactions rather than actual outcomes.

## 9. Critical Workflow Testing

For payment, wallet, order, and similar workflows, consider:

- Duplicate requests.
- Idempotency.
- Concurrent updates.
- Timeout after external submission.
- Duplicate webhook events.
- Out-of-order events.
- Provider failure.
- Database rollback.
- Reconciliation.
- Invalid state transitions.

Test the complete state transition behavior, not just individual method outputs.

## 10. Anti-Patterns

Avoid:
- Tests with no meaningful assertions.
- Tests that only verify mocks were called.
- Excessive mocking.
- Flaky time-dependent tests.
- Tests that depend on execution order.
- Ignoring failing tests.
- Skipping tests without documenting why.
- Using production credentials.
- Reusing mutable test data across tests.
- Treating code coverage as proof of correctness.
- Testing only happy paths.

## 11. Review Checklist

- [ ] Requirements are translated into test cases.
- [ ] Happy paths are covered.
- [ ] Validation failures are covered.
- [ ] Edge cases are covered.
- [ ] Important business invariants are tested.
- [ ] Dependency failures are considered.
- [ ] Concurrency risks are tested where relevant.
- [ ] Test data is isolated.
- [ ] Tests are deterministic.
- [ ] Assertions verify meaningful behavior.
- [ ] Regression tests are added for fixed defects.
- [ ] Relevant tests have been executed.

## 12. Expected Output

Provide:
1. Testing scope.
2. Test strategy.
3. Test scenarios.
4. Test implementation.
5. Test execution results.
6. Failed tests and diagnosis.
7. Uncovered scenarios.
8. Remaining quality risks.

Clearly distinguish tests written from tests actually executed.

## 13. Related Skills

- `java-spring-review`
- `api-design-review`
- `database-review`
- `security-review`
- `performance-review`
- `engineering-review`
