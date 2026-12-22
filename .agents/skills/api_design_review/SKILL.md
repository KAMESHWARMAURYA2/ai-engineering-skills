
---
name: api-design-review
description: Design, implement, document, and review consistent, secure, reliable REST APIs and service-to-service API contracts.
---

# Skill: API Design Review

## 1. Purpose

Help the AI agent design APIs that are predictable, consistent, secure, maintainable, and easy for clients to integrate with.

The skill covers API contracts, HTTP semantics, request validation, response design, error handling, pagination, versioning, idempotency, and service communication.

## 2. When to Use This Skill

Use when:
- Designing a new REST endpoint.
- Modifying an existing API contract.
- Creating public or internal APIs.
- Integrating frontend and backend systems.
- Designing microservice communication.
- Reviewing HTTP status codes.
- Implementing pagination or filtering.
- Handling duplicate requests.
- Designing webhook APIs.
- Documenting APIs with OpenAPI.

## 3. Scope and Responsibilities

- REST resource modeling.
- HTTP methods and status codes.
- Request and response DTOs.
- Validation.
- Error contracts.
- Pagination and filtering.
- API versioning.
- Authentication and authorization integration.
- Idempotency.
- Webhooks.
- OpenAPI documentation.
- Backward compatibility.

Related skills:
- `java-spring-review`
- `security-review`
- `database-review`
- `test-review`

## 4. Engineering Principles

### 4.1 Design Around Resources

Prefer resource-oriented API design.

Example:

```http
GET    /api/v1/orders
GET    /api/v1/orders/{orderId}
POST   /api/v1/orders
PATCH  /api/v1/orders/{orderId}
DELETE /api/v1/orders/{orderId}
```

Use action-oriented endpoints when they represent meaningful domain commands that do not fit naturally into ordinary resource updates.

### 4.2 Respect HTTP Semantics

Understand:
- GET: retrieve a resource.
- POST: create or submit an operation.
- PUT: replace a resource representation.
- PATCH: partially update a resource.
- DELETE: remove a resource.

Understand safe and idempotent method semantics.

Do not assume every POST is automatically safe to retry.

### 4.3 Maintain Consistent Contracts

Use consistent:
- Naming.
- Field formats.
- Date and time representation.
- Error structures.
- Pagination conventions.
- Status code behavior.

Clients should not need endpoint-specific guesswork.

### 4.4 Validate at Boundaries

Validate incoming requests before business processing.

Separate:
- Structural validation.
- Format validation.
- Business-rule validation.
- Authorization checks.

### 4.5 Design for Compatibility

API changes should consider existing consumers.

Prefer additive changes when possible.

Breaking changes require an explicit compatibility and migration strategy.

### 4.6 Keep Internal Models Private

Use DTOs to define external contracts.

Do not expose database entities or internal implementation details directly.

## 5. API Design Workflow

### Step 1: Understand the Use Case

Identify:
- Consumer.
- Business operation.
- Expected input.
- Expected output.
- Failure scenarios.
- Authorization requirements.

### Step 2: Model the Resource

Identify the resource, its identifier, relationships, and lifecycle.

### Step 3: Design the Contract

Define:
- HTTP method.
- Path.
- Query parameters.
- Request body.
- Response body.
- Status codes.
- Headers.

### Step 4: Define Validation

Specify:
- Required fields.
- Data types.
- Length and range constraints.
- Formats.
- Business validation.

### Step 5: Define Error Responses

Use predictable error structures.

Example:

```json
{
  "code": "PAYMENT_NOT_FOUND",
  "message": "The requested payment was not found.",
  "details": [],
  "traceId": "example-trace-id"
}
```

Do not expose stack traces, SQL errors, internal secrets, or sensitive data.

### Step 6: Consider Reliability

Evaluate:
- Idempotency.
- Timeouts.
- Duplicate submissions.
- Rate limiting.
- Pagination limits.
- Retry behavior.
- Concurrent requests.

### Step 7: Document the Contract

Use OpenAPI or equivalent documentation.

### Step 8: Validate

Test successful responses, validation failures, authorization failures, and edge cases.

## 6. API Standards

- Use consistent URL conventions.
- Use plural nouns for collection resources.
- Use stable resource identifiers.
- Use appropriate HTTP methods.
- Use meaningful status codes.
- Define request and response DTOs.
- Validate untrusted inputs.
- Use consistent error responses.
- Document pagination.
- Document date and time formats.
- Avoid leaking internal models.
- Document authentication requirements.
- Specify backward compatibility expectations.

## 7. Pagination, Filtering, and Sorting

For collections, define:
- Page size.
- Cursor or page-based strategy.
- Default page size.
- Maximum page size.
- Sorting fields.
- Filtering fields.
- Stable ordering.

Use cursor pagination where offset pagination becomes inefficient or unstable for the access pattern.

Never allow unbounded collection responses by default.

## 8. Idempotency and Webhooks

For operations such as payments and order creation:

- Define an idempotency key where appropriate.
- Scope keys to the correct operation and caller.
- Persist operation state.
- Handle duplicate submissions.
- Define key expiration and reuse behavior.
- Verify webhook authenticity.
- Handle duplicate and out-of-order webhook events.
- Make state transitions safe.

A network timeout does not prove that a business operation failed.

## 9. API Versioning

Consider:
- URI versioning.
- Header-based versioning.
- Compatibility policies.
- Deprecation windows.
- Client migration.

Choose one consistent project strategy.

Do not introduce versioning mechanisms without a clear compatibility requirement.

## 10. Anti-Patterns

Avoid:
- GET requests that perform business mutations.
- Returning HTTP 200 for all outcomes.
- Exposing JPA entities.
- Inconsistent response structures.
- Unbounded pagination.
- Ambiguous field names.
- Unnecessary deeply nested response objects.
- Leaking internal exceptions.
- Breaking clients without a migration plan.
- Retrying non-idempotent operations blindly.
- Accepting arbitrary sorting or filtering expressions.
- Using HTTP status codes as substitutes for detailed business error codes.

## 11. Review Checklist

- [ ] Resource and operation are clear.
- [ ] HTTP method is appropriate.
- [ ] URL naming is consistent.
- [ ] Request and response schemas are defined.
- [ ] Validation is correct.
- [ ] Status codes are appropriate.
- [ ] Error contract is consistent.
- [ ] Pagination is bounded.
- [ ] Authorization is considered.
- [ ] Idempotency is considered where needed.
- [ ] Compatibility is evaluated.
- [ ] OpenAPI documentation is updated.
- [ ] API tests cover success and failure scenarios.

## 12. Expected Output

Provide:
1. API requirement summary.
2. Endpoint and method definitions.
3. Request and response schemas.
4. Validation rules.
5. Status code definitions.
6. Error response examples.
7. Authentication and authorization requirements.
8. Idempotency and concurrency considerations.
9. OpenAPI documentation guidance.
10. Test scenarios.

## 13. Related Skills

- `java-spring-review`
- `security-review`
- `database-review`
- `test-review`
- `architecture-review`
