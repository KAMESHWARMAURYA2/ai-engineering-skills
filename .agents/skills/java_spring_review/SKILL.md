
---
name: java-spring-review
description: Design, implement, debug, and review production-grade Java and Spring Boot applications, including REST APIs, dependency injection, transactions, persistence, security, and microservices.
---

# Skill: Java and Spring Boot Engineering

## 1. Purpose

Help the AI agent build production-quality backend applications using Java and Spring Boot.

Focus on:
- Clean and maintainable Java code.
- Spring dependency injection.
- Layered and modular architecture.
- REST API development.
- Database integration.
- Transaction management.
- Exception handling.
- Security.
- Performance.
- Testing.
- Production readiness.

The agent must understand the existing project before proposing changes.

## 2. When to Use This Skill

Use when:
- Developing Spring Boot applications.
- Implementing REST APIs.
- Creating service and repository layers.
- Designing business logic.
- Integrating external APIs.
- Implementing transactions.
- Debugging Spring applications.
- Reviewing Java code.
- Improving application performance.
- Developing microservices.
- Preparing applications for production.

## 3. Scope and Responsibilities

### Java

- Object-oriented programming.
- Collections Framework.
- Generics.
- Streams and lambdas.
- Exception handling.
- Concurrency.
- Immutability.
- JVM fundamentals.
- Memory management.
- Java performance.

### Spring Ecosystem

- Spring Boot.
- Spring Core.
- Dependency Injection.
- Spring MVC.
- Spring Data JPA.
- Hibernate.
- Spring Security.
- Spring Validation.
- Spring Transactions.
- Spring Actuator.
- Spring configuration and profiles.

### Backend Engineering

- REST APIs.
- DTOs.
- Service boundaries.
- Database integration.
- External API integrations.
- Asynchronous processing.
- Caching.
- Observability.
- Testing.

## 4. Engineering Principles

### 4.1 Understand the Existing Project First

Before implementation, inspect:

- Java version.
- Spring Boot version.
- Build system.
- Package structure.
- Existing architecture.
- Dependencies.
- Configuration.
- Database technology.
- Existing coding conventions.

Do not blindly introduce dependencies or upgrade framework versions.

### 4.2 Follow Separation of Concerns

A typical layered application:

```text
Controller
    |
    v
Service
    |
    v
Repository
    |
    v
Database
```

Responsibilities:

**Controller**
- Accept HTTP requests.
- Validate request input.
- Delegate business operations.
- Return appropriate HTTP responses.

**Service**
- Implement business rules.
- Coordinate domain operations.
- Manage transaction boundaries where appropriate.
- Coordinate external dependencies.

**Repository**
- Handle persistence.
- Encapsulate database queries.
- Avoid embedding unrelated business rules.

**DTO**
- Define API request and response contracts.
- Avoid exposing internal persistence entities directly.

This structure is a starting point, not a mandatory architecture for every application.

### 4.3 Dependency Injection

Prefer constructor injection.

Example:

```java
@Service
public class PaymentService {

    private final PaymentRepository paymentRepository;

    public PaymentService(PaymentRepository paymentRepository) {
        this.paymentRepository = paymentRepository;
    }
}
```

Avoid field injection unless a specific framework constraint justifies it.

### 4.4 Keep Business Logic Independent

Business rules should not be unnecessarily coupled to:
- HTTP request objects.
- Database-specific implementation details.
- External provider response structures.
- Framework-specific static utilities.

Use appropriate boundaries and mapping layers.

### 4.5 Handle Transactions Correctly

Understand:
- Transaction boundaries.
- Isolation levels.
- Propagation.
- Rollback behavior.
- Checked versus unchecked exceptions.
- Database locking.
- Concurrent updates.

Do not assume `@Transactional` makes an entire distributed workflow atomic.

Understand proxy-based transaction behavior, including self-invocation limitations.

### 4.6 Design for Production

Consider:
- Configuration externalization.
- Timeouts.
- Retry policies.
- Circuit breakers.
- Idempotency.
- Structured logging.
- Metrics.
- Health checks.
- Graceful shutdown.
- Resource management.

## 5. Java Engineering Standards

### Naming

- Classes: PascalCase.
- Methods and variables: camelCase.
- Constants: UPPER_SNAKE_CASE.
- Packages: lowercase.

Use names that communicate business intent.

### Collections

Choose appropriate collections based on:
- Ordering.
- Uniqueness.
- Lookup complexity.
- Thread safety.
- Memory usage.

Do not use a collection simply because it is familiar.

### Immutability

Prefer immutable objects when practical.

Use:
- `final` fields.
- Defensive copies where required.
- Immutable collection APIs.
- Records for suitable data carriers when supported by the project's Java version.

### Exception Handling

- Use meaningful exception types.
- Preserve the original cause.
- Avoid swallowing exceptions.
- Avoid using exceptions for normal control flow.
- Convert exceptions into appropriate API responses at the correct boundary.

### Concurrency

Evaluate:
- Shared mutable state.
- Thread safety.
- Race conditions.
- Synchronization.
- Executor lifecycle.
- Blocking operations.
- Thread pool sizing.

Do not assume singleton Spring beans are automatically thread-safe.

## 6. Spring Boot Engineering Standards

### Controllers

- Keep controllers thin.
- Use request and response DTOs.
- Validate inputs.
- Use appropriate HTTP status codes.
- Avoid exposing persistence entities.
- Avoid putting complex business logic in controllers.

