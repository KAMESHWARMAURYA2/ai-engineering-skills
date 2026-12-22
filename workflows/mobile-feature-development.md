
# Mobile Feature Development Workflow

## 1. Purpose

This workflow defines the end-to-end engineering process for designing, implementing, testing, and delivering mobile application features.

It applies to:

- Android applications.
- iOS applications.
- Flutter applications.
- React Native applications.
- Cross-platform mobile applications.
- Native-integrated mobile applications.

The objective is to build mobile features that are:

- Intuitive and user-friendly.
- Responsive and smooth.
- Reliable across application lifecycle transitions.
- Secure.
- Battery and memory efficient.
- Accessible.
- Compatible with supported devices and operating systems.
- Maintainable and testable.

---

## 2. When to Use

Use this workflow when:

- Building a new mobile application feature.
- Creating new mobile screens.
- Implementing navigation.
- Adding forms and validation.
- Integrating backend APIs.
- Implementing authentication.
- Adding push notifications.
- Implementing camera or gallery access.
- Handling file uploads and downloads.
- Adding offline-first functionality.
- Implementing local storage.
- Integrating native SDKs.
- Adding animations and gestures.
- Improving mobile performance.
- Preparing a mobile feature for production.

For desktop applications, use `desktop-feature-development.md`.

For complex visual editing experiences, use `visual-editor-development.md`.

---

## 3. Initial Project Discovery

Before writing code, understand the existing mobile application.

### 3.1 Read Project Instructions

Inspect the following files if available:

1. `AGENTS.md`
2. `CLAUDE.md`
3. `PROJECT_PROFILE.md`
4. `README.md`
5. Platform-specific instructions.
6. Existing architecture documentation.

### 3.2 Identify Technology Stack

Determine whether the project uses Flutter, React Native, or native development.

**Flutter**
- Flutter version.
- Dart version.
- State management solution.
- Navigation solution.
- Dependency injection.
- Networking library.
- Local database.
- Platform channels.
- Build flavors.

**React Native**
- React Native version.
- React version.
- JavaScript or TypeScript.
- Expo or bare React Native.
- Navigation library.
- State management solution.
- Networking library.
- Native modules.
- New Architecture compatibility.

**Native Android**
- Kotlin or Java.
- Android SDK versions.
- Gradle configuration.
- Jetpack libraries.
- Lifecycle and navigation architecture.

**Native iOS**
- Swift version.
- Deployment target.
- SwiftUI or UIKit.
- Package management.
- Lifecycle architecture.

### 3.3 Inspect Application Architecture

Understand:

- Application entry points.
- Screen organization.
- Navigation structure.
- State management.
- Shared components.
- API service layer.
- Local storage.
- Authentication flow.
- Permission handling.
- Native integrations.
- Error handling.
- Logging.
- Existing tests.

### 3.4 Inspect Existing Features

Before implementing:

- Search for similar screens.
- Identify reusable widgets or components.
- Inspect navigation conventions.
- Understand state ownership.
- Identify existing native integrations.
- Review existing design-system components.
- Reuse existing service abstractions.

Do not create duplicate functionality.

---

## 4. Requirement Analysis

Understand the mobile user experience and expected behavior.

### 4.1 Understand the User Journey

Identify:

- Who will use the feature?
- What problem does it solve?
- How does the user access it?
- What actions can the user perform?
- What happens when the application goes into the background?
- What happens when the device loses connectivity?
- What happens when a permission is denied?
- What happens when the application is restarted?

### 4.2 Define Functional Requirements

Example: Mobile Expense Claim Feature.

- User can view allocated benefits.
- User can create an expense claim.
- User can enter claim details.
- User can capture a receipt using the camera.
- User can select an image from the gallery.
- User can upload documents.
- User can submit a claim.
- User can view claim status.
- User can retry failed uploads.

### 4.3 Define Mobile-Specific Requirements

Evaluate:

