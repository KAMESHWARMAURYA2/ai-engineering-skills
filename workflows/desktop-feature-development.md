
# Desktop Feature Development Workflow

## 1. Purpose

This workflow defines the standard process for designing, implementing, testing, and delivering features in desktop applications.

It applies to applications built with:

- Electron
- Tauri
- Native macOS applications
- Native Windows applications
- Native Linux applications
- Flutter Desktop
- Other cross-platform desktop frameworks

The workflow ensures that desktop features are reliable, secure, performant, accessible, and consistent with the operating system.

The AI agent must adapt the workflow to the existing project's technology stack and architecture rather than introducing a new framework unnecessarily.

---

## 2. When to Use

Use this workflow when:

- Developing a new desktop application feature.
- Adding a new screen, window, dialog, or panel.
- Implementing multi-window functionality.
- Adding native operating system integrations.
- Implementing file import/export functionality.
- Adding keyboard shortcuts, menus, or tray functionality.
- Integrating frontend and native backend functionality.
- Implementing background tasks or system-level operations.
- Improving desktop application performance.
- Extending Electron, Tauri, or native desktop applications.

Do not use this workflow for a purely web-based feature unless it is part of a desktop application.

---

## 3. Required Skills

Before implementation, inspect the available skills in `.agents/skills/`.

Select relevant skills based on the feature.

### Desktop engineering

- `desktop-ui-engineering`
- `desktop-window-management`
- `desktop-keyboard-accessibility`
- `desktop-native-integration`
- `desktop-performance`
- `desktop-security`

### Desktop framework skills

- `electron-architecture`
- `tauri-architecture`

Use only the framework skill matching the existing project.

### Shared engineering skills

- `ui-architecture`
- `ui-component-engineering`
- `ui-implementation`
- `state-management`
- `navigation-routing`
- `api-ui-integration`
- `accessibility-review`
- `rendering-performance`
- `memory-management-ui`
- `ui-testing`
- `ui-code-review`
- `security-review`
- `test-review`
- `engineering-review`

If a listed skill does not exist, do not assume its instructions. Continue with the available relevant skills.

---

# Phase 1: Project Discovery

## 4. Understand the Existing Project

Before modifying code, inspect the repository.

Identify:

- Application framework.
- Programming languages.
- Frontend framework.
- Native backend technology.
- Application entry points.
- Main and renderer processes, if applicable.
- Window creation and lifecycle management.
- Routing and navigation.
- State management.
- Local database and persistence.
- File system integration.
- Native operating system integrations.
- Build and packaging configuration.
- Auto-update mechanism.
- Existing testing framework.
- CI/CD and release process.

### 4.1 Identify the Desktop Platform

Determine supported platforms:

- macOS
- Windows
- Linux

Identify platform-specific requirements, including:

- Window behavior.
- Native menus.
- Keyboard shortcuts.
- File system permissions.
- Notifications.
- Application lifecycle.
- Packaging requirements.
- Signing and distribution.

Do not assume every feature behaves identically across operating systems.

### 4.2 Inspect Existing Architecture

Identify:

- Application modules.
- UI components.
- Native services.
- Communication between frontend and native layers.
- Existing reusable abstractions.
- Error handling conventions.
- Logging and monitoring.
- Existing security boundaries.

Avoid introducing duplicate implementations.

### Expected Output

Document:

1. Existing architecture.
2. Relevant source directories.
3. Reusable components and services.
4. Framework-specific constraints.
5. Potential integration risks.

---

# Phase 2: Requirement Analysis

## 5. Understand the Feature

Clarify the feature's purpose before implementation.

Identify:

- Business objective.
- Target users.
- User problems.
- Functional requirements.
- Non-functional requirements.
- Supported operating systems.
- User interactions.
- Native capabilities required.
- Data storage requirements.
- Security requirements.
- Performance expectations.

### 5.1 Desktop-Specific Requirements

Consider the following:

| Area | Questions |
|---|---|
| Windows | Does the feature need a new window or dialog? |
| Navigation | How will users navigate between screens? |
| Keyboard | Are shortcuts required? |
| Menus | Does the feature need native application menus? |
| Tray | Does it need a system tray or menu bar entry? |
| Files | Does it need file access, import, or export? |
| Clipboard | Does it need copy and paste? |
| Notifications | Are native notifications required? |
| Background | Should work continue when the window is minimized? |
| Persistence | Should the feature restore its previous state? |
| Permissions | Does the feature require OS-level permissions? |
| Updates | Does it introduce migration or compatibility concerns? |

