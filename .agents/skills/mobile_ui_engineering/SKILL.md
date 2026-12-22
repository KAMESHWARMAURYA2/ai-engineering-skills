
---
name: mobile-ui-engineering
description: Architect and implement high-quality Android and iOS interfaces with mobile-first layouts, platform conventions, navigation, touch-friendly controls, and responsive behavior.
---

# Mobile UI Engineering

## Purpose

Build mobile interfaces that are intuitive, accessible, responsive, and consistent with the target platform.

This skill applies to Flutter, React Native, native Android, and native iOS development.

## When to Use

- Building a new mobile application.
- Implementing Android or iOS screens.
- Designing mobile navigation.
- Adapting web interfaces for mobile.
- Implementing reusable mobile components.
- Reviewing mobile UI architecture.

## Core Principles

### 1. Mobile-First Design

Design for small screens and touch interaction first.

Consider:
- Screen dimensions and density.
- Portrait and landscape orientation.
- Safe areas and system bars.
- Keyboard visibility.
- Notches and display cutouts.
- One-handed usability.

Do not simply shrink a desktop layout to fit a phone.

### 2. Platform Conventions

Respect platform-specific interaction patterns.

Consider:
- Android back navigation.
- iOS navigation and gestures.
- Native dialogs and permission prompts.
- Platform-specific controls.
- System status and navigation bars.
- Haptic feedback conventions.

Use shared UI where appropriate, but do not force identical behavior when platform expectations differ.

### 3. Touch-Friendly Components

Controls must be comfortable to interact with.

- Provide sufficiently large touch targets.
- Maintain adequate spacing between interactive elements.
- Avoid hover-only interactions.
- Provide visible pressed and selected states.
- Avoid placing important actions too close to system gestures.

### 4. Safe Areas and Keyboard

Account for:
- Status bar.
- Navigation bar.
- Display cutouts.
- Home indicator.
- Software keyboard.
- Keyboard resize and scroll behavior.

Ensure fields and primary actions remain accessible when the keyboard opens.

### 5. Mobile Navigation

Choose navigation based on the application's information architecture.

Examples:
- Bottom navigation.
- Stack navigation.
- Drawer navigation.
- Tab navigation.
- Modal navigation.

Keep navigation predictable and preserve state where appropriate.

### 6. Screen States

Design for:
- Initial loading.
- Empty content.
- Network failure.
- Permission denied.
- Success.
- Partial content.
- Session expiration.

## Engineering Workflow

1. Inspect the existing application and framework.
2. Identify supported platforms and minimum OS versions.
3. Understand user journeys.
4. Define screen hierarchy and navigation.
5. Identify reusable components.
6. Implement safe-area and keyboard behavior.
7. Implement loading, empty, and error states.
8. Validate touch interactions.
9. Test different screen sizes and orientations.
10. Test on real devices.

## Anti-Patterns

- Desktop-style layouts forced onto mobile.
- Tiny touch targets.
- Ignoring safe areas.
- Important actions hidden behind gestures.
- Inconsistent back navigation.
- Keyboard covering form controls.
- Platform behavior that conflicts with user expectations.

## Review Checklist

- [ ] Layout is mobile-first.
- [ ] Safe areas are handled.
- [ ] Touch targets are usable.
- [ ] Keyboard behavior is correct.
- [ ] Android and iOS conventions are considered.
- [ ] Navigation is predictable.
- [ ] All important screen states are implemented.
- [ ] Different screen sizes are tested.
- [ ] Accessibility is considered.

## Expected Output

Provide:
1. Screen architecture.
2. Navigation design.
3. Component breakdown.
4. Platform-specific considerations.
5. Responsive behavior.
6. Implementation.
7. Device testing scenarios.

## Related Skills

- ui-architecture
- ui-component-engineering
- responsive-adaptive-design
- mobile-gestures-interactions
- mobile-lifecycle-permissions
- accessibility-review