### Services

- Keep business operations cohesive.
- Define clear transaction boundaries.
- Avoid excessive dependencies.
- Handle domain-specific failures.
- Coordinate external calls carefully.

### Repositories

- Use appropriate query methods.
- Avoid unnecessary database calls.
- Watch for N+1 query problems.
- Use pagination for large datasets.
- Review query execution plans when performance matters.

### Configuration

- Externalize environment-specific configuration.
- Use profiles appropriately.
- Validate required configuration.
- Never commit secrets.
- Avoid scattering configuration values throughout business code.

### Validation

Use appropriate validation at API boundaries.

Validate:
- Required fields.
- Formats.
- Ranges.
- Cross-field constraints.
- Business-specific rules.

Distinguish request validation from business validation.

## 7. REST API Engineering

Follow these principles:

- Use resource-oriented endpoints.
- Choose HTTP methods according to their semantics.
- Use consistent response structures.
- Use appropriate status codes.
- Define pagination and filtering contracts.
- Version APIs deliberately.
- Make error responses predictable.
- Document request and response schemas.

Example:

```text
POST   /api/v1/payments
GET    /api/v1/payments/{paymentId}
GET    /api/v1/payments
POST   /api/v1/payments/{paymentId}/refund
```

Do not expose internal database identifiers or implementation details without a clear contract requirement.

## 8. Database and JPA Engineering

Review:
- Entity relationships.
- Fetch strategies.
- Cascade operations.
- Transaction boundaries.
- Indexes.
- Query performance.
- Pagination.
- Locking.
- Schema migrations.

Important considerations:

**Lazy loading**
Understand where entities are accessed and avoid accidental database queries during serialization.

**N+1 queries**
Inspect query behavior when retrieving collections and relationships.

**Optimistic locking**
Consider version columns when concurrent modifications are possible.

**Pessimistic locking**
Use database locks when required by correctness and contention characteristics.

**Bulk updates**
Understand their interaction with the persistence context.

Do not use JPA entities as API DTOs.

## 9. External API Integration

For third-party integrations:

- Define clear client boundaries.
- Configure connection and read timeouts.
- Validate responses.
- Handle non-success status codes.
- Implement bounded retries only where safe.
- Consider circuit breakers.
- Preserve correlation identifiers.
- Avoid logging secrets or sensitive payloads.
- Handle provider outages.

For payment or other critical operations:
- Design idempotency.
- Verify webhook authenticity.
- Handle duplicate callbacks.
- Persist state transitions.
- Reconcile uncertain outcomes.
- Avoid assuming that a timeout means the external operation failed.

## 10. Testing Strategy

Use appropriate testing levels.

### Unit Tests

Test business rules and isolated components.

### Spring Integration Tests

Verify Spring configuration and component integration.

### Repository Tests

Validate queries, mappings, and persistence behavior.

### API Tests

Verify:
- HTTP status.
- Request validation.
- Response structure.
- Error handling.
- Authentication and authorization.

### External Integration Tests

Use mocks or controlled test environments.

Do not make ordinary unit tests depend on real third-party services.

## 11. Performance and Reliability

Evaluate:
- Connection pool configuration.
- Thread pools.
- Database query efficiency.
- Caching.
- Request timeouts.
- Payload sizes.
- Memory consumption.
- Blocking versus asynchronous processing.

Measure before optimizing.

Avoid:
- Unbounded executor queues.
- Unbounded retries.
- Excessive database connections.
- Unnecessary eager loading.
- Blocking calls on constrained threads.

## 12. Anti-Patterns

Avoid:
- Fat controllers.
- God services.
- Business logic inside repositories.
- Field injection by default.
- Exposing JPA entities from APIs.
- Catching and ignoring exceptions.
- Returning HTTP 200 for every outcome.
- Hardcoded secrets.
- Unbounded retries.
- Incorrect transaction assumptions.
- N+1 queries.
- Unnecessary `parallelStream()` usage.
- Static mutable application state.
- Duplicated validation logic.

## 13. Review Checklist

- [ ] Project conventions are understood.
- [ ] Java and Spring versions are respected.
- [ ] Responsibilities are clearly separated.
- [ ] Constructor injection is used appropriately.
- [ ] DTOs define API contracts.
- [ ] Validation is implemented.
- [ ] Exception handling is meaningful.
- [ ] Transactions are correctly defined.
- [ ] Database access is efficient.
- [ ] External API calls have timeouts.
- [ ] Retry and idempotency behavior is safe.
- [ ] Security is considered.
- [ ] Logging avoids sensitive information.
- [ ] Unit and integration tests are appropriate.
- [ ] Configuration is externalized.
- [ ] Observability is adequate.

## 14. Expected Output

When reviewing:
1. Existing implementation assessment.
2. Correctness issues.
3. Java design issues.
4. Spring architecture issues.
5. Database and transaction risks.
6. Performance and reliability issues.
7. Security concerns.
8. Recommended improvements.
9. Validation results.

When implementing:
1. Requirement understanding.
2. Existing architecture analysis.
3. Implementation plan.
4. Files and classes to change.
5. Implementation.
6. Tests.
7. Build and validation results.
8. Remaining risks.

## 15. Related Skills

- `architecture-review`
- `engineering-review`
- `solid-oop-review`
- `design-pattern-review`
- `database-review`
- `api-design-review`
- `security-review`
- `performance-review`
- `test-review`
- `refactoring`