- Screen sizes.
- Device orientation.
- Touch interactions.
- Keyboard behavior.
- Application lifecycle.
- Permissions.
- Connectivity.
- Offline behavior.
- Battery usage.
- Background execution.
- Push notifications.
- Device storage.
- Deep links.

### 4.4 Define Acceptance Criteria

Example:

- Given camera permission is granted, the user can capture a receipt.
- Given camera permission is denied, the application provides an appropriate explanation.
- Given an upload fails due to network loss, the user can retry.
- Given the application moves to the background, the feature preserves required state.
- Given a successful claim submission, the user sees confirmation.

---

## 5. Skill Selection and Combination

Discover skills under `.agents/skills/`.

Read the complete `SKILL.md` instructions for relevant skills.

### 5.1 General Mobile Skills

- `mobile-ui-engineering`
- `mobile-gestures-interactions`
- `mobile-lifecycle-permissions`
- `mobile-offline-first`
- `mobile-performance`
- `mobile-platform-integration`

### 5.2 Flutter Skills

- `flutter-architecture`
- `flutter-widget-engineering`
- `flutter-state-management`
- `flutter-custom-paint-canvas`
- `flutter-animation-performance`
- `flutter-platform-integration`

### 5.3 React Native Skills

- `react-native-architecture`
- `react-native-component-engineering`
- `react-native-state-management`
- `react-native-navigation`
- `react-native-performance`
- `react-native-native-modules`

### 5.4 Shared Engineering Skills

- `ui-design-principles`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `api-ui-integration`
- `forms-validation`
- `ui-animation-motion`
- `ui-testing`
- `ui-security-review`
- `ui-code-review`
- `security-review`
- `test-review`
- `performance-review`

### 5.5 Skill Selection Rules

- Select skills according to the selected framework and feature.
- Do not load every skill unnecessarily.
- Combine mobile, UI, backend integration, security, and testing skills as needed.
- Read framework-specific skills before implementation.
- Use relevant review skills before delivery.

### 5.6 Example: Camera and Document Upload

Consider:

1. `mobile-ui-engineering`
2. `mobile-lifecycle-permissions`
3. `mobile-platform-integration`
4. `mobile-offline-first`
5. `flutter-platform-integration` or `react-native-native-modules`
6. `api-ui-integration`
7. `ui-security-review`
8. `mobile-performance`
9. `ui-testing`

---

## 6. Framework Selection

If the project already uses a framework, follow it unless a migration is explicitly required.

If the framework has not been selected, evaluate the requirements before recommending one.

### 6.1 Flutter

Consider Flutter when:

- Consistent cross-platform rendering is important.
- Complex custom UI is required.
- Canvas-based experiences are needed.
- Custom animations are central to the product.
- Shared Android and iOS UI behavior is desirable.

Evaluate:

- Dart architecture.
- Widget composition.
- Rendering and painting.
- State management.
- Platform channels.
- Plugin compatibility.
- Build size and performance.

### 6.2 React Native

Consider React Native when:

- The team has strong React and TypeScript experience.
- Reusing JavaScript or TypeScript knowledge is valuable.
- Native platform capabilities are available through supported modules.
- Cross-platform application development is required.

Evaluate:

- Component architecture.
- State management.
- Navigation.
- Native module requirements.
- JavaScript execution.
- Native rendering.
- New Architecture compatibility.
- Platform-specific behavior.

### 6.3 Framework Decision Rules

Do not choose a framework based only on popularity.

Consider:

- Product requirements.
- UI complexity.
- Native integration requirements.
- Team expertise.
- Ecosystem maturity.
- Performance requirements.
- Long-term maintenance.
- Testing and release requirements.

---

## 7. Feature Planning

For significant features, use:

`templates/FEATURE-PLAN.template.md`

Include:

- Business requirements.
- User journeys.
- Screen inventory.
- Component structure.
- Navigation.
- State management.
- API dependencies.
- Permissions.
- Offline behavior.
- Native integrations.
- Security.
- Performance.
- Testing.
- Release considerations.

