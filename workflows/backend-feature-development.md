
# Backend Feature Development Workflow

## 1. Purpose

This workflow defines the end-to-end engineering process for designing, implementing, testing, and delivering backend features.

It is intended for AI coding agents and software engineers working on backend applications, APIs, microservices, distributed systems, and enterprise services.

The objective is to deliver backend features that are:

- Correct and aligned with business requirements.
- Maintainable, readable, and extensible.
- Secure and reliable.
- Scalable according to actual requirements.
- Consistent with the existing project architecture.
- Properly tested and documented.

This workflow should be used for new backend features, enhancements, integrations, refactoring associated with feature development, and changes to existing business logic.

---

## 2. When to Use

Use this workflow when:

- Developing a new REST API or backend endpoint.
- Implementing a new business feature.
- Adding or modifying microservices.
- Introducing new database entities or tables.
- Integrating third-party services.
- Implementing payment, notification, authentication, or authorization functionality.
- Modifying existing business workflows.
- Implementing asynchronous processing.
- Introducing caching or messaging.
- Refactoring backend code as part of feature development.

Do not use this workflow for frontend-only changes or simple documentation updates.

---

## 3. Initial Context Discovery

Before writing code, understand the project.

### 3.1 Read Project Instructions

Inspect the following files if available:

1. `AGENTS.md`
2. `CLAUDE.md`
3. `PROJECT_PROFILE.md`
4. `README.md`
5. Relevant module-level instructions.
6. Existing architecture and engineering documentation.

Do not assume that all projects use the same technology stack or conventions.

### 3.2 Understand the Existing Project

Inspect:

- Programming language and framework.
- Application architecture.
- Module and package structure.
- Existing API conventions.
- Database technology and schema.
- Authentication and authorization mechanisms.
- Exception handling strategy.
- Logging and monitoring.
- Existing integrations.
- Testing frameworks.
- Build and deployment configuration.

### 3.3 Inspect Existing Implementations

Before introducing a new implementation:

- Search for similar functionality.
- Identify reusable services and components.
- Understand existing interfaces and abstractions.
- Review existing database entities and repositories.
- Inspect API request and response patterns.
- Identify shared utilities and common exception handlers.
- Understand existing transaction boundaries.

Avoid introducing duplicate functionality when an existing abstraction can be reused safely.

---

## 4. Requirement Analysis

Understand the feature before designing its implementation.

### 4.1 Clarify Business Requirements

Identify:

- What problem does the feature solve?
- Who will use it?
- What business operations does it support?
- What are the expected inputs?
- What are the expected outputs?
- What business rules must be enforced?
- What happens when an operation fails?
- Are there existing workflows affected by this change?

### 4.2 Define Functional Requirements

Convert the request into specific, testable behaviors.

Example:

Feature: Create a wallet transaction.

Functional requirements:

- A user can initiate a transaction.
- The system validates the user and wallet.
- The system checks available balance.
- The transaction is recorded.
- The wallet balance is updated safely.
- Duplicate requests must not create duplicate transactions.
- The user can retrieve transaction status.

### 4.3 Define Non-Functional Requirements

Evaluate relevant requirements:

- Performance.
- Scalability.
- Security.
- Reliability.
- Availability.
- Consistency.
- Idempotency.
- Auditability.
- Observability.
- Maintainability.

Do not introduce unnecessary distributed-system complexity without a real requirement.

### 4.4 Identify Out-of-Scope Work

Clearly identify functionality that is not part of the current feature.

This prevents uncontrolled scope expansion.

---

## 5. Skill Selection and Combination

Discover relevant skills from `.agents/skills/`.

Read the complete `SKILL.md` instructions for every selected skill before implementation.

### 5.1 Core Skills

Select skills according to the project and feature:

