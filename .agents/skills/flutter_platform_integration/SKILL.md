
---
name: flutter-platform-integration
description: Integrate Flutter applications with Android, iOS, and native platform capabilities using plugins, platform channels, permissions, lifecycle handling, and native APIs. Use when accessing device features or integrating platform-specific functionality.
---

# Flutter Platform Integration

## Purpose

Integrate Flutter applications with native Android and iOS capabilities safely, reliably, and consistently.

## When to Use

- Accessing camera, gallery, microphone, or files.
- Implementing push notifications.
- Integrating biometric authentication.
- Accessing location or device information.
- Implementing background tasks.
- Using native Android or iOS SDKs.
- Writing platform channels or custom plugins.
- Debugging platform-specific behavior.

## Core Principles

1. Prefer maintained Flutter plugins when they meet the requirement.
2. Understand platform-specific behavior before integration.
3. Request permissions only when needed.
4. Explain permission requirements to users.
5. Handle denied and permanently denied permissions.
6. Respect Android and iOS lifecycle behavior.
7. Keep native integration behind well-defined interfaces.
8. Secure sensitive device data.

## Integration Selection

Use this decision process:

1. Is there a maintained plugin that supports the required platforms?
2. Does it support the required OS versions?
3. Does it expose all necessary capabilities?
4. Are its maintenance and security acceptable?
5. If not, can the functionality be implemented with an existing native SDK?
6. Is a platform channel or custom plugin justified?

Do not write native integration code when a suitable maintained plugin already solves the problem.

## Permissions

For every permission:

- Identify the actual product requirement.
- Check Android and iOS permission policies.
- Configure platform manifests and usage descriptions.
- Request permission at the point of need.
- Explain why access is needed.
- Handle denial gracefully.
- Provide a recovery path when access is permanently denied.
- Avoid repeatedly prompting users who have declined.

Never assume permission has been granted because the application previously accessed the feature.

## Platform Channels

Use platform channels when Flutter needs to communicate with native code.

Choose an appropriate communication mechanism:

- MethodChannel for request/response operations.
- EventChannel for native event streams.
- BasicMessageChannel for structured message exchange.

Define:
- Channel names.
- Method contracts.
- Input and output types.
- Error behavior.
- Lifecycle ownership.
- Platform support.

Keep native implementation details outside presentation widgets.

## Native SDK Integration

- Review official SDK documentation.
- Verify supported platform versions.
- Configure native build files correctly.
- Manage credentials securely.
- Avoid hardcoding secrets in application source.
- Understand SDK initialization and shutdown.
- Handle native exceptions and callbacks.
- Test on real devices.

## Lifecycle Management

Consider:
- App foreground/background transitions.
- Screen and route visibility.
- Activity recreation on Android.
- iOS application lifecycle.
- Camera and microphone resource ownership.
- Interrupted uploads and downloads.
- Background execution restrictions.

Do not assume background execution is unlimited or guaranteed.

## File and Media Integration

For camera, gallery, and file access:

- Handle cancellation.
- Validate file type and size.
- Handle large media without loading everything into memory.
- Consider temporary file cleanup.
- Preserve required metadata.
- Handle orientation and image decoding.
- Use secure storage for sensitive files when necessary.

## Notifications

For push notifications:

- Handle permission requests.
- Register device tokens securely.
- Handle token refresh.
- Support foreground and background message behavior.
- Validate notification payloads.
- Handle notification tap navigation.
- Avoid exposing sensitive information in notification previews.

## Security

- Do not expose private API keys in the client application.
- Validate data received from native APIs.
- Protect sensitive local information.
- Use secure storage for tokens and credentials.
- Validate deep links and external intents.
- Apply platform-specific security controls.
- Do not trust client-side authorization as a substitute for server authorization.

## Testing

Test:
- Android and iOS separately.
- Permission granted and denied cases.
- Unsupported device capabilities.
- Lifecycle interruption.
- Native integration failures.
- Plugin initialization.
- Device-specific behavior.
- Real hardware where emulators are insufficient.

## Anti-Patterns

- Calling native functionality directly from UI widgets.
- Assuming Android and iOS behave identically.
- Requesting every permission at startup.
- Storing secrets in source code.
- Ignoring lifecycle and resource cleanup.
- Trusting unvalidated platform data.
- Depending on unmaintained plugins without assessing risk.
- Testing only on emulators for hardware-dependent features.

## Review Checklist

- [ ] Plugin or native implementation is justified.
- [ ] Android and iOS support is verified.
- [ ] Permissions are configured correctly.
- [ ] Denial and failure cases are handled.
- [ ] Lifecycle behavior is correct.
- [ ] Sensitive data is protected.
- [ ] Native dependencies are documented.
- [ ] Real-device testing is performed where needed.

## Expected Output

Provide:

1. Integration approach and rationale.
2. Plugin or native SDK selection.
3. Android configuration.
4. iOS configuration.
5. Permission and lifecycle handling.
6. Flutter-to-native communication design.
7. Security considerations.
8. Testing plan.

## Related Skills

- `flutter-architecture`
- `mobile-lifecycle-permissions`
- `mobile-platform-integration`
- `mobile-offline-first`
- `security-review`