### 7.1 Screen Inventory

| Screen | Purpose | Important States |
|---|---|---|
| Dashboard | Show user information | Loading, empty, error |
| Details | Show feature details | Loading, success, not found |
| Create Form | Enter information | Validation, submitting |
| Camera | Capture image | Permission, capture, error |
| Upload | Upload document | Progress, success, failure |
| History | Show previous operations | Empty, loading, error |

### 7.2 Navigation Flow

Document:

- Entry point.
- Screen transitions.
- Back navigation.
- Deep-link behavior.
- Authentication requirements.
- Modal and bottom-sheet behavior.

---

## 8. Mobile Architecture

Follow the existing project architecture.

A conceptual feature-based structure:

```text
lib-or-src/
├── app/
│   ├── navigation/
│   ├── configuration/
│   └── initialization/
│
├── core/
│   ├── networking/
│   ├── storage/
│   ├── security/
│   ├── permissions/
│   ├── errors/
│   └── utilities/
│
├── shared/
│   ├── components/
│   ├── themes/
│   └── design_system/
│
├── features/
│   └── expense_claims/
│       ├── models/
│       ├── data/
│       ├── domain/
│       ├── presentation/
│       ├── state/
│       └── tests/
│
└── main/
```

This is an illustrative structure. Follow the framework's conventions and the existing project organization.

### 8.1 Architecture Principles

- Separate presentation, business logic, and data access.
- Keep feature modules focused.
- Use dependency injection where appropriate.
- Avoid excessive global state.
- Keep platform-specific code isolated.
- Encapsulate native integrations.
- Avoid tightly coupled screens.
- Make important business logic independently testable.

---

## 9. Mobile UI Engineering

### 9.1 Screen Design

Implement:

- Appropriate layouts.
- Consistent spacing.
- Readable typography.
- Accessible controls.
- Responsive screen behavior.
- Safe-area handling.
- Keyboard-aware layouts.
- Appropriate touch targets.

### 9.2 Reusable Components

Identify reusable:

- Buttons.
- Text fields.
- Cards.
- Lists.
- Dialogs.
- Bottom sheets.
- Navigation components.
- Loading indicators.
- Error messages.
- Empty states.

Avoid creating unnecessary abstractions.

### 9.3 Platform Adaptation

Evaluate platform-specific differences:

- Android system back behavior.
- iOS navigation conventions.
- Status bar and navigation bar.
- Safe areas.
- Permission dialogs.
- Keyboard behavior.
- Native pickers.
- Haptic feedback.

Use platform-specific behavior when it improves usability or is required by platform conventions.

---

## 10. State Management

Choose state management based on the framework and complexity.

### 10.1 State Categories

**Local UI State**
- Selected tab.
- Expanded sections.
- Dialog visibility.
- Temporary input values.

**Feature State**
- Form state.
- Selected items.
- Multi-step workflows.
- User interactions.

**Server State**
- API responses.
- User information.
- Transactions.
- Paginated data.

**Persistent State**
- User preferences.
- Draft forms.
- Offline operations.
- Authentication state.

### 10.2 State Management Rules

- Keep local state local.
- Avoid unnecessary global state.
- Separate server data from UI state.
- Handle asynchronous operations explicitly.
- Prevent stale responses.
- Handle errors and retries.
- Persist only state that needs persistence.
- Consider state restoration after process termination.

### 10.3 Framework-Specific Guidance

**Flutter**

Follow the existing state-management solution, such as Riverpod, Bloc, Provider, or another established approach.

**React Native**

Follow the existing solution, such as Context, Redux Toolkit, Zustand, or another established approach.

Do not introduce another state-management library without a justified need.

---

## 11. Navigation and Deep Links

### 11.1 Navigation Standards