### 5.2 Define User Scenarios

Document the main user journeys.

Example:

Feature: Import a document.

1. User opens the application.
2. User selects Import.
3. Application opens a native file picker.
4. User selects a supported file.
5. Application validates the file.
6. Application processes the document.
7. User sees the imported document.
8. Application persists the result.

Also define:

- Empty states.
- Loading states.
- Error states.
- Permission-denied states.
- Cancellation behavior.
- Recovery after application restart.

### Expected Output

A clear feature specification with acceptance criteria.

---

# Phase 3: Skill Selection and Planning

## 6. Select Applicable Skills

Read the relevant skill instructions before implementation.

Example combinations:

### Desktop UI feature

- `desktop-ui-engineering`
- `ui-architecture`
- `ui-component-engineering`
- `ui-implementation`
- `accessibility-review`
- `ui-testing`

### Window management feature

- `desktop-window-management`
- `desktop-ui-engineering`
- `desktop-native-integration`
- `desktop-performance`

### Native file system feature

- `desktop-native-integration`
- `desktop-security`
- `security-review`
- `test-review`

### Electron feature

- `electron-architecture`
- `desktop-security`
- `desktop-native-integration`
- `desktop-performance`

### Tauri feature

- `tauri-architecture`
- `desktop-security`
- `desktop-native-integration`
- `desktop-performance`

## 7. Create the Feature Plan

Use:

`templates/FEATURE-PLAN.template.md`

The plan must include:

- Feature requirements.
- Existing architecture analysis.
- Proposed implementation.
- UI and interaction design.
- Native integrations.
- Data flow.
- Security considerations.
- Error handling.
- Testing strategy.
- Implementation phases.
- Risks and dependencies.

Do not start implementation before the plan is sufficiently clear.

---

# Phase 4: Architecture Design

## 8. Define the Feature Architecture

Determine how the feature fits into the existing application.

Identify:

- UI components.
- Application services.
- Domain logic.
- Native services.
- Persistence layer.
- External integrations.
- Background processing.
- Communication boundaries.

Separate responsibilities.

A recommended conceptual structure:

```text
Desktop Application
|
+-- Presentation Layer
|   +-- Screens
|   +-- Windows
|   +-- Dialogs
|   +-- Components
|
+-- Application Layer
|   +-- Use Cases
|   +-- Application Services
|   +-- State Management
|
+-- Domain Layer
|   +-- Models
|   +-- Business Rules
|
+-- Infrastructure Layer
    +-- Database
    +-- File System
    +-- Native OS Services
    +-- Network Clients
    +-- Background Tasks
```

Adapt this structure to the existing architecture.

Do not introduce unnecessary architectural layers for a small feature.

## 9. Define Communication Boundaries

Determine how UI code communicates with native functionality.

Consider:

- Typed request and response contracts.
- Input validation.
- Error propagation.
- Permission checks.
- Cancellation.
- Timeouts.
- Event subscriptions.
- Resource cleanup.

Native operations should not be exposed as unrestricted generic commands.

Prefer explicit application-level APIs.

Example:

```typescript
interface FileService {
  selectFile(): Promise<FileSelectionResult>;
  readFile(fileId: string): Promise<FileContent>;
  saveFile(request: SaveFileRequest): Promise<SaveFileResult>;
}
```

The interface is illustrative. Follow the project's actual language and architecture.

---

# Phase 5: Framework-Specific Engineering

## 10. Electron Applications

When the project uses Electron, inspect the main process, renderer process, and preload architecture.

### 10.1 Main Process

The main process should own privileged application responsibilities, including:

- Application lifecycle.
- Window creation.
- Native menus.
- System tray.
- Native dialogs.
- Notifications.
- OS-level integrations.
- Secure IPC registration.

Avoid placing business logic directly inside large application lifecycle handlers.

### 10.2 Renderer Process

The renderer process should own presentation responsibilities:

- Screens.
- UI components.
- User interactions.
- Local presentation state.
- Form validation.
- Rendering.

Do not expose Node.js or unrestricted operating system access to renderer code.

### 10.3 Preload Layer

Use a controlled preload API to expose only the capabilities required by the renderer.

Example:

```typescript
contextBridge.exposeInMainWorld("desktopAPI", {
  selectFile: () => ipcRenderer.invoke("file:select"),
  saveDocument: (request: SaveDocumentRequest) =>
    ipcRenderer.invoke("document:save", request)
});
```

