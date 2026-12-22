
---
name: navigation-routing
description: Design and implement frontend routing, nested navigation, deep links, route protection, navigation state, and recovery behavior.
---

# Navigation and Routing

## Purpose

Establish consistent navigation architecture across web, mobile, and desktop applications.

## When to Use

- Designing application routes.
- Implementing navigation flows.
- Adding authenticated routes.
- Supporting deep links.
- Building nested navigation.
- Handling navigation errors.
- Reviewing navigation architecture.

## Core Principles

### 1. User-Centered Navigation

Navigation should reflect how users understand the product.

Use clear labels and predictable navigation behavior.

### 2. Route Organization

Group routes by feature or domain.

Example:

```text
routes/
├── public/
│   ├── login
│   └── register
├── protected/
│   ├── dashboard
│   └── profile
└── admin/
    └── users
```

Adapt the implementation to the framework.

### 3. Route Protection

Consider:

- Authentication.
- Authorization.
- Role-based access.
- Permission checks.
- Session expiration.

Never rely on frontend route protection as the only security boundary. The backend must independently enforce authorization.

### 4. Navigation State

Handle:

- Current route.
- Previous route.
- Query parameters.
- Filters and pagination.
- Navigation history.
- Unsaved changes.

### 5. Deep Linking

Support direct navigation to meaningful screens where the platform allows it.

Validate parameters and handle missing resources gracefully.

### 6. Error and Recovery

Provide appropriate behavior for:

- Unknown routes.
- Unauthorized access.
- Expired sessions.
- Missing resources.
- Failed deep links.

## Navigation Workflow

1. Identify user journeys.
2. Define route hierarchy.
3. Map public and protected routes.
4. Define authorization behavior.
5. Define nested navigation.
6. Define deep-link requirements.
7. Implement navigation guards.
8. Handle navigation errors.
9. Test browser/device back behavior.
10. Validate direct route access.

## Anti-Patterns

- Navigation logic scattered across components.
- Unclear route names.
- Frontend-only security.
- Losing important filter or pagination state.
- Broken back navigation.
- Deep links that fail silently.
- Redirect loops.

## Review Checklist

- [ ] Routes reflect user journeys.
- [ ] Route hierarchy is understandable.
- [ ] Authentication is handled.
- [ ] Authorization is enforced by the backend.
- [ ] Deep links work where required.
- [ ] Invalid routes have recovery behavior.
- [ ] Navigation history is predictable.
- [ ] Back navigation is tested.

## Expected Output

Provide:

1. Route hierarchy.
2. Navigation flow.
3. Protection strategy.
4. Deep-link strategy.
5. Error and recovery behavior.
6. Test scenarios.

## Related Skills

- ui-architecture
- state-management
- accessibility-review
- mobile-ui-engineering
- desktop-ui-engineering
- security-review
