
---
name: state-management
description: Design predictable frontend state management covering local, global, server, and derived state, caching, synchronization, and lifecycle.
---

# State Management

## Purpose

Define how application state is owned, updated, shared, synchronized, and tested.

## When to Use

- Selecting a state-management solution.
- Implementing global application state.
- Managing complex forms or workflows.
- Handling server data and caching.
- Debugging inconsistent UI state.
- Reviewing state architecture.

## State Categories

### 1. Local UI State

State used by one component or a small component subtree.

Examples:

- Modal visibility.
- Selected tab.
- Expanded accordion.
- Input visibility.

Keep it close to where it is used.

### 2. Shared Application State

State used across multiple unrelated parts of an application.

Examples:

- Authenticated user.
- User preferences.
- Shopping cart.
- Application-wide configuration.

Use a shared store or context mechanism when appropriate.

### 3. Server State

Data owned by the backend.

Examples:

- User profile.
- Orders.
- Payments.
- Product catalog.

Use a query/cache solution when suitable rather than treating all server data as ordinary local state.

### 4. Derived State

Values calculated from existing state.

Examples:

- Cart total.
- Filtered results.
- Form completion status.

Prefer calculating derived values instead of storing duplicated state.

### 5. URL State

State that should be shareable or survive navigation.

Examples:

- Search query.
- Filters.
- Pagination.
- Selected resource identifier.

## Core Principles

- Keep state as local as possible.
- Establish one clear source of truth.
- Avoid duplicated state.
- Keep updates predictable.
- Separate server state from UI state.
- Handle asynchronous updates.
- Avoid unnecessary global state.
- Define state ownership explicitly.

## State Management Workflow

1. Identify the data.
2. Identify who owns the data.
3. Identify which components consume it.
4. Determine whether it is local, shared, server, derived, or URL state.
5. Choose the simplest suitable solution.
6. Define update actions.
7. Handle asynchronous behavior.
8. Handle loading and error states.
9. Test state transitions.
10. Review performance and unnecessary re-renders.

## Consistency and Reliability

Consider:

- Concurrent updates.
- Stale server responses.
- Optimistic updates.
- Rollback after failed mutations.
- Cache invalidation.
- Background refresh.
- Persistence requirements.
- Authentication changes.

## Anti-Patterns

- Putting every value in a global store.
- Duplicating server data in multiple stores.
- Storing values that can be derived.
- Updating shared state from uncontrolled locations.
- Ignoring race conditions.
- Persisting sensitive data without justification.
- Using state-management libraries without a real need.

## Review Checklist

- [ ] Every state variable has a clear owner.
- [ ] State category is appropriate.
- [ ] Source of truth is clear.
- [ ] Derived values are not unnecessarily duplicated.
- [ ] Async states are handled.
- [ ] Stale updates are considered.
- [ ] Cache invalidation is defined.
- [ ] State transitions are tested.

## Expected Output

Provide:

1. State classification.
2. Ownership and data flow.
3. Recommended management approach.
4. Update and synchronization strategy.
5. Loading and error behavior.
6. Race-condition considerations.
7. Test scenarios.

## Related Skills

- ui-architecture
- api-ui-integration
- forms-validation
- ui-testing
- performance-review