| Engineering Area | Relevant Skill |
|---|---|
| Overall engineering quality | `engineering-review` |
| Architecture | `architecture-review` |
| Object-oriented design | `solid-oop-review` |
| Design patterns | `design-pattern-review` |
| Java and Spring Boot | `java-spring-review` |
| Database | `database-review` |
| API contracts | `api-design-review` |
| Security | `security-review` |
| Performance | `performance-review` |
| Testing | `test-review` |
| Refactoring | `refactoring` |
| Backend code review | `backend-code-review` |

### 5.2 Skill Selection Rules

- Do not load every available skill unnecessarily.
- Select skills based on the actual feature.
- Multiple skills can be combined.
- Apply the most relevant standards throughout implementation.
- Use review skills to validate the result, not merely to produce documentation.

### 5.3 Example: Payment Feature

For a payment feature, combine:

1. `architecture-review`
2. `java-spring-review`
3. `database-review`
4. `api-design-review`
5. `security-review`
6. `performance-review`
7. `test-review`
8. `backend-code-review`

Additional skills may be required for messaging, distributed transactions, or external gateway integrations.

---

## 6. Feature Planning

For significant features, create a feature plan using:

`templates/FEATURE-PLAN.template.md`

The plan should include:

- Business requirements.
- Functional and non-functional requirements.
- Existing implementation analysis.
- Proposed architecture.
- Component responsibilities.
- API design.
- Database changes.
- Security considerations.
- Error-handling strategy.
- Testing strategy.
- Implementation phases.
- Risks and dependencies.

### 6.1 Architecture Design

Choose an architecture consistent with the existing project.

Evaluate:

- Monolithic versus microservice boundaries.
- Controller, service, and repository responsibilities.
- Domain model and business logic boundaries.
- Dependency direction.
- Reusability.
- Coupling and cohesion.
- Synchronous versus asynchronous processing.
- Transaction boundaries.

Do not introduce a new service or architectural layer without a clear reason.

### 6.2 Design Principles

Follow:

- SOLID principles.
- Separation of concerns.
- Encapsulation.
- Composition over unnecessary inheritance.
- Dependency inversion.
- KISS.
- DRY where meaningful.
- Explicit contracts.
- Fail-safe error handling.

Avoid overengineering and unnecessary abstractions.

---

## 7. API Design

For every new or modified API, define its contract before implementation.

### 7.1 API Contract

Document:

- HTTP method.
- Endpoint.
- Authentication requirements.
- Authorization requirements.
- Path parameters.
- Query parameters.
- Request headers.
- Request body.
- Response body.
- HTTP status codes.
- Validation rules.
- Error responses.

### 7.2 API Design Standards

- Use resource-oriented endpoint naming.
- Use appropriate HTTP methods.
- Use consistent response structures.
- Validate all external inputs.
- Use appropriate HTTP status codes.
- Avoid exposing internal implementation details.
- Handle pagination for large collections.
- Support filtering and sorting where required.
- Maintain backward compatibility.
- Version APIs when necessary.

### 7.3 Idempotency

For operations that may be retried, evaluate idempotency.

Examples:

- Payments.
- Wallet transactions.
- Order creation.
- External service callbacks.
- Resource creation requests.

Define how duplicate requests are detected and handled.

### 7.4 API Error Handling

Use a consistent error response format.

Example:

```json
{
  "code": "INSUFFICIENT_BALANCE",
  "message": "Available balance is insufficient",
  "timestamp": "2026-12-15T10:30:00Z"
}
```

Never expose stack traces, internal SQL errors, credentials, or sensitive implementation details in API responses.

---

## 8. Database Engineering

Evaluate database changes before implementation.

### 8.1 Data Modeling

Identify:

- Entities.
- Attributes.
- Relationships.
- Primary keys.
- Foreign keys.
- Unique constraints.
- Nullability.
- Indexes.
- Audit fields.
- Soft-delete requirements, if applicable.

Use appropriate data types and constraints.

### 8.2 Database Design Principles

- Normalize data where appropriate.
- Avoid unnecessary duplication.
- Use indexes based on actual query patterns.
- Avoid indexing every column.
- Use constraints to protect data integrity.
- Consider query execution plans for critical queries.
- Avoid N+1 query problems.
- Use pagination for large datasets.

