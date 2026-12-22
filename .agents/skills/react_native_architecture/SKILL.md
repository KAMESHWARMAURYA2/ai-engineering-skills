
---
name: react-native-architecture
description: Design scalable React Native applications using TypeScript, feature-based architecture, clean boundaries, dependency injection, and testable layers. Use when starting an application, structuring features, or reviewing architectural decisions.
---

# React Native Architecture

## Purpose

Design maintainable, testable, scalable React Native applications that support Android and iOS without mixing UI, business logic, and infrastructure responsibilities.

## When to Use

- Starting a new React Native application.
- Defining project structure and feature boundaries.
- Selecting Expo or React Native CLI.
- Integrating APIs, local storage, and native capabilities.
- Planning navigation and state management.
- Refactoring tightly coupled application code.
- Reviewing architecture for production readiness.

## Core Principles

1. Use TypeScript for application code.
2. Organize around product features.
3. Separate presentation, business logic, and data access.
4. Keep platform-specific behavior isolated.
5. Make dependencies explicit.
6. Keep shared code genuinely reusable.
7. Avoid premature abstraction.
8. Follow SOLID, DRY, and KISS pragmatically.

## Technology Selection

Evaluate the following before choosing a project setup:

- Expo managed workflow.
- Expo development builds.
- React Native Community CLI.
- Native Android and iOS project requirements.

Prefer Expo when its tooling and supported native integrations meet product requirements.

Use development builds or native projects when custom native configuration or unsupported native capabilities are required.

Do not assume Expo means native capabilities are unavailable.

## Recommended Feature-Based Structure

```text
src/
├── app/
│   ├── navigation/
│   ├── providers/
│   ├── theme/
│   └── configuration/
├── core/
│   ├── api/
│   ├── errors/
│   ├── storage/
│   ├── hooks/
│   ├── utils/
│   └── components/
├── features/
│   ├── authentication/
│   │   ├── api/
│   │   ├── components/
│   │   ├── hooks/
│   │   ├── screens/
│   │   ├── types/
│   │   └── services/
│   ├── profile/
│   └── editor/
├── shared/
│   ├── components/
│   ├── constants/
│   └── types/
└── index.ts
```

Adapt the structure to application complexity. Do not create empty architectural layers.

## Layer Responsibilities

### Presentation

- Screens and reusable components.
- User interactions.
- Rendering and accessibility.
- Loading, empty, error, and success states.

### Business Logic

- Application rules.
- Feature workflows.
- Validation and calculations.
- Coordination between repositories and services.

### Data and Infrastructure

- API clients.
- Local persistence.
- Repository implementations.
- File and media access.
- External service integrations.

### Platform Integration

- Native modules.
- Platform-specific configuration.
- Permissions.
- Device lifecycle behavior.

Keep native-specific code behind clear interfaces when shared application code needs it.

## Dependency Direction

- UI depends on feature-level interfaces.
- Business logic should not depend on screen components.
- Data implementations should be replaceable and testable.
- Platform-specific implementations should not leak throughout the application.
- Avoid circular feature dependencies.

## API and Data Handling

- Centralize HTTP configuration.
- Define typed request and response models.
- Normalize errors.
- Handle authentication and token refresh safely.
- Support cancellation where appropriate.
- Keep server state distinct from local UI state.

Never assume TypeScript types validate untrusted server responses at runtime. Validate external data where correctness or security requires it.

## Navigation and State

- Keep navigation definitions organized.
- Use typed route parameters.
- Define authentication and protected-route behavior.
- Keep global state limited to genuinely shared concerns.
- Define persistence and restoration requirements.

## Testing Strategy

- Unit-test business logic.
- Test API and repository behavior.
- Component-test user interactions.
- Test navigation flows.
- Integration-test important journeys.
- Test platform-specific behavior on Android and iOS.

## Anti-Patterns

- One giant application component.
- API calls directly inside complex UI components.
- Business logic duplicated between screens.
- Global mutable state without clear ownership.
- Unnecessary abstractions for every function.
- Platform checks scattered across the codebase.
- Treating compile-time TypeScript types as runtime validation.

## Architecture Review Checklist

- [ ] Feature boundaries are clear.
- [ ] Presentation and business logic are separated.
- [ ] API and storage access are organized.
- [ ] Platform-specific code is isolated.
- [ ] Navigation is structured and typed.
- [ ] State ownership is clear.
- [ ] Errors are handled consistently.
- [ ] Important behavior is testable.
- [ ] Architecture is proportional to product complexity.

## Expected Output

Provide:

1. Recommended project structure.
2. Architecture and feature boundaries.
3. Expo or CLI recommendation with trade-offs.
4. Dependency flow.
5. Navigation and state strategy.
6. Testing strategy.
7. Risks and incremental implementation steps.

## Related Skills

- `react-native-component-engineering`
- `react-native-state-management`
- `react-native-navigation`
- `react-native-native-modules`
- `ui-architecture`
- `engineering-review`
