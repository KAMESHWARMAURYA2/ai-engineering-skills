
---
name: react-native-navigation
description: Design typed and maintainable React Native navigation using stacks, tabs, drawers, nested navigators, deep links, authentication flows, and navigation lifecycle handling. Use when implementing or reviewing application navigation.
---

# React Native Navigation Engineering

## Purpose

Build predictable mobile navigation that supports nested screens, authentication, deep linking, application lifecycle, and platform conventions.

## When to Use

- Designing application navigation.
- Implementing stack, tab, or drawer navigation.
- Building authentication flows.
- Adding deep links.
- Handling notification-driven navigation.
- Passing parameters between screens.
- Managing navigation state restoration.

## Core Principles

1. Use a clear navigation hierarchy.
2. Type route names and parameters.
3. Separate authentication and application flows.
4. Avoid tightly coupling screens to navigation implementation.
5. Handle Android back behavior deliberately.
6. Support deep links securely.
7. Avoid passing large objects through route parameters.
8. Preserve predictable navigation history.

## Navigation Selection

Common React Native navigation patterns:

- Stack navigation for hierarchical flows.
- Bottom tabs for primary application sections.
- Drawer navigation for secondary destinations.
- Nested navigators for complex applications.
- Modal routes for temporary tasks.

Choose a navigation library appropriate to the application, commonly React Navigation or Expo Router.

Do not mix multiple navigation systems without a clear architectural reason.

## Example Navigation Structure

```text
Application
├── RootNavigator
│   ├── AuthenticationFlow
│   │   ├── Login
│   │   ├── Register
│   │   └── ForgotPassword
│   └── MainFlow
│       ├── HomeTabs
│       │   ├── Home
│       │   ├── Search
│       │   └── Profile
│       └── EditorStack
│           ├── Editor
│           └── ExportPreview
```

Adapt the structure to actual product workflows.

## Typed Navigation

- Define route parameter types.
- Avoid arbitrary string route names.
- Define required and optional parameters.
- Handle missing or invalid parameters.
- Avoid passing large mutable objects through navigation.

Prefer passing stable IDs and loading the required data through feature services.

## Authentication Navigation

Define clear behavior for:

- Unauthenticated users.
- Authenticated users.
- Expired sessions.
- Logout.
- Account switching.
- Session restoration.

Do not rely only on hiding a screen to protect sensitive data. Authorization must also be enforced by the backend.

## Deep Links

For each deep link:

1. Define supported URL patterns.
2. Validate route parameters.
3. Define authentication requirements.
4. Handle missing resources.
5. Prevent unsafe navigation.
6. Define fallback behavior.

Never trust external deep-link parameters as authorization proof.

## Notification Navigation

- Handle notification taps when the app is active.
- Handle notification taps when the app is in the background.
- Handle cold-start notification navigation.
- Validate notification payloads.
- Avoid navigating before the navigation container is ready.
- Prevent duplicate navigation events.

## Android Back Behavior

- Define behavior for nested navigators.
- Respect expected system back behavior.
- Handle unsaved changes.
- Avoid unexpected application exits.
- Test modal and keyboard interactions.

## Navigation State and Lifecycle

Consider:
- Screen focus and blur.
- Background and foreground transitions.
- Navigation state persistence.
- Route restoration.
- Unsaved editor changes.
- Cleanup of screen-specific resources.

Do not assume mounting and unmounting always correspond to screen visibility.

## Testing

Test:
- Main navigation flows.
- Authentication transitions.
- Back behavior.
- Deep links.
- Notification navigation.
- Invalid route parameters.
- Nested navigation.
- Restoration where required.

## Anti-Patterns

- Navigating through untyped string literals everywhere.
- Passing entire application objects through route parameters.
- Duplicating authentication checks across screens.
- Ignoring cold-start notification behavior.
- Assuming screen blur means component unmount.
- Trusting deep links for access control.
- Creating circular navigation dependencies.

## Review Checklist

- [ ] Navigation hierarchy is clear.
- [ ] Route parameters are typed.
- [ ] Authentication flow is consistent.
- [ ] Back behavior is predictable.
- [ ] Deep links are validated.
- [ ] Notification navigation is covered.
- [ ] Screen lifecycle is considered.
- [ ] Important routes are tested.

## Expected Output

Provide:

1. Navigation hierarchy.
2. Navigator selection and rationale.
3. Typed route definitions.
4. Authentication flow.
5. Deep-link configuration.
6. Notification navigation behavior.
7. Back and lifecycle handling.
8. Tests.

## Related Skills

- `react-native-architecture`
- `react-native-state-management`
- `react-native-component-engineering`
- `mobile-lifecycle-permissions`
- `mobile-gestures-interactions`
- `navigation-routing`