### 8.3 Transactions and Concurrency

Evaluate:

- Transaction boundaries.
- Isolation requirements.
- Locking strategy.
- Optimistic versus pessimistic locking.
- Concurrent updates.
- Deadlock risks.
- Lost updates.
- Atomicity of business operations.

For financial or inventory operations, explicitly reason about concurrent requests and data consistency.

### 8.4 Database Migrations

For schema changes:

- Create migration scripts using the existing migration tool.
- Avoid destructive changes without a migration plan.
- Consider existing production data.
- Preserve backward compatibility where required.
- Define rollback or recovery procedures.
- Test migrations against representative data.

Never assume a clean database.

---

## 9. Backend Implementation

Implement the feature in small, logical steps.

### 9.1 Layer Responsibilities

Follow the existing architecture.

For a typical Spring Boot application:

**Controller Layer**

- Handles HTTP requests.
- Validates request input.
- Applies authentication and authorization boundaries.
- Delegates business operations.
- Returns appropriate responses.

**Service Layer**

- Implements business logic.
- Coordinates domain operations.
- Manages transaction boundaries.
- Applies business validations.
- Coordinates external integrations.

**Repository Layer**

- Handles persistence.
- Executes database queries.
- Encapsulates data access.

**Domain / Model Layer**

- Represents business entities and domain concepts.
- Encapsulates relevant business invariants.

Do not place complex business logic in controllers or repositories.

### 9.2 Java and Spring Boot Standards

When the project uses Java and Spring Boot:

- Follow the project's Java version.
- Use constructor injection.
- Prefer immutable objects where appropriate.
- Use DTOs for external API contracts.
- Separate persistence entities from API models where justified.
- Use Bean Validation for request validation.
- Use appropriate transaction management.
- Avoid unnecessary use of static utility classes.
- Avoid broad exception catching.
- Avoid field injection.
- Avoid returning persistence entities directly from APIs.
- Use meaningful class and method names.
- Keep methods focused and understandable.

Do not introduce additional libraries when existing project capabilities are sufficient.

### 9.3 Dependency Management

- Follow existing dependency conventions.
- Prefer established and maintained libraries.
- Avoid unnecessary dependencies.
- Check version compatibility.
- Do not upgrade major framework versions as an unrelated side effect.

---

## 10. External Integrations

For integrations with third-party services:

1. Understand the external API contract.
2. Verify authentication and authorization.
3. Define request and response DTOs.
4. Configure connection and read timeouts.
5. Handle network failures.
6. Implement retries only where safe.
7. Apply exponential backoff where appropriate.
8. Avoid retrying non-idempotent operations blindly.
9. Add circuit breakers when justified.
10. Log integration outcomes without exposing sensitive data.

### 10.1 Resilience

Evaluate:

- Timeouts.
- Retry policies.
- Circuit breakers.
- Bulkheads.
- Rate limits.
- Fallback behavior.
- Duplicate request handling.
- Failure recovery.

Do not assume that an external service is always available.

### 10.2 Webhooks

For webhook implementations:

- Verify request authenticity.
- Validate payloads.
- Handle duplicate events.
- Persist processing status when required.
- Avoid assuming event ordering.
- Make processing idempotent.
- Handle delayed and failed events.
- Record enough information for reconciliation.

---

## 11. Asynchronous Processing and Messaging

Use asynchronous processing when the business requirement benefits from decoupling or background execution.

Evaluate:

- Whether synchronous execution is sufficient.
- Message delivery guarantees.
- Duplicate delivery.
- Ordering requirements.
- Consumer failure.
- Retry and dead-letter handling.
- Event versioning.
- Message serialization.
- Eventual consistency.

For critical business events:

- Persist state changes reliably.
- Consider the transactional outbox pattern.
- Make consumers idempotent.
- Define reconciliation and recovery behavior.

Do not introduce Kafka, RabbitMQ, or another broker without a justified need.

---

