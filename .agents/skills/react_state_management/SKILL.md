
---
name: react-state-management
description: Design predictable React state management for local UI state, shared client state, remote server data, caching, and asynchronous workflows. Use when selecting or implementing Context, Redux Toolkit, Zustand, TanStack Query, or other state solutions.
---

# React State Management

## Purpose

Manage React application state predictably, with clear ownership, minimal duplication, reliable asynchronous behavior, and efficient component updates.

## When to Use

- Selecting a state-management library.
- Sharing state across components.
- Managing API data and caching.
- Building multi-step workflows.
- Managing authentication state.
- Implementing optimistic updates.
- Debugging stale or inconsistent UI.
- Reviewing state architecture.

## Understand State Categories

### 1. Local UI State

Examples:
- Modal visibility.
- Selected tab.
- Expanded section.
- Temporary input values.
- Dropdown visibility.

Use `useState` or `useReducer`.

### 2. Shared Client State

Examples:
- Shopping cart.
- Editor document.
- User preferences.
- Multi-step application workflows.

Use Context, Zustand, Redux Toolkit, or another appropriate store.

### 3. Server State

Examples:
- User profiles.
- Product catalogue.
- Transactions.
- Notifications.

Use TanStack Query or an equivalent solution when caching, invalidation, background refresh, and request synchronization are important.

### 4. URL State

Examples:
- Search query.
- Filters.
- Sorting.
- Pagination.
- Selected resource identifiers.

Use URL parameters when state should be shareable, bookmarkable, or restorable through browser navigation.

### 5. Persisted State

Examples:
- Theme preference.
- Drafts.
- User preferences.
- Recently opened documents.

Define what should be persisted and how it should be restored.

## Technology Selection

| Technology | Suitable use |
|---|---|
| useState | Local component state |
| useReducer | Related state transitions |
| Context API | Shared dependencies or relatively stable shared state |
| Zustand | Lightweight shared client state |
| Redux Toolkit | Structured and complex shared state |
| TanStack Query | Remote data and caching |
| URL parameters | Shareable navigation and filter state |

These solutions have different responsibilities. Do not force all state into one tool.

## Core Principles

1. Keep state as close as practical to its consumers.
2. Avoid duplicated sources of truth.
3. Prefer derived values over duplicated state.
4. Use immutable updates.
5. Separate server state from client state.
6. Define state lifetime and persistence.
7. Avoid unnecessary global state.
8. Make asynchronous behavior explicit.

## State Design Workflow

1. Identify state variables.
2. Classify each state category.
3. Determine its owner and lifetime.
4. Identify its consumers.
5. Choose the simplest suitable mechanism.
6. Define update operations.
7. Handle asynchronous transitions.
8. Define persistence requirements.
9. Test important transitions.

## State Modeling

Use explicit state models for complex workflows.

Avoid many independent booleans that allow contradictory combinations.

For example, model a network request using distinct loading, success, and error states instead of loosely coordinating several unrelated flags.

## Async State

Handle:
- Initial loading.
- Success.
- Empty results.
- Error.
- Refetching.
- Pagination.
- Request cancellation.
- Stale responses.
- Duplicate submissions.

Avoid allowing an old request to overwrite newer user intent.

## Authentication State

- Keep session state consistent.
- Handle token expiration and refresh.
- Avoid exposing secrets in UI state.
- Clear user-specific caches on logout.
- Handle multiple tabs where applicable.
- Do not rely on client-side state as authorization enforcement.

## Performance

- Subscribe to only the state a component needs.
- Avoid unnecessarily broad Context updates.
- Use selectors when supported.
- Split large state consumers.
- Avoid excessive state synchronization effects.
- Measure before adding complex optimization.

## Testing

Test:
- Initial state.
- State transitions.
- Async success and failure.
- Concurrent requests.
- Optimistic updates and rollback.
- Persistence and restoration.
- Logout and cache invalidation.
- Browser history behavior for URL state.

## Anti-Patterns

- Storing every value globally.
- Duplicating server data in multiple stores.
- Using effects to synchronize derivable state.
- Keeping URL filters disconnected from browser navigation.
- Using Context for high-frequency updates without considering its behavior.
- Introducing overlapping state libraries.
- Treating client-side authentication state as security enforcement.

## Review Checklist

- [ ] State categories are identified.
- [ ] Ownership is clear.
- [ ] State lifetime is appropriate.
- [ ] Server and client state are separated.
- [ ] Derived values are not unnecessarily duplicated.
- [ ] Async transitions are handled.
- [ ] Persistence is intentional.
- [ ] Component updates are reasonable.
- [ ] Important transitions are tested.

## Expected Output

Provide:

1. State classification.
2. Recommended state-management approach.
3. State ownership model.
4. Implementation structure.
5. Async and error-handling strategy.
6. Persistence and URL strategy.
7. Testing approach.
8. Performance considerations.

## Related Skills

- `react-architecture`
- `react-component-engineering`
- `react-performance`
- `api-ui-integration`
- `state-management`
