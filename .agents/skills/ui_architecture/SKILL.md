
---
name: ui-architecture
description: Design scalable frontend application architecture, feature organization, module boundaries, and separation of concerns. Use when starting a frontend project, restructuring an application, or reviewing its architecture.
---

# UI Architecture

## Purpose

Define a scalable, maintainable, testable architecture for frontend applications across web, mobile, and desktop platforms.

## When to Use

- Starting a new frontend application.
- Designing the frontend folder structure.
- Splitting a large application into feature modules.
- Establishing architectural boundaries.
- Refactoring tightly coupled UI code.
- Reviewing frontend architecture.

## Core Principles

### 1. Feature-Based Organization

Organize application code around business features rather than creating excessively large technical folders.

Example:

```text
src/
├── app/
│   ├── App.tsx
│   ├── providers/
│   └── routes/
├── features/
│   ├── authentication/
│   │   ├── components/
│   │   ├── hooks/
│   │   ├── services/
│   │   ├── types/
│   │   └── index.ts
│   └── dashboard/
├── shared/
│   ├── components/
│   ├── hooks/
│   ├── services/
│   ├── utils/
│   └── types/
└── assets/
```

Adapt this structure to the selected framework.

### 2. Separation of Concerns

Keep separate responsibilities for:

- Presentation.
- Business logic.
- State management.
- API communication.
- Navigation.
- Validation.
- Shared utilities.

Avoid placing all application logic inside UI components.

### 3. Dependency Boundaries

- Features should not depend on unrelated feature internals.
- Shared modules should not depend on individual business features.
- Avoid circular dependencies.
- Expose public APIs through feature entry points where useful.
- Keep framework-specific dependencies at appropriate boundaries.

### 4. Reusability

Build reusable abstractions only when there is a genuine shared requirement.

Do not create generic abstractions for every small component.

### 5. Scalability

Architecture should support:

- Additional features.
- Multiple developers.
- Automated testing.
- Independent feature changes.
- Different deployment environments.

## Architecture Workflow

1. Understand product requirements.
2. Identify business features and user journeys.
3. Identify application-wide responsibilities.
4. Define module boundaries.
5. Select the folder structure.
6. Define dependency rules.
7. Define state and API ownership.
8. Implement one feature vertically.
9. Validate maintainability and testability.

## Anti-Patterns

- One giant components directory containing everything.
- One component handling an entire business workflow.
- API calls directly scattered throughout the application.
- Circular imports.
- Shared modules importing feature-specific code.
- Premature abstraction.
- Duplicated business logic.

## Review Checklist

- [ ] Features have clear boundaries.
- [ ] Components have focused responsibilities.
- [ ] Business logic is separated from presentation.
- [ ] API communication has a consistent approach.
- [ ] State ownership is clear.
- [ ] Dependencies flow in a predictable direction.
- [ ] Tests can be written without excessive setup.
- [ ] New features can be added without restructuring everything.

## Expected Output

When designing or reviewing architecture, provide:

1. Recommended architecture.
2. Folder structure.
3. Responsibility of each module.
4. Dependency boundaries.
5. State and API strategy.
6. Trade-offs and alternatives.
7. Migration plan when restructuring existing code.

## Related Skills

- ui-component-engineering
- state-management
- navigation-routing
- api-ui-integration
- ui-design-principles
- engineering-review