## 12. Security Implementation

Apply security throughout the feature lifecycle.

Review:

- Authentication.
- Authorization.
- Role and permission checks.
- Input validation.
- SQL injection.
- Injection vulnerabilities.
- Sensitive data exposure.
- Secret management.
- Rate limiting.
- CORS configuration.
- SSRF where external URLs are accepted.
- File upload validation.
- Audit logging.
- Data retention.

### Security Rules

- Never hardcode secrets.
- Never log passwords, tokens, or sensitive payment data.
- Never trust client-provided user identifiers without authorization checks.
- Validate ownership before accessing user-specific resources.
- Apply least-privilege access.
- Avoid exposing internal exception messages.

Use `security-review` for security-sensitive features.

---

## 13. Error Handling and Observability

### 13.1 Error Handling

- Use consistent application exceptions.
- Separate business exceptions from technical exceptions.
- Return meaningful client-safe error messages.
- Preserve useful exception causes internally.
- Handle expected failure scenarios explicitly.
- Avoid silently swallowing exceptions.

### 13.2 Logging

Add useful logs for:

- Important business operations.
- Integration failures.
- Unexpected exceptions.
- State transitions.
- Background processing.
- Reconciliation operations.

Logs should be structured where supported by the project.

Do not log sensitive data.

### 13.3 Monitoring

Evaluate relevant metrics:

- Request count.
- Error rate.
- Request latency.
- Database latency.
- External dependency failures.
- Queue depth.
- Retry count.
- Background job failures.
- Business-specific success and failure rates.

Add distributed tracing where the architecture requires it.

---

## 14. Testing Strategy

Testing is mandatory for feature development.

### 14.1 Unit Tests

Test:

- Business rules.
- Validation logic.
- Service behavior.
- Edge cases.
- Failure scenarios.
- Boundary conditions.

Mock external dependencies only where appropriate.

### 14.2 Integration Tests

Test:

- Repository behavior.
- Database interactions.
- Transaction behavior.
- API integration.
- Message processing.
- External integration boundaries.

Prefer realistic integration tests for critical behavior.

### 14.3 API Tests

Validate:

- Successful responses.
- Invalid requests.
- Missing fields.
- Authentication failures.
- Authorization failures.
- Resource-not-found cases.
- Duplicate requests.
- Concurrent operations.
- Unexpected dependency failures.

### 14.4 Regression Tests

Ensure existing functionality is not broken.

Test impacted flows and consumers, not only the newly added method.

### 14.5 Test Quality

- Tests must be deterministic.
- Avoid depending on execution order.
- Avoid unnecessary sleeps.
- Use meaningful test names.
- Cover business-critical paths.
- Do not weaken assertions just to make tests pass.

---

## 15. Performance and Scalability

Evaluate performance according to actual requirements.

Consider:

- Database query efficiency.
- Index usage.
- Connection pool configuration.
- Thread pool configuration.
- Memory consumption.
- CPU usage.
- Caching.
- Pagination.
- Batch processing.
- External API latency.
- Serialization overhead.
- Concurrent request handling.

### Performance Rules

- Measure before optimizing.
- Avoid premature caching.
- Avoid unnecessary database calls.
- Avoid loading large datasets into memory.
- Use streaming or batch processing when appropriate.
- Set reasonable timeouts.
- Review resource lifecycle management.

Do not claim scalability or performance improvements without evidence.

---

## 16. Code Quality Review

Before considering implementation complete, review the code.

Evaluate:

- Readability.
- Maintainability.
- SOLID principles.
- Separation of concerns.
- Naming.
- Duplication.
- Complexity.
- Exception handling.
- Security.
- Performance.
- Test coverage.
- Backward compatibility.

Use relevant skills such as:

- `engineering-review`
- `solid-oop-review`
- `design-pattern-review`
- `backend-code-review`
- `refactoring`

Fix confirmed defects and avoid unrelated refactoring.

---

## 17. Implementation Validation

Run the commands supported by the project.

