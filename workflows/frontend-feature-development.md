
# Frontend Feature Development Workflow

## 1. Purpose

This workflow defines the end-to-end engineering process for understanding, designing, implementing, testing, and delivering frontend features.

The objective is to build frontend applications that are:

- User-friendly and intuitive.
- Consistent with the product design system.
- Responsive across devices and screen sizes.
- Accessible.
- Maintainable and reusable.
- Performant.
- Secure.
- Properly tested.

This workflow applies to web applications, dashboards, portals, admin panels, customer-facing applications, and frontend modules.

---

## 2. When to Use

Use this workflow when:

- Building a new frontend feature.
- Creating new pages or screens.
- Implementing dashboards and admin panels.
- Adding reusable UI components.
- Integrating backend APIs.
- Implementing forms and validation.
- Adding application navigation.
- Implementing frontend state management.
- Improving UI/UX.
- Implementing animations and interactions.
- Refactoring frontend architecture.
- Improving frontend performance and accessibility.

For mobile applications, use `mobile-feature-development.md`.

For desktop applications, use `desktop-feature-development.md`.

For complex visual editors, use `visual-editor-development.md`.

---

## 3. Initial Project Discovery

Before implementation, understand the existing frontend application.

### 3.1 Read Project Instructions

Inspect the following files if available:

1. `AGENTS.md`
2. `CLAUDE.md`
3. `PROJECT_PROFILE.md`
4. `README.md`
5. Relevant module-level instructions.
6. Existing design-system documentation.

### 3.2 Understand the Technology Stack

Identify:

- Framework and version.
- Programming language.
- Build tool.
- Package manager.
- UI component library.
- CSS or styling solution.
- Routing library.
- State management library.
- API client.
- Form library.
- Validation library.
- Testing framework.
- Linting and formatting tools.

Do not introduce a new library without understanding what the project already uses.

### 3.3 Inspect Existing Architecture

Understand:

- Application entry points.
- Folder and module structure.
- Page and route organization.
- Component hierarchy.
- Shared components.
- Design tokens.
- Theme configuration.
- Global styles.
- State management.
- API integration layer.
- Authentication flow.
- Error handling.
- Loading and empty states.

### 3.4 Inspect Similar Features

Before creating new components:

- Search for similar pages.
- Identify reusable components.
- Review existing layouts.
- Inspect design patterns.
- Understand naming conventions.
- Identify shared hooks and utilities.
- Reuse existing patterns where appropriate.

Avoid duplicating components or creating a second design system.

---

## 4. Requirement Analysis

Understand what the user needs to accomplish.

### 4.1 Understand the User Journey

Identify:

- Who is the user?
- What task are they trying to complete?
- What is the starting point?
- What actions can they perform?
- What is the expected outcome?
- What happens when something fails?
- What happens when data is unavailable?
- What happens when the user leaves and returns?

Think about the complete interaction, not just the visual appearance of a screen.

### 4.2 Define Functional Requirements

Example: Employee expense claim feature.

- User can view allocated benefits.
- User can select a benefit category.
- User can upload supporting documents.
- User can enter claim details.
- User can submit a claim.
- User can view claim status.
- User can edit eligible claims.

### 4.3 Define UI States

For every important screen, identify:

- Initial state.
- Loading state.
- Success state.
- Empty state.
- Error state.
- Validation state.
- Disabled state.
- Permission-denied state.
- Offline state, where applicable.

Do not implement only the happy path.

### 4.4 Define Responsive Requirements

Identify expected behavior for:

- Mobile screens.
- Tablets.
- Desktop screens.
- Large desktop displays.

Use the project's existing breakpoints and responsive conventions.

---

## 5. Skill Selection and Combination

Discover relevant skills from `.agents/skills/`.

Read the complete `SKILL.md` instructions for selected skills before implementation.

### 5.1 Core Skills

| Engineering Area | Relevant Skill |
|---|---|
| UI/UX principles | `ui-design-principles` |
| Design system | `design-system` |
| Responsive design | `responsive-adaptive-design` |
| Accessibility | `accessibility-review` |
| Interaction design | `ux-interaction-design` |
| UI review | `ui-design-review` |
| UI architecture | `ui-architecture` |
| Component engineering | `ui-component-engineering` |
| UI implementation | `ui-implementation` |
| State management | `state-management` |
| Navigation | `navigation-routing` |
| Forms | `forms-validation` |
| API integration | `api-ui-integration` |
| Animation | `ui-animation-motion` |
| Rendering performance | `rendering-performance` |
| Asset optimization | `asset-optimization` |
| UI testing | `ui-testing` |
| Visual regression testing | `visual-regression-testing` |
| UI security | `ui-security-review` |
| UI code review | `ui-code-review` |