Security requirements:

- Enable context isolation.
- Keep renderer Node.js integration disabled.
- Enable renderer sandboxing where supported.
- Validate IPC inputs in the main process.
- Validate sender identity where appropriate.
- Avoid exposing raw `ipcRenderer`.
- Avoid unrestricted filesystem APIs.
- Never execute arbitrary commands from renderer input.
- Keep secrets out of renderer code.

Use secure defaults and verify the current Electron version's recommendations.

## 11. Tauri Applications

When the project uses Tauri, inspect the frontend, Rust backend, commands, events, and permission configuration.

### 11.1 Rust Backend

Use Rust commands for privileged operations such as:

- File system access.
- Native OS integrations.
- Database operations.
- Background processing.
- System-level operations.

Keep command handlers small and delegate business logic to appropriate services.

### 11.2 Frontend Communication

Use explicit commands and events.

Example:

```rust
#[tauri::command]
fn get_application_version() -> String {
    "1.0.0".to_string()
}
```

Frontend invocation:

```typescript
const version = await invoke<string>("get_application_version");
```

Examples are illustrative. Follow the project's existing Tauri version and API conventions.

### 11.3 Tauri Security

- Define explicit capabilities.
- Grant only required permissions.
- Scope filesystem access.
- Validate command arguments.
- Avoid unrestricted shell access.
- Review plugin permissions.
- Protect sensitive native operations.
- Avoid exposing unnecessary commands.
- Review frontend-to-backend trust boundaries.

Do not grant broad permissions merely to make development easier.

---

# Phase 6: Desktop UI Implementation

## 12. Implement the User Interface

Follow the existing design system and component architecture.

Consider:

- Desktop screen layouts.
- Window dimensions.
- Resizable layouts.
- Responsive desktop behavior.
- Dialogs and overlays.
- Sidebars and panels.
- Multi-window workflows.
- Empty and loading states.
- Error presentation.
- Focus management.

### 12.1 Desktop Interaction Design

Implement appropriate desktop interactions:

- Mouse and trackpad interactions.
- Keyboard navigation.
- Context menus.
- Drag and drop.
- Multi-selection.
- Right-click actions.
- Hover interactions.
- Keyboard shortcuts.
- Native file dialogs.

Do not simply copy mobile interaction patterns into a desktop application.

### 12.2 Window Management

When a feature uses additional windows, define:

- Window ownership.
- Parent-child relationships.
- Initial dimensions.
- Minimum dimensions.
- Resizing behavior.
- Focus behavior.
- Close behavior.
- State restoration.
- Multi-monitor behavior.
- Application shutdown behavior.

Avoid creating duplicate windows accidentally.

Persist window state carefully and validate restored bounds against available displays.

### 12.3 Keyboard Accessibility

Ensure:

- Logical tab order.
- Visible focus indicators.
- Keyboard-accessible controls.
- Appropriate shortcut behavior.
- No conflicting global shortcuts.
- Escape and Enter behavior where appropriate.
- Screen-reader labels.
- Accessible dialogs.

Keyboard shortcuts should be discoverable and documented.

---

# Phase 7: Native Integration

## 13. Implement OS-Level Capabilities

Use native integration only when required by the feature.

Potential integrations:

- File system.
- Native file picker.
- Save dialogs.
- Clipboard.
- Notifications.
- System tray.
- Menu bar.
- Application menus.
- Deep links.
- Drag and drop.
- Auto launch.
- File associations.
- Background services.
- Hardware or device access.

### 13.1 File System

Define:

- Allowed file locations.
- File types.
- File size limits.
- Permission requirements.
- Read and write behavior.
- Atomic save behavior.
- Backup and recovery.
- Error handling.

Never trust a file path supplied by the UI without validation.

### 13.2 Clipboard

Consider:

- Supported content types.
- Copy and paste behavior.
- Sensitive information.
- Platform differences.
- Permission and security implications.

### 13.3 Notifications

Define:

- Notification permission handling.
- User preferences.
- Notification content.
- Deep-link behavior.
- Duplicate notification prevention.
- Failure handling.

### 13.4 Background Tasks

For long-running operations:

- Avoid blocking the UI thread.
- Provide progress updates.
- Support cancellation when practical.
- Handle application shutdown.
- Release resources.
- Recover from interrupted operations.

---

# Phase 8: State and Persistence

## 14. Design Application State

Identify:

- Temporary UI state.
- Shared application state.
- Persistent user preferences.
- Window state.
- Feature-specific data.
- Background task state.