For Maven projects, examples include:

```bash
./mvnw clean test
./mvnw verify
```

For Gradle projects:

```bash
./gradlew test
./gradlew build
```

Additional checks may include:

- Static analysis.
- Formatting.
- Linting.
- Dependency vulnerability scanning.
- Integration tests.
- API contract validation.
- Migration tests.

Do not assume these commands are available. Inspect the project build configuration first.

### Validation Rules

- Run relevant tests after implementation.
- Fix failures introduced by the change.
- Distinguish existing failures from newly introduced failures.
- Do not modify unrelated tests merely to obtain a passing build.
- Report commands and their actual results.
- Explicitly state checks that could not be executed.

---

## 18. Documentation

Update documentation where relevant:

- API documentation.
- OpenAPI specifications.
- README.
- Architecture documentation.
- Database migration notes.
- Configuration documentation.
- Integration setup.
- Operational runbooks.

Document breaking changes and important configuration requirements.

Avoid creating unnecessary documentation files for trivial changes.

---

## 19. Final Delivery Report

At completion, provide a concise implementation summary.

Use `templates/FEATURE-PLAN.template.md` for the feature plan and `templates/REVIEW_REPORT.template.md` for a formal review when required.

The final response should include:

### Implementation Summary

- What was implemented.
- How the feature works.
- Important design decisions.

### Files Changed

| File | Change | Reason |
|---|---|---|
| [file path] | [Added / Modified / Deleted] | [Reason] |

### Database Changes

- [Schema or migration changes]
- [Indexes or constraints]
- [Data migration requirements]

### API Changes

- [New or modified endpoints]
- [Request/response changes]
- [Compatibility considerations]

### Testing Results

| Check | Result |
|---|---|
| Unit tests | [PASS / FAIL / NOT RUN] |
| Integration tests | [PASS / FAIL / NOT RUN] |
| Build | [PASS / FAIL / NOT RUN] |
| Static analysis | [PASS / FAIL / NOT RUN] |

### Remaining Work

- [Known limitation]
- [Pending dependency]
- [Follow-up task]

### Risks

[Document unresolved technical or operational risks.]

---

## 20. Definition of Done

A backend feature is complete only when the applicable items below are satisfied.

- [ ] Requirements are understood.
- [ ] Existing architecture and code conventions are respected.
- [ ] Relevant skills have been selected and applied.
- [ ] Feature plan is completed when appropriate.
- [ ] API contracts are defined and validated.
- [ ] Database changes are reviewed and migration scripts are provided where needed.
- [ ] Business logic is implemented in the correct layer.
- [ ] Security requirements are addressed.
- [ ] Error handling is implemented.
- [ ] Concurrency and transaction behavior are considered.
- [ ] Relevant unit tests are added or updated.
- [ ] Relevant integration tests are added or updated.
- [ ] Regression risks are evaluated.
- [ ] Build and relevant checks are executed.
- [ ] Documentation is updated where necessary.
- [ ] Final implementation summary is provided.
- [ ] Unverified items and remaining risks are explicitly documented.

---

## 21. Important Instructions for AI Agents

1. Follow the existing project architecture instead of imposing a new architecture.
2. Never start implementation before understanding the requirement and relevant code.
3. Read the actual skill files before claiming to apply them.
4. Do not invent project modules, APIs, database tables, dependencies, or configuration.
5. Do not introduce unnecessary abstractions or design patterns.
6. Do not make unrelated changes.
7. Preserve existing API compatibility unless a breaking change is explicitly required.
8. Treat security, data integrity, and concurrency as first-class engineering concerns.
9. Never claim a test or build succeeded unless it was actually executed.
10. Ask for clarification when an important business rule is ambiguous.
11. Prefer small, reviewable implementation steps.
12. Do not stop after writing code; validate the implementation.
13. Keep the final response factual and distinguish completed work from recommendations.

**The objective is not simply to generate backend code. The objective is to deliver a correct, secure, maintainable, testable, and production-conscious backend feature.**
