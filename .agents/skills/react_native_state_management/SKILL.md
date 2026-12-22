
---
name: react-native-state-management
description: Design predictable React Native state management for local UI state, shared feature state, server data, caching, and asynchronous workflows. Use when selecting or implementing Context, Redux Toolkit, Zustand, TanStack Query, or other state-management solutions.
---

# React Native State Management

## Purpose

Manage React Native application state with clear ownership, predictable updates, reliable asynchronous behavior, and minimal unnecessary rendering.

## When to Use

- Selecting a state-management library.
- Sharing state between screens.
- Managing API data and caching.
- Implementing authentication state.
- Building complex workflows.
- Managing offline and persisted state.
- Debugging inconsistent UI or stale data.

## Understand State Categories

### 1. Local UI State

Examples:
- Modal visibility.
- Password visibility.
- Selected tab.
- Expanded sections.
- Temporary input state.

Use `useState`, `useReducer`, or another lightweight local mechanism.

### 2. Shared Client State

Examples:
- Shopping cart.
- Editor document.
- User preferences.
- Multi-screen workflows.

Use Context, Zustand, Redux Toolkit, or another suitable store based on application complexity.

### 3. Server State

Examples:
- User profiles.
- Product lists.
- Transactions.
- Notifications.

Consider TanStack Query or an equivalent server-state solution for fetching, caching, invalidation, and synchronization.

### 4. Persisted State

Examples:
- Theme preference.
- Draft documents.
- Offline user data.
- Session metadata.

Define persistence requirements explicitly. Use secure storage for sensitive credentials.

## Technology Selection

| Technology | Suitable use |
|---|---|
| useState | Local component state |
| useReducer | Related state transitions |
| Context API | Dependency or relatively low-frequency shared state |
| Zustand | Lightweight shared client state |
| Redux Toolkit | Structured, complex application state |
| TanStack Query | Remote data fetching and caching |

These tools solve different problems. Avoid choosing one library to handle every type of state.

## Core Principles

1. Define state ownership.
2. Separate server state from client state.
3. Prefer predictable state transitions.
4. Avoid duplicated sources of truth.
5. Keep state as local as practical.
6. Use immutable updates.
7. Avoid unnecessary global state.
8. Make persistence intentional.

## State Design Workflow

1. Identify each state variable.
2. Classify its category.
3. Determine its owner and lifetime.
4. Identify its consumers.
5. Select an appropriate mechanism.
6. Define update operations.
7. Define loading and error behavior.
8. Add persistence only when required.
9. Test state transitions and edge cases.

## Async State

Handle:
- Initial loading.
- Success.
- Empty results.
- Error.
- Refreshing.
- Pagination.
- Cancellation or stale requests.
- Duplicate submissions.

Do not allow a late response from an earlier request to overwrite newer user intent.

## Authentication State

- Keep authentication state centralized.
- Securely store credentials or refresh tokens.
- Handle token expiration.
- Coordinate refresh operations.
- Handle logout and session invalidation.
- Clear user-specific cached data when appropriate.
- Do not expose tokens in logs or UI state unnecessarily.

## Performance

- Subscribe only to the state needed by a component.
- Split large state consumers.
- Avoid broad Context updates for frequently changing data.
- Use selectors where supported.
- Avoid excessive state synchronization through effects.
- Profile before introducing complex optimizations.

## Testing

Test:
- Initial state.
- State transitions.
- Async success and failure.
- Concurrent requests.
- Repeated actions.
- Persistence and restoration.
- Logout and cache invalidation.
- Component behavior when state changes.

## Anti-Patterns

- Putting all state in one global store.
- Duplicating server data in multiple stores.
- Using Context for high-frequency updates without considering its behavior.
- Using effects to synchronize state that can be derived.
- Storing secrets in ordinary unencrypted storage.
- Ignoring stale network responses.
- Introducing multiple libraries with overlapping responsibilities.

## Review Checklist

- [ ] State is correctly classified.
- [ ] Ownership and lifetime are clear.
- [ ] Server and client state are separated.
- [ ] Updates are predictable.
- [ ] Async states are handled.
- [ ] Sensitive state is protected.
- [ ] Re-rendering is reasonable.
- [ ] Important transitions are tested.

## Expected Output

Provide:

1. State classification.
2. Recommended state-management tools.
3. State ownership model.
4. Implementation structure.
5. Async and error-handling strategy.
6. Persistence strategy.
7. Testing approach.
8. Performance considerations.

## Related Skills

- `react-native-architecture`
- `react-native-component-engineering`
- `react-native-navigation`
- `api-ui-integration`
- `mobile-offline-first`
- `state-management`