Avoid storing all application state in a single global object.

Define clear ownership and lifecycle rules.

## 15. Persistence

Choose the appropriate storage mechanism based on existing architecture.

Possible options:

- SQLite.
- Local files.
- Key-value storage.
- Existing application database.
- Remote backend.

Consider:

- Schema changes.
- Data migrations.
- Transaction boundaries.
- Concurrent access.
- Corrupted data recovery.
- Backup and restore.
- Data encryption where necessary.

Never store credentials or sensitive secrets in plain text.

---

# Phase 9: Security and Reliability

## 16. Security Review

Review:

- Authentication.
- Authorization.
- Native API exposure.
- IPC security.
- File system access.
- Path traversal.
- Command execution.
- External URL handling.
- Deep-link validation.
- Local data protection.
- Dependency vulnerabilities.
- Update integrity.
- Sensitive logging.

Apply the principle of least privilege.

Do not assume that a desktop application is secure simply because it runs locally.

## 17. Error Handling

Handle failures at the appropriate layer.

Examples:

- File access denied.
- Unsupported file type.
- Network unavailable.
- Database unavailable.
- Native permission denied.
- Window creation failure.
- Background task failure.
- Application update failure.

Provide meaningful user-facing messages.

Preserve technical details in appropriate logs without exposing sensitive data.

## 18. Recovery and Reliability

Consider:

- Application crashes.
- Unexpected shutdown.
- Interrupted file operations.
- Interrupted background jobs.
- Corrupted local state.
- Network disconnection.
- Update failure.

Implement recovery only where required by the feature's risk and business needs.

---

# Phase 10: Performance Engineering

## 19. Performance Requirements

Evaluate:

- Application startup time.
- Window creation time.
- UI responsiveness.
- Memory usage.
- CPU usage.
- Disk operations.
- Rendering performance.
- Background task efficiency.
- Resource cleanup.

## 20. Avoid Common Performance Problems

- Blocking the main/UI thread.
- Excessive IPC communication.
- Unnecessary window creation.
- Repeated expensive initialization.
- Large synchronous file operations.
- Unbounded event listeners.
- Unreleased native resources.
- Excessive memory retention.
- Unnecessary UI re-rendering.
- Large assets loaded eagerly.

Use profiling tools appropriate to the selected framework.

Measure before optimizing.

---

# Phase 11: Testing and Quality Assurance

## 21. Testing Strategy

Create tests at multiple levels.

### 21.1 Unit Tests

Test:

- Business logic.
- Data transformations.
- Validation.
- State management.
- Application services.
- Error handling.

### 21.2 Integration Tests

Test:

- Native service integration.
- IPC or command communication.
- Database operations.
- File system operations.
- Background task behavior.
- External service integration.

### 21.3 UI Tests

Test:

- User interactions.
- Navigation.
- Dialog behavior.
- Keyboard shortcuts.
- Window behavior.
- Loading and error states.
- Accessibility.

### 21.4 End-to-End Tests

Validate complete user journeys.

Examples:

- Launch application.
- Open feature window.
- Import a document.
- Modify and save data.
- Close and reopen the application.
- Verify persisted state.

### 21.5 Platform Testing

Test on every supported operating system.

Pay attention to:

- macOS-specific behavior.
- Windows-specific behavior.
- Linux distribution differences.
- Different display scaling.
- Multiple monitors.
- Window resizing.
- Keyboard conventions.
- Native dialog behavior.

Do not claim cross-platform compatibility based only on testing one operating system.

---

# Phase 12: Code Review

## 22. Review the Implementation

Use applicable review skills:

- `desktop-security`
- `desktop-performance`
- `desktop-native-integration`
- `desktop-window-management`
- `ui-code-review`
- `security-review`
- `test-review`
- `engineering-review`

Review the following:

### Architecture

- Is the feature aligned with existing architecture?
- Are responsibilities clearly separated?
- Are native and UI boundaries appropriate?
- Is the solution unnecessarily complex?

### UI

- Is the design consistent?
- Are interactions predictable?
- Is keyboard accessibility supported?
- Are all important UI states handled?

### Native Integration

- Are privileged operations properly protected?
- Are permissions minimal?
- Are resources released correctly?
- Are OS differences handled?

### Reliability

- Are failures handled?
- Is state restored correctly?
- Are long-running operations cancellable where needed?
- Are background tasks lifecycle-safe?

### Testing

- Are important paths tested?
- Are edge cases covered?
- Are platform-specific cases considered?
- Are tests deterministic?

