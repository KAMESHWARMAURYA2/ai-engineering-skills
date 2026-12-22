
---
name: ui-security-review
description: Review frontend, mobile, and desktop UI implementations for security vulnerabilities involving XSS, unsafe rendering, authentication, authorization, sensitive data, storage, navigation, and platform boundaries.
---

# UI Security Review

## Purpose

Identify and prevent security vulnerabilities in user interface applications.

Review the complete client-side security boundary and its interactions with backend services.

## When to Use

Use this skill when:
- Reviewing frontend pull requests.
- Implementing authentication.
- Handling user input.
- Rendering HTML or rich content.
- Uploading or downloading files.
- Storing tokens or sensitive data.
- Integrating third-party scripts.
- Implementing deep links.
- Building Electron or Tauri applications.
- Preparing a security-sensitive release.

## Security Review Areas

### 1. Input Handling

Check:
- User input validation.
- Output encoding.
- URL validation.
- File type and size validation.
- Unsafe HTML rendering.
- Rich text sanitization.

Never assume frontend validation replaces backend validation.

### 2. Cross-Site Scripting (XSS)

Review:
- Dynamic HTML rendering.
- Unsafe DOM APIs.
- User-generated content.
- Third-party content.
- Rich text editors.
- URL-based content.

Use safe rendering APIs and context-appropriate sanitization.

### 3. Authentication and Authorization

Verify:
- Authentication state handling.
- Session expiration.
- Logout behavior.
- Token exposure.
- Protected routes.
- Permission-dependent UI.

Hiding a UI element is not authorization. The backend must enforce access control.

### 4. Sensitive Data Protection

Review:
- Local storage.
- Session storage.
- Cookies.
- Logs.
- Analytics.
- Error messages.
- Browser caches.
- Screenshots and clipboard handling where relevant.

Avoid storing secrets in client-side code or browser-accessible storage without a justified security design.

### 5. API Communication

Check:
- HTTPS.
- Credential handling.
- CSRF protection where applicable.
- CORS assumptions.
- Response validation.
- Error information leakage.
- Retry behavior.
- Sensitive query parameters.

### 6. File Upload and Download

Verify:
- File size limits.
- File type validation.
- Safe filenames.
- URL validation.
- Download handling.
- Server-side content inspection.

### 7. Third-Party Dependencies

Review:
- Dependency vulnerabilities.
- Package provenance.
- Unnecessary permissions.
- Third-party scripts.
- Supply-chain exposure.
- Dependency update practices.

### 8. Desktop Security

For Electron and Tauri applications, review:
- Renderer and native-process boundaries.
- IPC authorization.
- Command execution.
- Filesystem permissions.
- Navigation restrictions.
- External URL handling.
- Application updates.
- Secret storage.

For Electron, pay particular attention to context isolation, sandboxing, Node.js integration, and IPC validation.

For Tauri, review command exposure, capabilities, permissions, and allowlists or their version-specific equivalents.

## Review Workflow

1. Understand the application's architecture.
2. Identify sensitive data and trust boundaries.
3. Trace user input to rendering and backend operations.
4. Inspect authentication and authorization.
5. Inspect storage and communication.
6. Review dependencies and platform integration.
7. Identify exploitable attack paths.
8. Assign severity and impact.
9. Recommend specific fixes.
10. Verify fixes with tests.

## Severity Classification

- Critical: Directly exploitable compromise with severe impact.
- High: Significant exposure or privilege/security boundary failure.
- Medium: Exploitable weakness with limited or conditional impact.
- Low: Defense-in-depth issue or limited security impact.
- Informational: Improvement opportunity without a confirmed vulnerability.

Severity must reflect exploitability and actual impact, not just the presence of a suspicious code pattern.

## Common Anti-Patterns

- Trusting frontend authorization.
- Embedding secrets in frontend bundles.
- Rendering untrusted HTML.
- Accepting arbitrary navigation URLs.
- Exposing unrestricted desktop IPC.
- Logging authentication tokens.
- Treating CORS as authentication.
- Ignoring dependency advisories.

## Completion Checklist

- [ ] User input is handled safely.
- [ ] Dynamic content is rendered safely.
- [ ] Authentication is handled correctly.
- [ ] Authorization is enforced by backend services.
- [ ] Sensitive data is protected.
- [ ] API communication is secure.
- [ ] File operations are validated.
- [ ] Dependencies are reviewed.
- [ ] Desktop boundaries are secured where applicable.
- [ ] Findings include severity and remediation.

## Expected Output

Provide:
1. Security scope.
2. Trust-boundary overview.
3. Findings with file and line references.
4. Severity and impact.
5. Exploitation conditions.
6. Recommended remediation.
7. Verification tests.
8. Residual risks.

Never claim an application is completely secure based only on a code review.

## Related Skills

- security-review
- api-design-review
- ui-code-review
- backend-code-review
- desktop-security
