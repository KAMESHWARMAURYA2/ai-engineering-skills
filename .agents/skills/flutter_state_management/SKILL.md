
---
name: flutter-state-management
description: Design predictable Flutter state management for local UI state, shared application state, asynchronous operations, and complex feature workflows. Use when selecting or implementing Provider, Riverpod, Bloc, Cubit, or other state-management approaches.
---

# Flutter State Management

## Purpose

Manage application state predictably, with clear ownership, controlled updates, testability, and minimal unnecessary widget rebuilds.

## When to Use

- Selecting a state-management approach.
- Implementing application or feature state.
- Managing API loading and error states.
- Sharing state between screens.
- Building complex multi-step workflows.
- Debugging stale or inconsistent UI.
- Reducing unnecessary rebuilds.

## Understand State Categories

### 1. Ephemeral UI State

State that belongs to a small UI area.

Examples:
- Password visibility.
- Selected tab.
- Expanded or collapsed section.
- Temporary animation state.
- Text-field focus.

Use local mechanisms such as `StatefulWidget`, `ValueNotifier`, or another lightweight approach.

### 2. Feature State

State shared within a feature.

Examples:
- Editor document.
- Cart contents.
- User profile.
- Search results.
- Form submission status.

Use an appropriate feature-level state-management solution.

### 3. Application State

State shared across multiple features.

Examples:
- Authenticated user.
- Application configuration.
- Theme preference.
- Session information.

Keep global state limited to genuinely shared concerns.

### 4. Server State

Data obtained from APIs or remote services.

Examples:
- Product catalogue.
- User transactions.
- Notifications.
- Remote configuration.

Account for caching, loading, refresh, pagination, and failure states.

## State Management Selection

Choose based on project needs rather than popularity.

| Approach | Appropriate use |
|---|---|
| StatefulWidget | Local, short-lived UI state |
| ValueNotifier | Simple observable values |
| Provider | Dependency exposure and straightforward shared state |
| Riverpod | Composable, testable dependency and state management |
| Bloc/Cubit | Explicit event/state flows and structured feature logic |

Do not introduce multiple competing state-management frameworks without a clear reason.

## State Modeling

Represent important states explicitly.

Example:

```dart
sealed class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserProfile profile;

  ProfileLoaded(this.profile);
}

class ProfileFailure extends ProfileState {
  final String message;

  ProfileFailure(this.message);
}
```

Use immutable state where practical.

Avoid representing unrelated states using many independent booleans when they can produce invalid combinations.

## State Ownership

For every state variable, determine:

1. Who owns it?
2. Which widgets observe it?
3. Who can update it?
4. How long should it live?
5. Does it need persistence?
6. Does it need to survive navigation?
7. Can it be reconstructed from server data?

Keep state as close as practical to its consumers.

## Asynchronous State

Handle all important asynchronous outcomes:

- Initial.
- Loading.
- Success.
- Empty.
- Error.
- Refreshing.
- Pagination where applicable.

Consider:
- Request cancellation or stale responses.
- Duplicate submissions.
- Retry behavior.
- Network connectivity.
- Race conditions.
- Disposing resources correctly.

## State Management Workflow

1. Identify the state and its lifetime.
2. Identify its owner and consumers.
3. Choose the simplest suitable mechanism.
4. Define immutable state and update operations.
5. Separate business rules from widgets.
6. Handle asynchronous outcomes.
7. Test transitions and edge cases.
8. Verify rebuild behavior.

## Performance

- Watch only the state required by a widget.
- Split large consumers into smaller widgets.
- Avoid broadcasting frequently changing state globally.
- Do not rebuild entire screens for a small local change.
- Use selectors or equivalent mechanisms when supported.
- Profile before adding complex optimizations.

## Testing

Test:
- Initial state.
- Valid state transitions.
- Invalid operations.
- Loading and failure behavior.
- Concurrent or repeated actions.
- Disposal and lifecycle behavior.
- State persistence where required.

## Anti-Patterns

- Putting all state in one global controller.
- Using local widget state for long-lived shared business state.
- Updating state from unrelated widgets.
- Mutating shared state without a clear update mechanism.
- Mixing API calls, business rules, and UI rendering in one class.
- Using multiple booleans that allow contradictory states.
- Introducing a state-management framework for a trivial screen.

## Review Checklist

- [ ] State ownership is explicit.
- [ ] State lifetime is appropriate.
- [ ] State transitions are predictable.
- [ ] Asynchronous states are handled.
- [ ] Widgets observe only necessary state.
- [ ] Errors and retries are considered.
- [ ] Important transitions are tested.
- [ ] No unnecessary global state exists.

## Expected Output

Provide:

1. State classification.
2. Recommended state-management approach and reasoning.
3. State model.
4. Implementation and dependency boundaries.
5. Async and error-handling behavior.
6. Tests.
7. Performance considerations.

## Related Skills

- `flutter-architecture`
- `flutter-widget-engineering`
- `api-ui-integration`
- `mobile-offline-first`
- `ui-architecture`