Record findings using:

`templates/REVIEW_REPORT.template.md`

---

# Phase 13: Build, Packaging, and Release

## 23. Build Validation

Verify:

- Development build.
- Production build.
- Platform-specific build.
- Asset inclusion.
- Native dependencies.
- Environment configuration.
- Application metadata.
- Version information.

## 24. Packaging

Review:

- macOS application packaging.
- Windows installer or executable packaging.
- Linux package formats.
- Application icons.
- File associations.
- Required permissions.
- Native dependencies.

Use the project's existing packaging system.

## 25. Code Signing and Distribution

Where applicable, validate:

- macOS code signing and notarization.
- Windows code signing.
- Linux package integrity.
- Installer behavior.
- Distribution permissions.
- Update channel configuration.

Do not claim a release is signed or notarized unless the actual build process confirms it.

## 26. Auto Updates

If the feature affects application updates, review:

- Update source.
- Update integrity.
- Version compatibility.
- Installation behavior.
- Restart behavior.
- Failure recovery.
- User notification.

Avoid introducing an update mechanism without a clear requirement.

---

# Phase 14: Documentation and Final Report

## 27. Update Documentation

Update relevant documentation:

- Feature behavior.
- Architecture decisions.
- Native API contracts.
- Permissions.
- Keyboard shortcuts.
- Platform-specific limitations.
- Configuration.
- Testing instructions.
- Build and packaging instructions.

## 28. Final Implementation Report

Provide a concise report containing:

### Feature Summary

What was implemented and why.

### Architecture Changes

New components, services, native integrations, or data flows.

### Files Changed

List important created, modified, and deleted files.

### Platform Support

List platforms actually tested and any limitations.

### Testing

List tests executed and their actual results.

### Security

Summarize relevant security decisions and validations.

### Performance

Mention measured improvements or known concerns.

### Remaining Work

List unresolved issues, risks, and follow-up tasks.

Do not report tests, builds, or platform validations as successful unless they were actually executed.

---

# 29. Definition of Done

A desktop feature is complete when:

- [ ] Requirements and acceptance criteria are understood.
- [ ] Existing architecture has been inspected.
- [ ] Relevant skills have been read and applied.
- [ ] Feature plan has been prepared.
- [ ] Architecture follows existing project conventions.
- [ ] UI follows the design system.
- [ ] Window and navigation behavior is correct.
- [ ] Keyboard interactions are accessible.
- [ ] Native integrations are implemented securely.
- [ ] Permissions follow least privilege.
- [ ] State and persistence are handled correctly.
- [ ] Errors and recovery paths are considered.
- [ ] Performance has been evaluated.
- [ ] Unit tests pass.
- [ ] Integration tests pass.
- [ ] UI and E2E tests pass where applicable.
- [ ] Supported platform builds are validated.
- [ ] Code review is completed.
- [ ] Documentation is updated.
- [ ] Remaining limitations are documented.

---

# 30. Instructions for AI Coding Agents

When executing this workflow:

1. Read the repository's `AGENTS.md`, `CLAUDE.md`, `PROJECT_PROFILE.md`, and other applicable project instructions.
2. Inspect the existing repository before proposing architectural changes.
3. Identify the desktop framework and supported operating systems.
4. Read only the relevant skills required for the feature.
5. Use `templates/FEATURE-PLAN.template.md` to prepare the implementation plan.
6. Identify all UI, native, persistence, and security boundaries.
7. Do not replace existing architecture without a justified reason.
8. Do not introduce dependencies without evaluating alternatives.
9. Implement in small, verifiable phases.
10. Keep privileged native operations behind controlled interfaces.
11. Follow framework-specific security recommendations.
12. Validate input at trust boundaries.
13. Write tests for important behavior and failure cases.
14. Run available linting, formatting, tests, and production builds.
15. Verify platform-specific behavior where possible.
16. Use `templates/REVIEW_REPORT.template.md` for significant reviews.
17. Document limitations and unverified assumptions.
18. Produce the final implementation report.

## Important Rules

- Never assume that a feature works identically across operating systems.
- Never expose unrestricted native APIs to the UI layer.
- Never block the UI thread with expensive operations.
- Never bypass permission checks for convenience.
- Never store sensitive credentials in plain text.
- Never claim tests or builds passed without executing them.
- Never introduce unnecessary abstractions or dependencies.
- Always prioritize security, reliability, accessibility, and maintainability.

---

# End of Workflow