### 5.2 Skill Selection Rules

- Select skills based on the actual feature.
- Do not load every skill unnecessarily.
- Combine skills when the task spans multiple engineering areas.
- Follow the existing project conventions.
- Use review skills before final delivery.

### 5.3 Example: Admin Dashboard

For an admin dashboard, consider:

1. `ui-design-principles`
2. `design-system`
3. `ui-architecture`
4. `ui-component-engineering`
5. `state-management`
6. `navigation-routing`
7. `api-ui-integration`
8. `accessibility-review`
9. `ui-testing`
10. `ui-code-review`

---

## 6. Feature Planning

For significant features, create a plan using:

`templates/FEATURE-PLAN.template.md`

The plan should define:

- User problem.
- User journey.
- Functional requirements.
- Screen inventory.
- UI states.
- Component hierarchy.
- Data requirements.
- API dependencies.
- State management.
- Responsive behavior.
- Accessibility.
- Security.
- Testing.
- Implementation phases.

### 6.1 Screen Inventory

List every screen or page involved.

| Screen | Purpose | Main Components | Important States |
|---|---|---|---|
| Dashboard | Show summary | Cards, charts, tables | Loading, empty, error |
| Details | Show full information | Details panel, actions | Loading, not found |
| Create Form | Create a record | Inputs, selectors, upload | Validation, submitting |
| History | Show previous records | Table, filters, pagination | Empty, error |

### 6.2 Component Planning

Identify:

- Page-level components.
- Layout components.
- Feature components.
- Shared UI components.
- Form components.
- Data display components.
- Navigation components.
- Feedback components.

Keep component responsibilities focused.

---

## 7. UI/UX and Design System

Design the experience before implementing complex UI.

### 7.1 Follow Existing Design System

Inspect and reuse:

- Colors.
- Typography.
- Spacing.
- Border radius.
- Shadows.
- Elevation.
- Icons.
- Buttons.
- Inputs.
- Modals.
- Dialogs.
- Cards.
- Tables.
- Navigation patterns.

Avoid hardcoding design values when design tokens already exist.

### 7.2 Visual Consistency

Ensure:

- Consistent spacing.
- Consistent typography hierarchy.
- Predictable button behavior.
- Consistent form layouts.
- Clear information hierarchy.
- Consistent interaction patterns.
- Appropriate visual feedback.

### 7.3 User Experience

Consider:

- Discoverability.
- Feedback.
- Error prevention.
- Recovery from errors.
- Clear labels.
- Helpful empty states.
- Confirmation for destructive actions.
- Keyboard navigation.
- Reduced cognitive load.

Do not prioritize visual decoration over usability.

---

## 8. Frontend Architecture

Follow the existing project architecture.

A typical feature-based structure might look like:

```text
src/
├── app/
│   ├── routes/
│   ├── providers/
│   └── config/
│
├── components/
│   ├── ui/
│   └── shared/
│
├── features/
│   └── expense-claims/
│       ├── components/
│       ├── hooks/
│       ├── services/
│       ├── types/
│       ├── utils/
│       └── pages/
│
├── services/
├── hooks/
├── store/
├── styles/
├── assets/
└── utils/
```

This is an example, not a mandatory structure. Preserve the existing project organization unless there is a justified reason to change it.

### 8.1 Architecture Principles

- Separate business features.
- Keep reusable UI components independent of specific business features.
- Keep API communication outside presentation components where appropriate.
- Avoid tightly coupled components.
- Use composition for flexible components.
- Keep state close to where it is needed.
- Avoid unnecessary global state.
- Separate domain logic from presentation logic.
- Avoid excessively large components.

---

## 9. Component Engineering

### 9.1 Component Design

Each component should have:

- A clear responsibility.
- Explicit props.
- Predictable behavior.
- Appropriate defaults.
- Reusable styling.
- Clear state ownership.

### 9.2 Component Reusability

Create shared components when:

- The same behavior is needed in multiple places.
- A consistent design-system primitive is required.
- Reuse reduces meaningful duplication.

Do not create abstractions for components that have no real reuse or meaningful shared behavior.

### 9.3 Component Composition

Prefer composable components for complex UI.

For example:

- Modal with header, body, and footer.
- Table with reusable columns and row actions.
- Form with reusable field components.
- Page layout with header, navigation, and content.

