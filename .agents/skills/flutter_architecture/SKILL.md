
---
name: flutter-architecture
description: Design scalable, maintainable Flutter application architecture using Dart, feature-based organization, clean boundaries, dependency injection, and testable layers. Use when starting a Flutter application, structuring features, or reviewing architectural decisions.
---

# Flutter Architecture

## Purpose

Design Flutter applications that are maintainable, testable, scalable, and easy to extend as product requirements grow.

## When to Use

- Starting a new Flutter application.
- Defining project folders and feature boundaries.
- Separating UI, business logic, and data access.
- Integrating APIs, local storage, and platform services.
- Refactoring a tightly coupled Flutter application.
- Reviewing architecture before implementing a major feature.

## Core Principles

1. Organize code around business features rather than only technical file types.
2. Keep widgets focused on presentation.
3. Keep business rules independent of Flutter UI.
4. Depend on abstractions where they provide meaningful flexibility.
5. Make dependencies explicit and testable.
6. Avoid introducing architectural complexity without a real requirement.
7. Keep navigation, state management, and data access responsibilities clear.
8. Follow SOLID, DRY, and KISS pragmatically.

## Recommended Feature-Based Structure

```text
lib/
├── app/
│   ├── app.dart
│   ├── router/
│   ├── theme/
│   └── di/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── network/
│   ├── storage/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── authentication/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── pages/
│   │       ├── widgets/
│   │       └── controllers/
│   └── editor/
├── main.dart
└── bootstrap.dart
```

Adapt the structure to the actual application size. Do not create empty layers simply to follow a template.

## Layer Responsibilities

### Presentation

- Render screens and reusable widgets.
- Handle user interactions.
- Observe application state.
- Display loading, success, empty, and error states.
- Avoid embedding API and persistence logic in widgets.

### Domain

- Define business entities and rules.
- Define repository contracts.
- Contain use cases when they clarify meaningful business operations.
- Avoid dependencies on Flutter widgets and infrastructure implementations.

### Data

- Implement repository contracts.
- Communicate with APIs, databases, and local storage.
- Convert external models into domain entities where appropriate.
- Handle serialization and data-source failures.

### Core

- Hold genuinely shared infrastructure and utilities.
- Avoid turning core into a dumping ground for unrelated code.

## Architecture Decision Workflow

1. Understand the product requirements and expected growth.
2. Identify business features and their boundaries.
3. Identify data sources and external integrations.
4. Decide which layers are justified.
5. Define dependency direction.
6. Select state management and navigation approaches.
7. Define error handling and logging conventions.
8. Add tests at meaningful boundaries.
9. Document important trade-offs.

## Dependency Rules

- Presentation may depend on domain contracts.
- Data implements domain repository contracts.
- Domain should not depend on presentation or data implementations.
- Infrastructure dependencies should be injected rather than constructed throughout the UI.
- Avoid circular feature dependencies.

## Dependency Injection

Use constructor injection where practical.

Prefer explicit dependencies:

```dart
class LoadProfileUseCase {
  final ProfileRepository repository;

  LoadProfileUseCase(this.repository);
}
```

Use a dependency injection package or a small composition root when the dependency graph becomes difficult to manage.

Do not introduce a service locator solely to avoid passing a few dependencies.

## Error Handling

- Represent expected failures explicitly.
- Distinguish validation, network, authorization, and unexpected failures.
- Do not silently swallow exceptions.
- Keep user-friendly messages separate from internal diagnostic details.
- Log unexpected failures with enough context to investigate them.
- Never expose credentials or sensitive payloads in logs.

## Testing Strategy

- Unit-test business rules and use cases.
- Test repository implementations with controlled data sources.
- Widget-test presentation behavior.
- Integration-test important user journeys.
- Mock external services at appropriate boundaries.

## Anti-Patterns

- Putting all application code inside `main.dart`.
- Calling APIs directly from large widgets.
- Mixing serialization models with business entities without a reason.
- Creating abstractions for every class regardless of need.
- Using global mutable state without clear ownership.
- Making every feature depend on every other feature.
- Creating layers that only forward calls without adding value.

## Architecture Review Checklist

- [ ] Feature boundaries are understandable.
- [ ] Widgets do not own infrastructure responsibilities.
- [ ] Business rules are testable independently.
- [ ] Dependencies flow in a controlled direction.
- [ ] API and storage access are isolated.
- [ ] Errors are handled consistently.
- [ ] Navigation and state ownership are clear.
- [ ] Tests cover important behavior.
- [ ] Architecture is proportional to product complexity.

## Expected Output

When designing or reviewing architecture, provide:

1. Recommended folder structure.
2. Layer responsibilities.
3. Feature boundaries.
4. Dependency flow.
5. State management and navigation decisions.
6. Testing approach.
7. Trade-offs and risks.
8. Incremental migration steps when refactoring an existing application.

## Related Skills

- `flutter-widget-engineering`
- `flutter-state-management`
- `flutter-platform-integration`
- `ui-architecture`
- `engineering-review`