- Follow existing navigation architecture.
- Keep route definitions organized.
- Handle Android back navigation.
- Handle iOS navigation gestures.
- Preserve relevant screen state.
- Protect authenticated navigation.
- Handle invalid routes.
- Avoid passing large mutable objects through navigation unnecessarily.

### 11.2 Deep Links

When required, support:

- App links.
- Universal links.
- Custom URL schemes.
- Authentication redirects.
- Deep-link validation.
- Navigation to nested screens.

Ensure unauthorized or invalid deep links cannot expose protected data.

---

## 12. Application Lifecycle

Mobile applications can be interrupted at any time.

Evaluate:

- Foreground transitions.
- Background transitions.
- App termination.
- Process recreation.
- Screen locking.
- Incoming calls and interruptions.
- Navigation away from a feature.
- Background execution restrictions.

### Lifecycle Rules

- Save important user progress.
- Clean up subscriptions and resources.
- Avoid relying on in-memory state for critical operations.
- Handle interrupted uploads.
- Recover unfinished operations where appropriate.
- Avoid duplicate requests after app restoration.
- Handle background execution according to platform capabilities.

---

## 13. Permissions and Native Capabilities

Evaluate permissions only when required by the feature.

Examples:

- Camera.
- Photo library.
- Location.
- Notifications.
- Microphone.
- Bluetooth.
- Files and storage.

### 13.1 Permission Handling

- Request permission at the point of need.
- Explain why the permission is required.
- Handle denial.
- Handle permanent denial or restricted access.
- Provide a settings recovery path where appropriate.
- Avoid repeatedly prompting the user.
- Request only minimum required access.

### 13.2 Native Integrations

When integrating native capabilities:

1. Inspect existing plugins or modules.
2. Verify framework and OS compatibility.
3. Understand native permissions.
4. Implement the smallest necessary native bridge.
5. Handle native errors.
6. Test on real devices when possible.
7. Document platform-specific setup.

Never assume an integration works identically on Android and iOS.

---

## 14. API Integration

### 14.1 API Layer

Use a dedicated networking or data-access layer.

Define:

- Endpoint.
- HTTP method.
- Request payload.
- Response model.
- Authentication.
- Timeout behavior.
- Error handling.
- Retry behavior.

### 14.2 API Standards

- Use typed request and response models where supported.
- Handle authentication consistently.
- Avoid duplicate requests.
- Apply timeouts.
- Handle connectivity failures.
- Support pagination.
- Handle token expiration.
- Cancel obsolete requests where appropriate.
- Avoid exposing sensitive information.

### 14.3 UI States

Handle:

- Initial.
- Loading.
- Success.
- Empty.
- Validation error.
- Unauthorized.
- Network failure.
- Server error.
- Retry.

Do not display internal backend exception messages directly.

---

## 15. Offline-First Engineering

Use offline-first techniques when required by the product.

### 15.1 Offline Requirements

Identify:

- Which data must be available offline?
- Which actions can be performed offline?
- Which actions require server confirmation?
- How long can data remain cached?
- What happens when connectivity returns?
- How are conflicting updates resolved?

### 15.2 Offline Architecture

Consider:

- Local persistence.
- Cached server data.
- Pending operation queues.
- Synchronization.
- Retry policies.
- Conflict resolution.
- Data expiration.
- Background synchronization.

### 15.3 Synchronization Rules

- Make retried operations idempotent.
- Track pending operation status.
- Avoid duplicate writes.
- Handle server conflicts.
- Define conflict resolution explicitly.
- Preserve user changes when synchronization fails.
- Never assume connectivity is stable.

Do not build a complex offline synchronization engine if the feature only needs basic caching.

---

## 16. File and Media Handling

For image, video, and document features:

- Support required file formats.
- Validate file size.
- Handle permissions.
- Handle camera and gallery access.
- Compress media where appropriate.
- Avoid loading large files entirely into memory unnecessarily.
- Handle upload progress.
- Handle interrupted uploads.
- Clean up temporary files.
- Protect sensitive media.

