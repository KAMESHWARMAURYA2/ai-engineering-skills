
---
name: desktop-ui-engineering
description: Design and implement desktop application interfaces with responsive window layouts, resizable panels, desktop navigation, multi-monitor support, and platform conventions.
---

# Desktop UI Engineering

## Purpose

Build intuitive, productive, and maintainable desktop interfaces for Windows, macOS, and Linux.

## When to Use

- Building a desktop application.
- Designing desktop layouts.
- Implementing complex workspaces.
- Building resizable panels and split views.
- Supporting different screen sizes.
- Adapting web interfaces for desktop.
- Reviewing desktop UI architecture.

## Core Principles

### 1. Desktop-First Interaction

Desktop users commonly interact through:
- Mouse.
- Keyboard.
- Trackpad.
- Touchscreen where supported.
- External input devices.

Support both pointer-driven and keyboard-driven workflows.

### 2. Information Density

Desktop screens can display more information than mobile screens.

Use available space intelligently.

Consider:
- Sidebars.
- Toolbars.
- Split views.
- Tables.
- Resizable panels.
- Contextual panels.
- Multiple work areas.

Avoid filling the screen with unnecessary controls.

### 3. Resizable Layouts

Support:
- Window resizing.
- Minimum window dimensions.
- Maximum dimensions where needed.
- Split-pane resizing.
- Flexible content areas.
- Layout adaptation.

Avoid layouts that break when the window becomes narrow.

### 4. Desktop Navigation

Consider:
- Sidebar navigation.
- Top navigation.
- Menus.
- Tabs.
- Breadcrumbs.
- Context menus.
- Command palettes.

Choose navigation based on application complexity.

### 5. Multi-Monitor Support

Consider:
- Display resolution.
- Display scaling.
- Window placement.
- External monitor connections.
- Moving windows between displays.
- Remembering appropriate window state.

Do not assume all monitors have identical scaling or dimensions.

### 6. Platform Conventions

Respect differences between Windows, macOS, and Linux.

Consider:
- Title bars.
- Window controls.
- System menus.
- Keyboard conventions.
- Context menus.
- Native dialogs.
- System appearance.

### 7. Desktop Screen States

Support:
- Loading.
- Empty workspace.
- Error.
- No selection.
- Selected item.
- Multiple selection.
- Disabled actions.
- Unsaved changes.

## Engineering Workflow

1. Inspect the existing desktop framework.
2. Identify supported operating systems.
3. Understand user workflows.
4. Define the workspace layout.
5. Identify reusable components.
6. Implement resizable regions.
7. Implement navigation and contextual actions.
8. Support keyboard and pointer interaction.
9. Validate window resizing and display scaling.
10. Test on target operating systems.

## Anti-Patterns

- Treating desktop as an enlarged mobile screen.
- Fixed layouts that break on resizing.
- Excessively dense toolbars.
- Important actions accessible only through mouse.
- Ignoring keyboard conventions.
- Assuming a single monitor.
- Inconsistent platform behavior.

## Review Checklist

- [ ] Layout uses desktop space effectively.
- [ ] Window resizing works.
- [ ] Minimum dimensions are sensible.
- [ ] Panels and split views behave correctly.
- [ ] Keyboard and mouse workflows are supported.
- [ ] Platform conventions are considered.
- [ ] Multi-monitor behavior is considered.
- [ ] All important UI states are implemented.

## Expected Output

Provide:
1. Desktop screen architecture.
2. Workspace layout.
3. Component breakdown.
4. Resizing behavior.
5. Platform-specific considerations.
6. Accessibility behavior.
7. Testing scenarios.

## Related Skills

- ui-architecture
- ui-component-engineering
- desktop-window-management
- desktop-keyboard-accessibility
- responsive-adaptive-design
- desktop-performance
