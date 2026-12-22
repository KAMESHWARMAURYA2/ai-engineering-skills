
---
name: backend-code-review
description: Perform comprehensive backend code reviews covering architecture, business logic, API contracts, database access, concurrency, security, performance, reliability, and test quality, with particular attention to Java and Spring Boot services.
---

# Backend Code Review

## Purpose

Review backend implementations for correctness, reliability, security, scalability, maintainability, and production readiness.

The review must consider the complete request lifecycle, from API entry point to persistence and external integrations.

## When to Use

Use this skill when:
- Reviewing backend pull requests.
- Implementing new APIs.
- Modifying business logic.
- Creating microservices.
- Changing database operations.
- Integrating payment gateways.
- Implementing asynchronous processing.
- Refactoring existing services.
- Preparing production deployments.

## Review Dimensions

### 1. Architecture and Design

Check:
- Separation of concerns.
- Layer boundaries.
- Dependency direction.
- Domain responsibilities.
- Service boundaries.
- Reusability.
- Appropriate abstraction.
- SOLID and KISS principles.

For Spring Boot applications, inspect controller, service, repository, and domain responsibilities.

Do not introduce layers or patterns without a meaningful requirement.

### 2. Business Logic Correctness

Verify:
- Business requirements.
- Validation rules.
- State transitions.
- Boundary conditions.
- Null handling.
- Duplicate operations.
- Partial failures.
- Time and date handling.
- Monetary calculations.

Pay special attention to financial and payment-related operations.

### 3. API Design

Check:
- HTTP methods and status codes.
- Request and response contracts.
- Validation.
- Pagination and filtering.
- Error response consistency.
- Versioning.
- Idempotency.
- Backward compatibility.
- API documentation.

Do not expose internal database entities directly without a deliberate API contract.

### 4. Database and Transactions

Review:
- Schema design.
- Indexes.
- Query efficiency.
- N+1 queries.
- Transaction boundaries.
- Isolation levels.
- Locking.
- Deadlocks.
- Connection management.
- Data consistency.

Check whether transactions cover the complete business operation.

Avoid holding database transactions open during slow external network calls.

### 5. Concurrency and Distributed Systems

Check:
- Race conditions.
- Concurrent updates.
- Duplicate event processing.
- Idempotency.
- Distributed locks.
- Retry behavior.
- Message ordering.
- Eventual consistency.
- Timeout handling.
- Circuit breakers.

For scheduled jobs and event consumers, verify safe repeated execution.

### 6. Security

Review:
- Authentication.
- Authorization.
- Input validation.
- SQL injection.
- Sensitive information exposure.
- Secret management.
- Insecure deserialization.
- SSRF.
- Dependency vulnerabilities.
- Audit logging.

Verify authorization at the backend, not only in the UI.

### 7. Performance and Scalability

Check:
- Query patterns.
- Database connection usage.
- Caching strategy.
- Thread and executor usage.
- Memory allocation.
- Blocking operations.
- API latency.
- Pagination.
- Batch processing.
- Resource limits.

Do not recommend caching without evaluating consistency and invalidation.

### 8. External Integrations

Review:
- Connection and read timeouts.
- Retry policies.
- Circuit breakers.
- Fallback behavior.
- Response validation.
- Authentication.
- Rate limits.
- Duplicate requests.
- Failure handling.

For payment gateways, specifically review:
- Idempotency.
- Webhook signature verification.
- Duplicate webhook delivery.
- Payment state transitions.
- Reconciliation.
- Timeout and uncertain outcomes.
- Auditability.

### 9. Reliability and Observability

Check:
- Structured logging.
- Metrics.
- Distributed tracing.
- Health checks.
- Alerting.
- Failure visibility.
- Correlation IDs.
- Operational recovery.

Never log credentials, payment secrets, or unnecessary personal data.

### 10. Testing

Review:
- Unit tests.
- Integration tests.
- Repository tests.
- API tests.
- Contract tests.
- Concurrency tests.
- Failure-path tests.
- Idempotency tests.

Tests must cover important business rules and failure scenarios, not just happy paths.

## Java and Spring Boot Standards

When reviewing Java code, check:

- Correct exception handling.
- Appropriate access modifiers.
- Immutable objects where useful.
- Null-safety.
- Resource management.
- Stream usage and readability.
- Thread-safety.
- Collection selection.
- Appropriate DTO boundaries.
- Dependency injection.
- Transaction annotations.
- JPA fetch strategies.
- Entity lifecycle behavior.
- Spring configuration.
- Bean scope.
- Configuration and secret management.

Check whether `@Transactional` is applied at the correct boundary and whether proxy behavior, propagation, and rollback rules are understood.

Avoid:
- Business logic in controllers.
- Excessive static utility methods.
- Catching and suppressing exceptions.
- Broad transactions.
- Unnecessary eager fetching.
- Returning JPA entities directly.
- Hidden side effects in getters or setters.

## Review Workflow

1. Understand the business requirement.
2. Identify changed APIs and affected services.
3. Trace request-to-database execution.
4. Validate business rules and state transitions.
5. Inspect transaction and concurrency behavior.
6. Review database queries.
7. Inspect external integrations.
8. Review security boundaries.
9. Evaluate observability and failure recovery.
10. Inspect automated tests.
11. Report prioritized findings.

## Severity Classification

- Critical: Severe correctness, security, or data-integrity issue.
- High: Significant production risk or major business-flow failure.
- Medium: Meaningful defect under specific conditions.
- Low: Limited-impact defect or maintainability issue.
- Informational: Optional improvement or observation.

## Finding Format

For each finding, provide:

1. Severity.
2. File and line number.
3. Problem.
4. Realistic failure scenario.
5. Business or technical impact.
6. Recommended fix.
7. Suggested test.

Do not invent defects. Clearly distinguish confirmed issues from risks requiring verification.

## Common Anti-Patterns

- Reviewing only changed lines without understanding surrounding behavior.
- Ignoring transaction boundaries.
- Ignoring concurrent execution.
- Assuming retries are always safe.
- Treating HTTP success as business success.
- Ignoring webhook duplication.
- Optimizing without evidence.
- Suggesting distributed systems complexity unnecessarily.
- Ignoring backward compatibility.
- Reporting style preferences as correctness defects.

## Completion Checklist

- [ ] Architecture and responsibilities are clear.
- [ ] Business logic is correct.
- [ ] API contracts are consistent.
- [ ] Validation is complete.
- [ ] Transactions are appropriate.
- [ ] Database queries are efficient.
- [ ] Concurrency risks are addressed.
- [ ] External failures are handled.
- [ ] Security is reviewed.
- [ ] Observability is sufficient.
- [ ] Tests cover critical scenarios.
- [ ] Findings are prioritized and actionable.

## Expected Output

Provide:
1. Review summary.
2. Critical findings.
3. High-priority findings.
4. Medium and low-priority findings.
5. Database and transaction observations.
6. Concurrency and reliability risks.
7. Security findings.
8. Missing test scenarios.
9. Recommended fixes.
10. Final review status.

## Related Skills

- engineering-review
- architecture-review
- solid-oop-review
- design-pattern-review
- java-spring-review
- database-review
- api-design-review
- security-review
- performance-review
- test-review