Avoid components with too many unrelated boolean props.

### 9.4 Props and Data Flow

- Keep component interfaces understandable.
- Avoid passing large unrelated objects.
- Avoid unnecessary prop drilling.
- Use context or state management only when justified.
- Avoid mutating props.
- Keep derived values derived rather than duplicating state.

---

## 10. State Management

Choose state management according to the problem.

### 10.1 State Categories

Identify:

**Local UI State**

Examples:

- Modal open or closed.
- Selected tab.
- Dropdown visibility.
- Temporary input values.

**Shared UI State**

Examples:

- Theme.
- Sidebar state.
- Shared filters.
- Application-wide preferences.

**Server State**

Examples:

- API responses.
- User profile.
- Transactions.
- Paginated records.

**Form State**

Examples:

- Field values.
- Validation errors.
- Submission status.
- Dirty and touched fields.

### 10.2 State Management Rules

- Prefer local state for local interactions.
- Use global state only when multiple areas genuinely need shared access.
- Separate server state from client UI state.
- Avoid duplicating API data in multiple stores.
- Handle loading and error states explicitly.
- Prevent stale data where correctness matters.
- Consider optimistic updates carefully.
- Handle rollback when optimistic updates fail.

### 10.3 React-Specific Guidance

When using React:

- Follow hook rules.
- Keep components and hooks focused.
- Avoid unnecessary effects.
- Do not use effects for values that can be calculated during rendering.
- Clean up subscriptions and event listeners.
- Avoid stale closures.
- Use memoization only when it provides measurable or meaningful value.
- Avoid unnecessary re-renders.

Do not add memoization everywhere by default.

---

## 11. API Integration

### 11.1 API Layer

Use the existing API client or service layer.

Avoid placing complex HTTP logic directly inside UI components.

Define:

- Endpoint.
- HTTP method.
- Request parameters.
- Request payload.
- Response type.
- Error structure.
- Authentication requirements.

### 11.2 API Integration Standards

- Use typed request and response models where supported.
- Centralize common HTTP configuration.
- Handle authentication consistently.
- Handle token expiration.
- Apply appropriate request timeouts.
- Handle network failures.
- Avoid exposing secrets in frontend code.
- Prevent duplicate submissions.
- Cancel obsolete requests when appropriate.
- Handle pagination and filtering consistently.

### 11.3 API UI States

For every API-driven feature, handle:

- Loading.
- Success.
- Empty response.
- Validation error.
- Authentication failure.
- Authorization failure.
- Not found.
- Server error.
- Network failure.

Display user-friendly messages without exposing internal backend details.

### 11.4 Data Synchronization

Consider:

- Cache invalidation.
- Refetching.
- Optimistic updates.
- Concurrent updates.
- Stale responses.
- Duplicate requests.
- Background refresh.

Choose behavior based on the business requirements.

---

## 12. Forms and Validation

### 12.1 Form Design

Forms should have:

- Clear labels.
- Helpful descriptions.
- Required field indicators.
- Appropriate input types.
- Logical field grouping.
- Clear validation messages.
- Accessible controls.

### 12.2 Validation

Implement:

- Required field validation.
- Type validation.
- Length constraints.
- Format validation.
- Business validation.
- Cross-field validation.
- Server-side validation error handling.

Client-side validation improves UX but never replaces backend validation.

### 12.3 Form Submission

Handle:

- Submitting state.
- Duplicate submissions.
- Success feedback.
- Failure feedback.
- Preserving user input after recoverable failures.
- Reset behavior.
- Navigation after successful submission.

### 12.4 File Uploads

When implementing uploads:

- Validate file type.
- Validate file size.
- Display upload progress where applicable.
- Handle upload failures.
- Provide retry or removal options.
- Avoid trusting client-provided file metadata.
- Follow backend upload and security contracts.

---

## 13. Navigation and Routing

### 13.1 Routing Standards

- Follow existing route conventions.
- Use meaningful route names.
- Handle unknown routes.
- Protect authenticated routes.
- Enforce authorization on the backend.
- Preserve navigation state where needed.
- Support browser back and forward behavior.

### 13.2 Navigation States

Consider:

- Loading route data.
- Unauthorized access.
- Missing resources.
- Navigation during form edits.
- Unsaved changes.
- Deep links.
- Refreshing a nested route.

Do not treat frontend route protection as a replacement for backend authorization.

---

## 14. Responsive Design

