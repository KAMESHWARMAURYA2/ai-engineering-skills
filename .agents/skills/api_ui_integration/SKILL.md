
---
name: api-ui-integration
description: Integrate frontend applications with backend APIs using consistent clients, typed contracts, error handling, caching, retries, and synchronization.
---

# API and UI Integration

## Purpose

Establish reliable communication between frontend applications and backend services.

## When to Use

- Integrating REST or GraphQL APIs.
- Connecting UI screens to backend services.
- Implementing authentication.
- Handling API failures.
- Managing server data.
- Implementing pagination and filtering.

## Core Principles

### 1. Centralized API Communication

Use a consistent API client or service layer.

Avoid scattering raw network requests across components.

### 2. API Contracts

Understand:

- Endpoint and HTTP method.
- Request structure.
- Response structure.
- Status codes.
- Validation errors.
- Authentication requirements.
- Pagination conventions.

Use generated or shared types where available.

### 3. Request Lifecycle

Represent relevant states:

- Idle.
- Loading.
- Success.
- Empty.
- Error.

Do not assume that a successful HTTP response always contains usable data.

### 4. Error Handling

Handle:

- Network failures.
- Timeouts.
- Unauthorized responses.
- Forbidden responses.
- Validation errors.
- Server errors.
- Unexpected response formats.

Map technical failures to understandable user messages.

### 5. Authentication

- Handle access tokens securely.
- Follow the application's authentication architecture.
- Handle expired sessions.
- Avoid exposing secrets in logs.
- Never embed private backend credentials in client code.

### 6. Caching and Synchronization

Consider:

- Cache lifetime.
- Cache invalidation.
- Background refresh.
- Pagination.
- Duplicate requests.
- Stale responses.
- Optimistic updates where appropriate.

### 7. Retry Strategy

Retry only when appropriate.

Consider:

- Transient failures.
- Request idempotency.
- Backoff.
- Maximum retry limits.
- User-visible recovery.

Do not automatically retry unsafe operations without a sound idempotency strategy.

## Integration Workflow

1. Inspect backend API documentation.
2. Understand request and response contracts.
3. Define typed models.
4. Configure the API client.
5. Implement service functions.
6. Integrate loading and error states.
7. Implement authentication behavior.
8. Configure caching and invalidation.
9. Handle pagination and filtering.
10. Test success and failure scenarios.

## Anti-Patterns

- Raw API calls inside every component.
- Inconsistent error handling.
- Exposing secrets in frontend code.
- Blindly retrying payment or mutation requests.
- Ignoring stale responses.
- Duplicating API models unnecessarily.
- Treating all HTTP failures identically.

## Review Checklist

- [ ] API contracts are understood.
- [ ] API communication is consistent.
- [ ] Request and response types are defined.
- [ ] Loading, empty, and error states exist.
- [ ] Authentication is handled securely.
- [ ] Retry behavior is safe.
- [ ] Cache invalidation is considered.
- [ ] Duplicate requests are controlled.
- [ ] Integration tests cover failures.

## Expected Output

Provide:

1. API integration architecture.
2. API client configuration.
3. Typed request and response models.
4. Service functions.
5. Error-handling strategy.
6. Caching and retry strategy.
7. Test scenarios.

## Related Skills

- ui-architecture
- state-management
- forms-validation
- security-review
- performance-review
- test-review
