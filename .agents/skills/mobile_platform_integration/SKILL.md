
---
name: mobile-platform-integration
description: Integrate mobile applications with native device capabilities including camera, gallery, files, media, location, biometrics, Bluetooth, and platform services.
---

# Mobile Platform Integration

## Purpose

Integrate application features with Android and iOS device capabilities safely and consistently.

## When to Use

- Accessing the camera.
- Selecting photos and videos.
- Uploading and downloading files.
- Recording audio.
- Using location services.
- Implementing biometric authentication.
- Integrating Bluetooth or NFC.
- Building native modules or platform channels.

## Supported Integration Areas

### 1. Camera

Consider:
- Camera permission.
- Camera availability.
- Front and rear cameras.
- Capture resolution.
- Orientation.
- Flash.
- Capture errors.
- Resource cleanup.

Handle camera lifecycle correctly when users leave or interrupt the screen.

### 2. Photos and Media

Support:
- Image selection.
- Video selection.
- Multiple selection.
- Preview.
- Compression.
- Metadata.
- Limited photo-library access.

Respect platform privacy controls and supported system pickers.

### 3. File System

Consider:
- File selection.
- Import and export.
- Temporary files.
- Persistent storage.
- File size limits.
- MIME types.
- File cleanup.
- Storage permissions.

Never assume a selected file remains accessible indefinitely. Handle temporary file references appropriately.

### 4. Location

Consider:
- Foreground location.
- Background location.
- Approximate versus precise access.
- Permission denial.
- Location availability.
- Battery impact.

Request the minimum level of access required by the feature.

### 5. Biometrics

Examples:
- Fingerprint.
- Face authentication.

Use platform-supported authentication APIs.

Do not store biometric templates in the application.

Biometrics should complement a secure authentication architecture, not replace backend authorization.

### 6. Bluetooth and NFC

Consider:
- Device discovery.
- Pairing.
- Connection state.
- Disconnection.
- Platform permission requirements.
- Unsupported hardware.
- Timeout and recovery.

### 7. Native Integration

For framework applications:

- Use maintained plugins where appropriate.
- Build native modules only when needed.
- Define a clear bridge contract.
- Handle platform-specific errors.
- Keep platform code isolated.
- Document native configuration requirements.

### 8. Media Export and Sharing

Consider:
- Export formats.
- Resolution.
- File naming.
- Storage destination.
- Share sheets.
- Cancellation.
- Export progress.
- Temporary file cleanup.

## Engineering Workflow

1. Identify the required device capability.
2. Confirm Android and iOS support.
3. Check framework/plugin compatibility.
4. Define permissions and privacy requirements.
5. Select native APIs or a maintained plugin.
6. Implement the platform integration.
7. Handle unsupported devices and failures.
8. Handle resource lifecycle and cleanup.
9. Test on physical devices.
10. Document configuration and limitations.

## Security and Privacy

- Request only necessary permissions.
- Avoid logging sensitive device data.
- Protect files and temporary exports.
- Validate imported file types and sizes.
- Do not trust file metadata.
- Protect credentials and tokens.
- Explain why sensitive access is needed.

## Anti-Patterns

- Requesting broad permissions unnecessarily.
- Assuming all devices have identical hardware.
- Ignoring platform API differences.
- Using abandoned plugins.
- Leaking camera or media resources.
- Trusting imported files without validation.
- Storing sensitive information in plain text.

## Review Checklist

- [ ] Required device capabilities are identified.
- [ ] Platform compatibility is checked.
- [ ] Permissions are minimal and contextual.
- [ ] Failure and cancellation are handled.
- [ ] Native resources are released.
- [ ] File handling is secure.
- [ ] Privacy requirements are respected.
- [ ] Physical-device testing is completed.
- [ ] Platform configuration is documented.

## Expected Output

Provide:
1. Required device capability.
2. Platform compatibility.
3. Permission requirements.
4. Plugin or native API recommendation.
5. Integration architecture.
6. Failure and recovery behavior.
7. Security considerations.
8. Device testing scenarios.

## Related Skills

- mobile-ui-engineering
- mobile-lifecycle-permissions
- mobile-offline-first
- mobile-performance
- security-review
- api-ui-integration