Implement layouts that adapt to different screen sizes.

### 14.1 Responsive Principles

- Prefer fluid layouts.
- Use the project's breakpoints.
- Avoid fixed widths unless necessary.
- Ensure content remains readable.
- Avoid horizontal overflow.
- Adapt navigation for smaller screens.
- Handle tables and complex content appropriately.
- Keep touch targets usable.

### 14.2 Responsive Validation

Verify:

- Small mobile width.
- Typical mobile width.
- Tablet width.
- Desktop width.
- Large desktop width.

Check both layout and actual interaction behavior.

Do not assume that a page is responsive because it uses CSS media queries.

---

## 15. Accessibility

Follow applicable accessibility standards, including WCAG guidance.

Evaluate:

- Semantic HTML.
- Keyboard navigation.
- Focus management.
- Accessible labels.
- Form error announcements.
- Color contrast.
- Screen reader behavior.
- Alternative text.
- Modal focus handling.
- Reduced-motion preferences.

### Accessibility Rules

- Do not use color as the only indicator.
- Do not use clickable `div` elements when semantic controls are appropriate.
- Ensure interactive controls are keyboard accessible.
- Maintain visible focus indicators.
- Use appropriate ARIA attributes when native semantics are insufficient.

Use `accessibility-review` before delivery.

---

## 16. Animation and Interaction

Animations should improve understanding and feedback.

### 16.1 Interaction Design

Define:

- Hover states.
- Focus states.
- Active states.
- Disabled states.
- Press states.
- Loading feedback.
- Transition behavior.

### 16.2 Animation Standards

- Keep animations purposeful.
- Avoid unnecessary motion.
- Prefer efficient CSS or platform-native animations.
- Avoid animating expensive layout properties unnecessarily.
- Respect reduced-motion preferences.
- Maintain interaction responsiveness.

Use `ui-animation-motion` and `animation-performance` when relevant.

---

## 17. Frontend Security

Use `ui-security-review` for security-sensitive features.

Evaluate:

- Cross-site scripting (XSS).
- Cross-site request forgery (CSRF).
- Unsafe HTML rendering.
- Token storage.
- Authentication handling.
- Authorization assumptions.
- Sensitive information exposure.
- Dependency vulnerabilities.
- File upload behavior.
- URL validation.
- Open redirects.
- Content Security Policy where applicable.

### Security Rules

- Never embed private API secrets in frontend bundles.
- Avoid unsafe HTML injection.
- Do not trust browser-side role checks.
- Validate external URLs before navigation.
- Do not expose sensitive data in logs or browser storage unnecessarily.
- Follow the application's established authentication architecture.

---

## 18. Frontend Performance

Evaluate performance based on actual user experience.

Consider:

- Initial page load.
- JavaScript bundle size.
- Rendering performance.
- Component re-renders.
- Network requests.
- Image optimization.
- Font loading.
- Lazy loading.
- Code splitting.
- List virtualization.
- Caching.
- Layout shifts.

### Performance Rules

- Measure before optimizing.
- Avoid unnecessary dependencies.
- Avoid rendering large lists without an appropriate strategy.
- Optimize images and assets.
- Load non-critical code lazily when useful.
- Avoid unnecessary network requests.
- Avoid expensive calculations during frequent renders.
- Prevent memory leaks.
- Keep interactions responsive.

Use relevant skills:

- `rendering-performance`
- `asset-optimization`
- `memory-management-ui`
- `ui-profiling`

---

## 19. Testing Strategy

Testing is mandatory for meaningful frontend features.

### 19.1 Unit Tests

Test:

- Utility functions.
- Custom hooks.
- Business logic.
- Validation.
- State transformations.
- Component behavior.

### 19.2 Component Tests

Test:

- Rendering.
- User interactions.
- Props.
- State transitions.
- Loading states.
- Error states.
- Accessibility behavior.

### 19.3 Integration Tests

Test:

- API integration.
- Form submission.
- Navigation flows.
- Authentication-dependent behavior.
- Multi-component interactions.

### 19.4 End-to-End Tests

For critical user journeys, test:

- Complete workflows.
- Successful operations.
- Failure scenarios.
- Permissions.
- Browser navigation.
- Data persistence.

### 19.5 Visual Regression Tests

Use visual regression testing where visual consistency is important.

Verify:

- Layout changes.
- Typography.
- Spacing.
- Responsive behavior.
- Component appearance.
- Theme variations.

Do not treat a screenshot match as proof of functional correctness.

---

## 20. Code Quality Review