For large uploads, consider resumable upload support when the backend supports it.

---

## 17. Security

Review security across application and device boundaries.

Evaluate:

- Authentication.
- Authorization.
- Secure token storage.
- Sensitive local data.
- Secure network communication.
- Certificate validation.
- Deep-link validation.
- Rooted or jailbroken device assumptions where relevant.
- Screenshot and screen-recording requirements for sensitive screens.
- Logging.
- Local database encryption where justified.
- Dependency vulnerabilities.

### Security Rules

- Do not store credentials in plain text.
- Use platform-supported secure storage for sensitive secrets.
- Do not trust client-side authorization.
- Avoid logging tokens or personal information.
- Validate server responses and external inputs.
- Use HTTPS.
- Follow platform security guidance.

Use `security-review` and `ui-security-review` where appropriate.

---

## 18. Performance and Resource Management

Evaluate:

- App startup time.
- Screen rendering.
- Frame drops.
- Memory consumption.
- CPU usage.
- Battery consumption.
- Network requests.
- Image loading.
- List rendering.
- Background tasks.
- Native bridge overhead.

### Performance Rules

- Avoid unnecessary rebuilds or re-renders.
- Use efficient list rendering.
- Optimize large images.
- Dispose of resources correctly.
- Avoid expensive work on the UI thread.
- Use background processing where appropriate.
- Avoid unnecessary polling.
- Profile before optimizing.

Use:

- `mobile-performance`
- `rendering-performance`
- `animation-performance`
- `memory-management-ui`
- Framework-specific performance skills.

---

## 19. Animation and Gestures

### Gesture Engineering

Evaluate:

- Tap.
- Long press.
- Swipe.
- Drag and drop.
- Pinch and zoom.
- Pan.
- Scroll interactions.
- Gesture conflicts.

### Animation Standards

- Keep animations smooth.
- Avoid blocking interactions.
- Respect reduced-motion preferences.
- Avoid unnecessary animation complexity.
- Handle interrupted animations.
- Ensure gestures remain responsive.
- Test on lower-end devices where relevant.

For canvas-based or complex editing features, use `visual-editor-development.md`.

---

## 20. Accessibility

Evaluate:

- Screen reader support.
- Accessible labels.
- Focus order.
- Touch target sizes.
- Color contrast.
- Text scaling.
- Dynamic type.
- Keyboard navigation where relevant.
- Reduced motion.
- Accessible validation messages.

Ensure that accessibility behavior works on both supported platforms.

---

## 21. Testing Strategy

### 21.1 Unit Tests

Test:

- Business logic.
- State management.
- Validation.
- Data transformations.
- Utility functions.
- Error handling.

### 21.2 Widget or Component Tests

Test:

- Screen rendering.
- User interactions.
- State changes.
- Loading and error states.
- Navigation behavior.
- Accessibility semantics.

### 21.3 Integration Tests

Test:

- API communication.
- Local persistence.
- Navigation flows.
- Permissions.
- File uploads.
- Authentication.
- Offline behavior.

### 21.4 End-to-End Tests

Test complete user journeys on supported platforms.

Examples:

- Login and onboarding.
- Form submission.
- Camera capture and upload.
- Offline action and synchronization.
- Push notification navigation.
- Session expiration and recovery.

### 21.5 Device Testing

Verify:

- Android and iOS behavior.
- Supported OS versions.
- Different screen sizes.
- Different pixel densities.
- Low-memory conditions where relevant.
- Network interruption.
- Permission denial.
- Application backgrounding and restoration.

Emulators and simulators are useful, but they do not replace real-device validation for all native integrations.

---

## 22. Build and Release Validation

Inspect project configuration before executing commands.

### Flutter Examples

```bash
flutter analyze
flutter test
flutter build apk
flutter build appbundle
flutter build ios
```

### React Native Examples

```bash
npm run lint
npm run typecheck
npm test
```

Use the project's actual package scripts and platform build configuration.

Additional validation:

