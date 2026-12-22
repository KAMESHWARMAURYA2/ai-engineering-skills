
---
name: react-architecture
description: Design scalable React web application architecture using TypeScript, feature-based organization, reusable modules, routing, data access, and testable boundaries. Use when starting a React application, structuring features, or reviewing architectural decisions.
---

# React Architecture

## Purpose

Design maintainable, scalable, testable React applications with clear separation between UI, business logic, data access, and application infrastructure.

## When to Use

- Starting a new React application.
- Structuring a large frontend codebase.
- Defining feature boundaries.
- Selecting client-side routing and data-fetching approaches.
- Integrating backend APIs.
- Planning authentication and authorization flows.
- Refactoring tightly coupled components.
- Reviewing frontend architecture.

## Core Principles

1. Use TypeScript for application code.
2. Organize around product features.
3. Keep UI components focused.
4. Separate business rules from rendering.
5. Define clear data-access boundaries.
6. Avoid unnecessary global state.
7. Keep dependencies explicit.
8. Follow SOLID, DRY, and KISS pragmatically.

## Technology Decisions

Evaluate the actual requirements before choosing:

- Vite or a framework such as Next.js.
- Client-side rendering or server rendering.
- React Router or framework-native routing.
- Context, Zustand, Redux Toolkit, or another state solution.
- TanStack Query or equivalent server-state tooling.
- CSS Modules, Tailwind CSS, or another styling approach.

Do not assume every React application requires server-side rendering or a large framework.

## Recommended Feature-Based Structure

```text
src/
├── app/
│   ├── providers/
│   ├── router/
│   ├── theme/
│   └── configuration/
├── core/
│   ├── api/
│   ├── errors/
│   ├── hooks/
│   ├── utils/
│   └── types/
├── features/
│   ├── authentication/
│   │   ├── api/
│   │   ├── components/
│   │   ├── hooks/
│   │   ├── pages/
│   │   ├── types/
│   │   └── services/
│   ├── dashboard/
│   └── editor/
├── shared/
│   ├── components/
│   ├── layouts/
│   ├── constants/
│   └── styles/
└── main.tsx
```

Adapt this structure to application size. Do not create empty layers solely to follow a template.

## Layer Responsibilities

### Presentation

- Render pages and components.
- Handle user interactions.
- Display loading, error, empty, and success states.
- Provide accessible interactions.

### Business Logic

- Implement feature rules.
- Perform calculations and validation.
- Coordinate application workflows.
- Keep business decisions independent of UI rendering.

### Data Access

- Communicate with backend APIs.
- Transform and validate external data.
- Handle caching and request failures.
- Define repository or service boundaries where useful.

### Application Infrastructure

- Routing.
- Global providers.
- Theme configuration.
- Authentication initialization.
- Error boundaries.
- Application-wide configuration.

## Feature Boundaries

- Keep feature-specific components and services inside their feature.
- Move code to shared modules only when reuse is genuine.
- Avoid importing internal implementation details from unrelated features.
- Prefer public feature interfaces where cross-feature communication is required.
- Avoid circular dependencies.

## API Integration

- Centralize HTTP client configuration.
- Define typed request and response models.
- Normalize API errors.
- Handle authentication and token refresh.
- Support cancellation where appropriate.
- Validate untrusted external data at important boundaries.

TypeScript types alone do not validate runtime API responses.

## Routing

- Define route hierarchy.
- Separate public and protected routes.
- Support nested layouts where appropriate.
- Handle unknown routes.
- Define loading and authentication restoration behavior.
- Avoid scattering navigation logic throughout components.

## Security

- Enforce authorization on the backend.
- Treat frontend route guards as a UX mechanism, not a security boundary.
- Avoid exposing private API credentials.
- Sanitize untrusted content appropriately.
- Validate file uploads and external inputs.
- Avoid unsafe HTML injection.

## Testing Strategy

- Unit-test business logic.
- Test hooks and components.
- Test API behavior.
- Test routing and authentication flows.
- Add integration tests for critical user journeys.
- Include browser-level tests for important workflows.

## Anti-Patterns

- One enormous `App.tsx`.
- All business logic inside components.
- API calls duplicated across screens.
- Every value stored in global state.
- Over-abstraction of small functions.
- Circular feature dependencies.
- Treating client-side route protection as backend authorization.
- Assuming TypeScript guarantees valid external data.

## Architecture Review Checklist

- [ ] Feature boundaries are clear.
- [ ] UI and business logic are separated.
- [ ] Data access is organized.
- [ ] Routing is structured.
- [ ] State ownership is clear.
- [ ] API errors are handled consistently.
- [ ] Security boundaries are understood.
- [ ] Important workflows are testable.
- [ ] Architecture is proportional to product complexity.

## Expected Output

Provide:

1. Recommended project structure.
2. Technology choices and trade-offs.
3. Feature boundaries.
4. Dependency flow.
5. API and state strategy.
6. Routing strategy.
7. Testing approach.
8. Risks and migration steps.

## Related Skills

- `react-component-engineering`
- `react-state-management`
- `react-performance`
- `react-accessibility`
- `ui-architecture`
- `engineering-review`