Before completion, evaluate:

- Component responsibilities.
- Reusability.
- State ownership.
- API separation.
- Naming.
- Readability.
- Type safety.
- Accessibility.
- Security.
- Performance.
- Test coverage.
- Responsive behavior.

Use relevant skills:

- `engineering-review`
- `ui-code-review`
- `ui-design-review`
- `accessibility-review`
- `ui-testing`
- `refactoring`

Fix confirmed issues and avoid unrelated refactoring.

---

## 21. Implementation Validation

Inspect the project scripts before running commands.

Typical commands may include:

```bash
npm run lint
npm run typecheck
npm run test
npm run build
```

For other package managers, use the equivalent project commands.

Additional checks may include:

- Browser-based tests.
- Accessibility checks.
- Visual regression tests.
- Bundle analysis.
- Dependency vulnerability scanning.
- Responsive layout verification.

### Validation Rules

- Run relevant checks after implementation.
- Fix failures introduced by the change.
- Distinguish existing failures from new failures.
- Do not weaken tests just to get a passing result.
- Do not claim checks passed unless they were actually executed.
- Record checks that could not be performed.

---

## 22. Documentation

Update relevant documentation:

- Component documentation.
- API integration notes.
- Design-system documentation.
- Feature usage instructions.
- Environment configuration.
- Accessibility requirements.
- Testing instructions.

Avoid unnecessary documentation for trivial changes.

---

## 23. Final Delivery Report

Use `templates/FEATURE-PLAN.template.md` for significant feature plans and `templates/REVIEW_REPORT.template.md` for formal reviews when needed.

The final response should contain:

### Implementation Summary

- What was implemented.
- Main user-facing behavior.
- Important technical decisions.

### Screens and Components

| Screen / Component | Change | Purpose |
|---|---|---|
| [Component] | [Added / Modified] | [Reason] |

### Files Changed

| File | Change | Reason |
|---|---|---|
| [File path] | [Added / Modified / Deleted] | [Reason] |

### API Integration

- [Endpoints integrated]
- [Request and response changes]
- [Error handling]

### Testing Results

| Check | Result |
|---|---|
| Unit tests | [PASS / FAIL / NOT RUN] |
| Component tests | [PASS / FAIL / NOT RUN] |
| Integration tests | [PASS / FAIL / NOT RUN] |
| E2E tests | [PASS / FAIL / NOT RUN] |
| Build | [PASS / FAIL / NOT RUN] |
| Accessibility | [PASS / FAIL / NOT RUN] |

### Remaining Work

- [Known limitations]
- [Pending dependencies]
- [Follow-up tasks]

### Risks

[Document unresolved technical or UX risks.]

---

## 24. Definition of Done

- [ ] Requirements and user journeys are understood.
- [ ] Existing project conventions are respected.
- [ ] Relevant skills are selected and applied.
- [ ] Feature plan is completed when appropriate.
- [ ] Screen inventory and component structure are defined.
- [ ] Design system is followed.
- [ ] All important UI states are handled.
- [ ] Responsive behavior is implemented.
- [ ] Accessibility requirements are addressed.
- [ ] API integration is implemented correctly.
- [ ] State management is appropriate.
- [ ] Forms and validation work correctly.
- [ ] Security concerns are addressed.
- [ ] Unit and component tests are added or updated.
- [ ] Relevant integration and E2E tests are added or updated.
- [ ] Performance has been evaluated.
- [ ] Build and relevant checks are executed.
- [ ] Documentation is updated where necessary.
- [ ] Final delivery summary is provided.
- [ ] Remaining risks and limitations are documented.

---

## 25. Important Instructions for AI Agents

1. Understand the existing application before modifying it.
2. Read project instructions and `PROJECT_PROFILE.md`.
3. Read relevant skill files before claiming to apply them.
4. Follow the existing design system.
5. Do not invent API contracts or backend behavior.
6. Do not implement only the happy path.
7. Do not create unnecessary components or abstractions.
8. Do not introduce unnecessary dependencies.
9. Preserve existing navigation and application behavior.
10. Treat accessibility and responsive design as core requirements.
11. Never expose secrets or sensitive data in frontend code.
12. Do not claim visual or functional verification without performing it.
13. Do not make unrelated changes.
14. Ask for clarification when important user behavior is ambiguous.
15. Validate the feature before declaring it complete.

**The objective is not simply to create a visually attractive interface. The objective is to deliver a usable, accessible, secure, maintainable, and performant frontend feature.**
