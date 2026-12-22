
---
name: desktop-native-integration
description: Integrate desktop applications with operating-system capabilities including filesystem, clipboard, menus, notifications, system tray, deep links, and native services.
---

# Desktop Native Integration

## Purpose

Integrate desktop applications with operating-system features while maintaining security, reliability, and platform compatibility.

## When to Use

- Implementing filesystem access.
- Supporting file import and export.
- Integrating clipboard functionality.
- Creating system tray applications.
- Implementing native notifications.
- Adding OS menus and dialogs.
- Registering file associations or deep links.
- Integrating native platform APIs.

## Core Integration Areas

### 1. Filesystem

Consider:
- Open and save dialogs.
- File and directory selection.
- File import and export.
- File permissions.
- Large file handling.
- File watching.
- Temporary files.
- Backup and recovery.

Use user-selected paths and appropriate OS permissions.

Do not assume arbitrary filesystem access is safe.

### 2. Clipboard

Support:
- Copy text.
- Paste text.
- Copy images.
- Paste images.
- Supported custom formats.

Validate imported clipboard content.

Avoid exposing sensitive copied content through logs.

### 3. Native Menus

Support:
- Application menus.
- Context menus.
- Edit menus.
- View menus.
- Window menus.
- Platform-standard menu behavior.

Keep menu actions consistent with keyboard shortcuts.

### 4. System Tray

When appropriate, support:
- Application status.
- Quick actions.
- Open or restore window.
- Background operation.
- Exit application.

Do not make the tray the only way to access important functionality.

### 5. Notifications

Consider:
- Notification permissions.
- Notification actions.
- Deep-link navigation.
- Duplicate notifications.
- Sensitive content.
- User preferences.

### 6. File Associations and Deep Links

Support registration where required.

Validate:
- File extension.
- File content.
- Input parameters.
- External URLs.
- Application state before opening resources.

Never trust an incoming file or URL solely because the OS launched the application.

### 7. Native APIs and Bridges

When integrating native functionality:

- Isolate platform-specific code.
- Define clear interfaces.
- Handle errors consistently.
- Validate inputs at the native boundary.
- Document supported OS versions.
- Release native resources.

### 8. Printing and Export

Where applicable, consider:
- Print preview.
- Printer selection.
- Export formats.
- Page size.
- Margins.
- Rendering consistency.
- Cancellation and failures.

## Engineering Workflow

1. Identify the required OS capability.
2. Determine platform support.
3. Select an appropriate native API or maintained library.
4. Define permissions and security boundaries.
5. Implement the integration behind a clear interface.
6. Handle platform-specific errors.
7. Validate external input.
8. Test on supported operating systems.
9. Document configuration requirements.

## Security Principles

- Follow least privilege.
- Validate file paths and inputs.
- Prevent path traversal.
- Avoid exposing secrets.
- Restrict privileged native operations.
- Validate external URLs and file contents.
- Keep application sandboxing where supported.
- Avoid arbitrary shell command execution.

## Anti-Patterns

- Unrestricted filesystem access.
- Trusting imported files.
- Running arbitrary shell commands.
- Duplicating native integration logic across features.
- Ignoring OS-specific behavior.
- Leaking temporary files.
- Exposing privileged operations to untrusted content.

## Review Checklist

- [ ] OS capability requirements are defined.
- [ ] Supported platforms are verified.
- [ ] Native interfaces are isolated.
- [ ] Permissions follow least privilege.
- [ ] Files and URLs are validated.
- [ ] Error and cancellation behavior is handled.
- [ ] Native resources are cleaned up.
- [ ] Security boundaries are reviewed.
- [ ] Multiple operating systems are tested.

## Expected Output

Provide:
1. Required native capability.
2. Platform compatibility.
3. API or library recommendation.
4. Integration architecture.
5. Security considerations.
6. Failure and recovery behavior.
7. Platform testing scenarios.

## Related Skills

- desktop-ui-engineering
- desktop-window-management
- desktop-keyboard-accessibility
- desktop-security
- desktop-performance
- security-review
