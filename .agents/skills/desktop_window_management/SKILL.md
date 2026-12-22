
---
name: desktop-window-management
description: Design and implement desktop window lifecycle, multi-window workflows, dialogs, menus, window state persistence, and workspace management.
---

# Desktop Window Management

## Purpose

Establish predictable window behavior and lifecycle management for desktop applications.

## When to Use

- Implementing application windows.
- Supporting multiple windows.
- Building modal and non-modal dialogs.
- Managing application workspaces.
- Implementing menus and toolbars.
- Saving and restoring window state.
- Handling application shutdown.

## Core Principles

### 1. Window Lifecycle

Consider:
- Application startup.
- Window creation.
- Window activation.
- Minimize.
- Maximize.
- Restore.
- Resize.
- Close.
- Application termination.

Define the behavior of each relevant transition.

### 2. Single-Window and Multi-Window Architecture

Choose based on user workflows.

Single-window applications may be appropriate for:
- Simple utilities.
- Focused workflows.
- Compact productivity tools.

Multi-window applications may be appropriate for:
- Document editors.
- Dashboards.
- Comparison workflows.
- Independent workspaces.

Avoid introducing multiple windows without a clear user benefit.

### 3. Window State Persistence

Where appropriate, persist:
- Window size.
- Window position.
- Maximized state.
- Active workspace.
- Panel sizes.
- Last opened document.

Validate saved positions when monitor configurations change.

Do not restore a window outside the available display area.

### 4. Dialog Management

Distinguish:
- Modal dialogs.
- Non-modal dialogs.
- Confirmation dialogs.
- File dialogs.
- Preferences windows.
- Child windows.

Avoid blocking unrelated workflows unnecessarily.

### 5. Unsaved Changes

Before closing a window with unsaved work:
- Detect pending changes.
- Explain the consequences.
- Offer save, discard, or cancel.
- Prevent accidental data loss.

Use reliable persistence rather than relying only on a close-event callback.

### 6. Window Ownership

Define:
- Parent-child relationships.
- Focus behavior.
- Window modality.
- Closing dependencies.
- Independent document windows.

Avoid orphaned or inaccessible windows.

### 7. Menus and Contextual Actions

Provide consistent:
- Application menus.
- File menus.
- Edit menus.
- View menus.
- Window menus.
- Context menus.

Ensure menu actions are also accessible through appropriate keyboard shortcuts where relevant.

## Engineering Workflow

1. Identify window types.
2. Define single-window or multi-window behavior.
3. Define ownership and modality.
4. Define lifecycle transitions.
5. Implement state persistence.
6. Handle monitor changes.
7. Implement dialogs and menus.
8. Handle unsaved changes.
9. Test window focus and activation.
10. Test shutdown and restoration.

## Anti-Patterns

- Creating unnecessary windows.
- Restoring windows outside visible displays.
- Losing unsaved work.
- Incorrect modal behavior.
- Orphaned child windows.
- Duplicated application state across windows.
- Assuming window-close callbacks always execute.

## Review Checklist

- [ ] Window lifecycle is defined.
- [ ] Window ownership is clear.
- [ ] Multiple-window behavior is intentional.
- [ ] State restoration is safe.
- [ ] Monitor changes are handled.
- [ ] Dialog modality is correct.
- [ ] Unsaved work is protected.
- [ ] Focus behavior is predictable.
- [ ] Shutdown behavior is tested.

## Expected Output

Provide:
1. Window architecture.
2. Lifecycle diagram or state transitions.
3. Window ownership model.
4. Persistence strategy.
5. Dialog and menu behavior.
6. Unsaved-change handling.
7. Test scenarios.

## Related Skills

- desktop-ui-engineering
- ui-architecture
- state-management
- desktop-native-integration
- desktop-security
- desktop-performance