- Android build.
- iOS build.
- Signing configuration.
- Environment-specific configuration.
- Dependency compatibility.
- Permission declarations.
- App versioning.
- Release configuration.

Do not claim a platform build succeeded unless it was actually executed.

---

## 23. Documentation

Update:

- Feature documentation.
- Navigation documentation.
- Permission requirements.
- Native setup instructions.
- API integration notes.
- Environment configuration.
- Build instructions.
- Platform-specific limitations.
- Testing instructions.

Document required native configuration changes.

---

## 24. Final Delivery Report

Use:

- `templates/FEATURE-PLAN.template.md` for significant feature plans.
- `templates/REVIEW_REPORT.template.md` for formal reviews.

The final response should contain:

### Implementation Summary

- What was implemented.
- User-facing behavior.
- Important technical decisions.

### Platform Support

| Platform | Status | Notes |
|---|---|---|
| Android | [IMPLEMENTED / NOT VERIFIED] | [Notes] |
| iOS | [IMPLEMENTED / NOT VERIFIED] | [Notes] |

### Files Changed

| File | Change | Purpose |
|---|---|---|
| [File path] | [Added / Modified / Deleted] | [Reason] |

### Native Changes

- Permissions.
- Platform configuration.
- Native modules.
- SDK integrations.

### API and Storage Changes

- API endpoints.
- Local persistence.
- Synchronization behavior.
- Data migration requirements.

### Testing Results

| Test Type | Result |
|---|---|
| Unit tests | [PASS / FAIL / NOT RUN] |
| Component tests | [PASS / FAIL / NOT RUN] |
| Integration tests | [PASS / FAIL / NOT RUN] |
| E2E tests | [PASS / FAIL / NOT RUN] |
| Android build | [PASS / FAIL / NOT RUN] |
| iOS build | [PASS / FAIL / NOT RUN] |

### Remaining Work

- Known limitations.
- Unsupported platform behavior.
- Pending integrations.
- Follow-up tasks.

### Risks

Document remaining technical and operational risks.

---

## 25. Definition of Done

- [ ] Requirements and user journeys are understood.
- [ ] Existing mobile architecture is inspected.
- [ ] Framework and platform constraints are understood.
- [ ] Relevant skills are selected and applied.
- [ ] Feature plan is completed when appropriate.
- [ ] Screen and navigation structures are defined.
- [ ] UI components are implemented.
- [ ] State management is appropriate.
- [ ] API integration is implemented.
- [ ] Lifecycle behavior is considered.
- [ ] Permissions are handled correctly.
- [ ] Offline behavior is implemented where required.
- [ ] Security requirements are addressed.
- [ ] Performance is evaluated.
- [ ] Accessibility is addressed.
- [ ] Unit tests are added or updated.
- [ ] Integration and E2E tests are added or updated where applicable.
- [ ] Supported platform builds are verified.
- [ ] Native configuration is documented.
- [ ] Final delivery report is provided.
- [ ] Remaining risks and limitations are documented.

---

## 26. Important Instructions for AI Agents

1. Inspect the existing mobile project before making changes.
2. Read project instructions and `PROJECT_PROFILE.md`.
3. Read relevant skills before claiming to apply them.
4. Follow the existing framework and architecture.
5. Do not introduce unnecessary dependencies.
6. Do not assume Android and iOS behave identically.
7. Treat lifecycle, permissions, connectivity, and resource management as core engineering concerns.
8. Do not store sensitive information insecurely.
9. Do not assume network connectivity is always available.
10. Handle interrupted and repeated operations safely.
11. Test on the platforms affected by the change.
12. Never claim tests or builds passed unless they were actually executed.
13. Avoid unrelated refactoring.
14. Ask for clarification when important platform or product behavior is ambiguous.
15. Document unverified device-specific behavior.

**The objective is to deliver a reliable mobile experience that works correctly across real devices, operating systems, lifecycle transitions, and network conditions.**
