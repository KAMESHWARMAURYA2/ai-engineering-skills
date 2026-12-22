
---
name: mobile-lifecycle-permissions
description: Handle mobile application lifecycle, runtime permissions, background execution, app state restoration, notifications, and interruption recovery on Android and iOS.
---

# Mobile Lifecycle and Permissions

## Purpose

Ensure mobile applications behave reliably when interrupted, resumed, backgrounded, terminated, or restricted by the operating system.

## When to Use

- Implementing application startup and shutdown behavior.
- Handling Android and iOS lifecycle events.
- Requesting runtime permissions.
- Implementing push notifications.
- Supporting background tasks.
- Restoring application state.
- Handling calls, app switching, and interruptions.

## Core Principles

### 1. Application Lifecycle

Account for lifecycle transitions such as:

- Launch.
- Foreground.
- Active.
- Inactive.
- Background.
- Suspended.
- Terminated.

Exact lifecycle events differ by platform and framework.

Do not assume the application will always receive a graceful shutdown callback.

### 2. State Preservation

Preserve important user progress.

Examples:
- Draft form data.
- Current editor document.
- Selected media.
- Navigation position.
- Upload or download progress.

Persist important data at appropriate checkpoints rather than only when the app closes.

### 3. Runtime Permissions

Request permissions only when needed.

Examples:
- Camera.
- Microphone.
- Photos and media.
- Location.
- Notifications.
- Bluetooth.

Explain why the permission is required before requesting it where appropriate.

### 4. Permission States

Handle:
- Not requested.
- Granted.
- Denied.
- Permanently denied or restricted.
- Limited access.
- Revoked later by the user.

Provide a recovery path when access is denied.

Do not repeatedly prompt users who have already declined.

### 5. Background Execution

Operating systems restrict background work to preserve battery and resources.

Use platform-supported mechanisms for:
- Background uploads.
- Scheduled synchronization.
- Location updates.
- Notifications.
- Long-running tasks.

Do not assume a background task will run at an exact time.

### 6. Notifications

Handle:
- Permission requests.
- Notification registration.
- Token refresh.
- Notification delivery.
- Notification tap.
- Deep-link navigation.
- Duplicate notifications.

Never put sensitive information in notification content without considering privacy.

### 7. Interruption Recovery

Consider:
- Incoming calls.
- App switching.
- Low memory termination.
- Device restart.
- Network changes.
- Permission revocation.

## Engineering Workflow

1. Identify lifecycle requirements.
2. Identify required platform permissions.
3. Define when each permission is requested.
4. Define denial and recovery behavior.
5. Identify state that must survive interruptions.
6. Choose appropriate persistence.
7. Implement background work using platform-supported APIs.
8. Implement notification registration and handling.
9. Test interruption and restoration scenarios.
10. Validate behavior on supported OS versions.

## Anti-Patterns

- Requesting all permissions at first launch.
- Assuming permissions remain granted forever.
- Relying on shutdown callbacks to save critical data.
- Running unrestricted background work.
- Ignoring low-memory termination.
- Repeated permission prompts.
- Performing sensitive operations from notification payloads without validation.

## Review Checklist

- [ ] Lifecycle transitions are understood.
- [ ] Important state is persisted.
- [ ] Permissions are requested contextually.
- [ ] Denial and restricted states are handled.
- [ ] Background execution follows OS restrictions.
- [ ] Notifications handle token changes.
- [ ] Deep links are validated.
- [ ] Interruption recovery is tested.
- [ ] Privacy is considered.

## Expected Output

Provide:
1. Lifecycle behavior.
2. Permission matrix.
3. State preservation strategy.
4. Background execution strategy.
5. Notification handling.
6. Failure and recovery behavior.
7. Android and iOS test scenarios.

## Related Skills

- mobile-ui-engineering
- mobile-offline-first
- mobile-platform-integration
- navigation-routing
- security-review
- mobile-performance
