
# Full-Stack Feature Development Workflow

## 1. Purpose

This workflow defines the end-to-end process for designing, implementing, integrating, testing, and delivering full-stack application features.

A full-stack feature may involve:

- Frontend pages and components.
- Backend APIs and business logic.
- Database schema and persistence.
- Authentication and authorization.
- External service integrations.
- Background jobs and asynchronous processing.
- End-to-end user workflows.

The objective is to deliver a complete feature where frontend and backend components work together reliably.

The implementation must be:

- Aligned with business requirements.
- Consistent across frontend and backend.
- Secure and maintainable.
- Responsive and accessible.
- Reliable under expected failure conditions.
- Properly tested across integration boundaries.

---

## 2. When to Use

Use this workflow when:

- Building a complete feature from UI to database.
- Developing new modules in an existing application.
- Creating dashboards backed by new APIs.
- Implementing user registration or onboarding flows.
- Building order, payment, booking, or transaction workflows.
- Implementing admin and customer-facing functionality.
- Adding new entities with frontend CRUD operations.
- Integrating third-party services into a user-facing workflow.
- Changing existing features across frontend and backend.
- Building a feature that spans multiple services.

Do not use this workflow for isolated frontend-only or backend-only tasks. Use the specialized workflow when only one layer is involved.

---

## 3. Initial Project Discovery

Before implementation, inspect the entire application.

### 3.1 Read Project Instructions

Inspect these files if available:

1. `AGENTS.md`
2. `CLAUDE.md`
3. `PROJECT_PROFILE.md`
4. `README.md`
5. Module-specific instructions.
6. Architecture documentation.
7. Existing API documentation.

### 3.2 Understand the Technology Stack

Identify:

**Frontend**
- Framework and version.
- Programming language.
- Build tool.
- Routing.
- State management.
- UI component library.
- Styling approach.
- API client.
- Form validation.
- Testing framework.

**Backend**
- Programming language.
- Framework and version.
- Application architecture.
- API framework.
- Database access technology.
- Authentication mechanism.
- Messaging and background processing.
- Testing framework.

**Infrastructure**
- Database.
- Cache.
- Message broker.
- Object storage.
- External integrations.
- Deployment environment.
- CI/CD.
- Monitoring and logging.

Do not assume that the project uses a particular stack.

### 3.3 Inspect Existing Architecture

Understand:

- Frontend and backend repository boundaries.
- Module responsibilities.
- Existing API contracts.
- Authentication flow.
- Database schema.
- Shared types or generated API clients.
- Error response conventions.
- Deployment dependencies.
- Existing integration patterns.

### 3.4 Inspect Similar Features

Search for existing implementations before creating new ones.

Identify:

- Reusable frontend components.
- Existing backend services.
- Shared business logic.
- Existing API endpoints.
- Reusable database entities.
- Common validation and error-handling mechanisms.

Avoid duplicating existing functionality.

---

## 4. Requirement Analysis

Understand the complete user and system workflow.

### 4.1 Business Understanding

Answer:

- What problem does the feature solve?
- Who will use it?
- What business operation is involved?
- What is the expected user journey?
- What data is required?
- What business rules apply?
- What are the expected success and failure outcomes?
- Which existing features may be affected?

### 4.2 Define Functional Requirements

Break requirements into user-facing and backend responsibilities.

Example: Expense Claim Feature.

**Frontend requirements**
- Display available benefit categories.
- Show allocated and remaining balances.
- Allow users to create claims.
- Allow document uploads.
- Display claim history.
- Display claim status.

**Backend requirements**
- Retrieve benefit allocations.
- Validate claim eligibility.
- Validate claim amount.
- Store claim details.
- Process uploaded documents.
- Manage claim status transitions.
- Provide claim history.

**Database requirements**
- Store claims.
- Store document metadata.
- Maintain claim status.
- Associate claims with employees and benefit categories.
- Preserve audit history where required.

### 4.3 Define Non-Functional Requirements

Evaluate:

- Performance.
- Security.
- Scalability.
- Availability.
- Data consistency.
- Accessibility.
- Maintainability.
- Observability.
- Reliability.
- Backward compatibility.

### 4.4 Define Acceptance Criteria

Convert the requirements into testable conditions.

Example:

- Given an eligible employee, when they submit a valid claim, the system creates a claim.
- Given an invalid claim amount, the system rejects the request with a meaningful validation error.
- Given a successful submission, the UI displays the created claim.
- Given a failed submission, the UI preserves the user's entered information where appropriate.
- Given an unauthorized user, the backend rejects access to another employee's claim.

---

## 5. Skill Selection and Combination

Discover skills under `.agents/skills/`.

Read the complete `SKILL.md` instructions for relevant skills.

### 5.1 Architecture Skills

- `engineering-review`
- `architecture-review`
- `solid-oop-review`
- `design-pattern-review`

### 5.2 Backend Skills

- `java-spring-review`
- `database-review`
- `api-design-review`
- `security-review`
- `performance-review`
- `test-review`
- `backend-code-review`
- `refactoring`

### 5.3 Frontend Skills

- `ui-design-principles`
- `design-system`
- `responsive-adaptive-design`
- `accessibility-review`
- `ux-interaction-design`
- `ui-architecture`
- `ui-component-engineering`
- `ui-implementation`
- `state-management`
- `navigation-routing`
- `forms-validation`
- `api-ui-integration`
- `ui-testing`
- `ui-security-review`
- `ui-code-review`

### 5.4 Selection Rules

- Select skills based on actual feature requirements.
- Do not read every skill unnecessarily.
- Combine frontend, backend, and architecture skills.
- Read specialized skills when the feature involves payments, files, messaging, security, or performance.
- Apply the selected skills throughout planning, implementation, and review.

### 5.5 Example: Payment Feature

A full-stack payment feature may require:

1. `architecture-review`
2. `java-spring-review`
3. `database-review`
4. `api-design-review`
5. `security-review`
6. `ui-architecture`
7. `ui-component-engineering`
8. `api-ui-integration`
9. `forms-validation`
10. `test-review`
11. `ui-testing`
12. `backend-code-review`
13. `ui-code-review`

---

## 6. Feature Planning

For significant features, create a plan using:

`templates/FEATURE-PLAN.template.md`

The plan must cover all impacted layers.

### 6.1 Feature Scope

Document:

- Business objective.
- User roles.
- Functional requirements.
- Non-functional requirements.
- In-scope functionality.
- Out-of-scope functionality.
- Dependencies.
- Assumptions.
- Acceptance criteria.

### 6.2 Layer-wise Planning

| Layer | Planning Requirements |
|---|---|
| Frontend | Screens, components, interactions, UI states |
| API | Endpoints, payloads, validation, errors |
| Backend | Business logic, services, domain rules |
| Database | Entities, relationships, indexes, migrations |
| Security | Authentication, authorization, data protection |
| Integration | External APIs, events, messaging |
| Testing | Unit, integration, contract, E2E tests |
| Deployment | Configuration, migration, rollback |

### 6.3 Dependency Mapping

Identify dependencies between layers.

Example:

```text
User submits expense claim
          |
          v
Frontend form validation
          |
          v
POST /api/claims
          |
          v
Backend authentication
          |
          v
Business validation
          |
          v
Claim service
          |
          v
Database transaction
          |
          v
Claim created
          |
          v
API response
          |
          v
Frontend success state
```

Document alternative failure paths as well.

---

## 7. Architecture Design

Design the interaction between frontend and backend before implementation.

### 7.1 Define System Boundaries

Identify:

- Frontend responsibilities.
- Backend responsibilities.
- Database responsibilities.
- External service responsibilities.
- Shared contracts.
- Authentication boundaries.

Do not move business-critical validation exclusively to the frontend.

### 7.2 Frontend Architecture

Define:

- Pages and routes.
- Feature modules.
- Shared components.
- State ownership.
- API service layer.
- Form handling.
- Error handling.
- Loading and empty states.

### 7.3 Backend Architecture

Define:

- API controllers.
- Application services.
- Domain logic.
- Repositories.
- Entities and DTOs.
- Transaction boundaries.
- Integration adapters.
- Exception handling.

### 7.4 Database Architecture

Define:

- Tables or collections.
- Entity relationships.
- Constraints.
- Indexes.
- Transaction requirements.
- Audit requirements.
- Migration strategy.

### 7.5 Architecture Principles

- Follow existing architectural conventions.
- Maintain separation of concerns.
- Keep frontend and backend responsibilities clear.
- Avoid circular dependencies.
- Avoid unnecessary microservices.
- Use shared contracts where appropriate.
- Prefer explicit integration boundaries.
- Design for expected scale, not hypothetical scale.

---

## 8. API Contract First

Frontend and backend must agree on the API contract before parallel implementation.

### 8.1 Define Each Endpoint

Document:

- HTTP method.
- Endpoint.
- Purpose.
- Authentication.
- Authorization.
- Path parameters.
- Query parameters.
- Request body.
- Response body.
- Validation rules.
- Error codes.
- HTTP status codes.

### 8.2 Example API Contract

Endpoint:

`POST /api/v1/claims`

Request:

```json
{
  "categoryId": "CAT-001",
  "amount": 5000,
  "description": "Travel expense"
}
```

Success response:

```json
{
  "id": "CLM-1001",
  "status": "SUBMITTED",
  "amount": 5000,
  "createdAt": "2026-12-15T10:30:00Z"
}
```

Error response:

```json
{
  "code": "INVALID_CLAIM_AMOUNT",
  "message": "Claim amount exceeds the permitted limit"
}
```

These are illustrative examples. Use actual project naming, formats, and domain rules.

### 8.3 Contract Consistency

Ensure:

- Frontend request types match backend DTOs.
- Field names are consistent.
- Nullability is understood.
- Date and time formats are agreed.
- Enums have consistent values.
- Pagination formats are consistent.
- Error responses are predictable.
- API versioning is handled appropriately.

### 8.4 Contract Validation

Where supported, use:

- OpenAPI specifications.
- Generated API clients.
- Shared schemas.
- Contract tests.
- Request and response validation.

Do not maintain separate undocumented assumptions in frontend and backend code.

---

## 9. Database and Backend Implementation

Follow the `backend-feature-development.md` workflow for detailed backend engineering.

### 9.1 Database Implementation

- Design entities and relationships.
- Add appropriate constraints.
- Create migrations.
- Evaluate indexes.
- Consider concurrent access.
- Define transaction boundaries.
- Protect existing data.
- Consider rollback and recovery.

### 9.2 Backend Implementation

Implement in logical steps:

1. Define domain models.
2. Define request and response DTOs.
3. Implement repository operations.
4. Implement business services.
5. Implement validations.
6. Implement transaction handling.
7. Implement controllers.
8. Implement exception handling.
9. Implement integrations.
10. Add observability.

### 9.3 Backend Validation

- Validate all external inputs.
- Enforce authorization at the backend.
- Handle duplicate requests.
- Protect data integrity.
- Handle concurrent operations.
- Apply appropriate timeouts.
- Avoid leaking internal errors.
- Preserve API compatibility.

---

## 10. Frontend Implementation

Follow the `frontend-feature-development.md` workflow for detailed frontend engineering.

### 10.1 UI Implementation

Implement:

1. Page and route structure.
2. Layout components.
3. Reusable components.
4. Feature-specific components.
5. Forms and validation.
6. State management.
7. API integration.
8. Loading and error states.
9. Responsive layouts.
10. Accessibility behavior.

### 10.2 UI State Handling

Every API-driven screen should consider:

- Initial state.
- Loading state.
- Success state.
- Empty state.
- Validation error.
- API failure.
- Unauthorized state.
- Network failure.

### 10.3 Frontend Data Handling

- Use typed models where supported.
- Keep API calls in the appropriate service layer.
- Prevent duplicate submissions.
- Handle stale responses.
- Handle pagination.
- Apply cache invalidation correctly.
- Avoid exposing sensitive information.

---

## 11. Parallel Development Strategy

When frontend and backend work can be separated safely, they may be developed in parallel.

### 11.1 Establish Contracts First

Before parallel implementation:

1. Finalize API contracts.
2. Agree on data models.
3. Define error structures.
4. Define authentication behavior.
5. Agree on integration assumptions.
6. Define acceptance criteria.

### 11.2 Divide Work

**Backend workstream**
- Database schema.
- Migrations.
- Domain models.
- Business logic.
- API implementation.
- Backend tests.

**Frontend workstream**
- Screens.
- Components.
- Forms.
- State management.
- API client.
- UI tests.

**Integration workstream**
- Contract validation.
- End-to-end flows.
- Error scenarios.
- Cross-layer regression testing.

### 11.3 Parallel Development Rules

- Do not allow frontend and backend to invent different contracts.
- Keep shared assumptions documented.
- Use mock responses when backend implementation is not ready.
- Validate mocks against the agreed contract.
- Reconcile differences before integration.
- Avoid simultaneous conflicting edits to shared files.
- Assign clear ownership of shared types and schemas.

Parallel development should not begin before critical dependencies are understood.

---

## 12. Authentication and Authorization

Evaluate security across all layers.

### Frontend

- Handle login and logout.
- Handle expired sessions.
- Protect navigation where appropriate.
- Avoid exposing sensitive information.
- Handle unauthorized responses.
- Follow safe token-storage practices.

### Backend

- Authenticate requests.
- Authorize every protected operation.
- Validate resource ownership.
- Enforce role and permission rules.
- Protect sensitive fields.
- Validate user identity independently of client input.

### Security Rules

- Frontend route protection is not backend authorization.
- Never trust client-provided roles or permissions.
- Never hardcode secrets in frontend code.
- Never expose credentials or private API keys.
- Validate all untrusted inputs.
- Follow least-privilege access.

Use `security-review` and `ui-security-review` as appropriate.

---

## 13. External Integrations

If the feature integrates external systems:

- Understand the external API contract.
- Define ownership of integration logic.
- Implement timeouts.
- Handle authentication securely.
- Handle failures and retries.
- Avoid unsafe duplicate operations.
- Log outcomes without exposing secrets.
- Define fallback and recovery behavior.

For asynchronous integrations, evaluate:

- Message delivery.
- Duplicate events.
- Ordering.
- Retry policies.
- Dead-letter handling.
- Eventual consistency.
- Reconciliation.

Follow the backend workflow for detailed resilience and messaging standards.

---

## 14. Cross-Layer Error Handling

Errors must be handled consistently from the database to the UI.

### 14.1 Backend Error Classification

Distinguish:

- Validation errors.
- Business rule violations.
- Authentication failures.
- Authorization failures.
- Missing resources.
- Conflicts.
- External dependency failures.
- Unexpected internal errors.

### 14.2 Frontend Error Handling

Map backend error responses to appropriate UI behavior.

Examples:

| Backend Error | Frontend Behavior |
|---|---|
| Validation error | Display field-level messages |
| Unauthorized | Redirect or request authentication |
| Forbidden | Display access-denied state |
| Not found | Display missing-resource state |
| Conflict | Explain the conflict and recovery option |
| Rate limited | Explain retry behavior |
| Server error | Display a safe generic message |
| Network failure | Show connectivity feedback |

Do not expose internal backend exception messages directly to users.

---

## 15. Testing Strategy

Testing must cover individual layers and the complete user journey.

### 15.1 Frontend Tests

Test:

- Component rendering.
- User interactions.
- Form validation.
- Loading and error states.
- State transitions.
- Routing.
- Accessibility.
- API error handling.

### 15.2 Backend Tests

Test:

- Business logic.
- Validation.
- Database operations.
- Transactions.
- Authorization.
- Exception handling.
- Integration boundaries.
- Concurrency-sensitive behavior.

### 15.3 API Contract Tests

Verify:

- Request structure.
- Response structure.
- Field types.
- Nullability.
- Error formats.
- Status codes.
- Backward compatibility.

### 15.4 Integration Tests

Verify that:

- Frontend sends the expected request.
- Backend accepts the request.
- Business rules are enforced.
- Data is persisted correctly.
- Backend responses are correctly interpreted.
- UI state updates correctly.
- Failures are handled correctly.

### 15.5 End-to-End Tests

Test complete user journeys.

Example:

```text
Login
  |
  v
Open Expense Claims
  |
  v
View Available Benefits
  |
  v
Create Claim
  |
  v
Enter Claim Details
  |
  v
Upload Supporting Document
  |
  v
Submit Claim
  |
  v
Backend Validates Claim
  |
  v
Claim Persisted
  |
  v
Frontend Displays Confirmation
  |
  v
User Views Claim History
```

Also test failure scenarios, such as:

- Invalid claim.
- Unauthorized access.
- Upload failure.
- Duplicate submission.
- Backend timeout.
- Database failure.

### 15.6 Regression Testing

Identify impacted existing workflows.

Verify that changes do not break:

- Existing frontend pages.
- Existing API consumers.
- Existing business operations.
- Existing database records.
- Authentication and authorization.
- Shared components.

---

## 16. Performance and Reliability

Evaluate the entire request lifecycle.

Consider:

**Frontend**
- Bundle size.
- Rendering performance.
- API request count.
- Image optimization.
- State updates.
- Caching.

**Backend**
- API latency.
- Database query performance.
- Connection pools.
- Thread pools.
- External service latency.
- Caching.

**Integration**
- Network overhead.
- Payload size.
- Timeouts.
- Retries.
- Failure recovery.

Avoid optimizing one layer while introducing unnecessary bottlenecks in another.

---

## 17. Observability

Ensure the feature can be diagnosed in production.

Evaluate:

- Structured logs.
- Request correlation IDs.
- Distributed tracing.
- Backend metrics.
- Frontend error reporting.
- API latency.
- Failure rates.
- External dependency health.
- Business operation metrics.

Avoid logging sensitive user information.

For multi-service flows, use correlation identifiers to connect related operations.

---

## 18. Code Quality Review

Perform separate and combined reviews.

### Backend Review

Use relevant skills:

- `architecture-review`
- `java-spring-review`
- `database-review`
- `api-design-review`
- `security-review`
- `backend-code-review`

### Frontend Review

Use relevant skills:

- `ui-architecture`
- `ui-component-engineering`
- `accessibility-review`
- `ui-design-review`
- `ui-security-review`
- `ui-code-review`

### Integration Review

Evaluate:

- Contract consistency.
- Data type compatibility.
- Error handling.
- Authentication flow.
- State synchronization.
- Backward compatibility.
- End-to-end correctness.

Use `engineering-review` for the overall assessment.

---

## 19. Implementation Validation

Inspect the actual project scripts and build configuration before executing commands.

### Frontend Examples

```bash
npm run lint
npm run typecheck
npm run test
npm run build
```

### Backend Maven Examples

```bash
./mvnw clean test
./mvnw verify
```

### Backend Gradle Examples

```bash
./gradlew test
./gradlew build
```

### Integration Validation

Run applicable:

- API contract tests.
- Database migration tests.
- Integration tests.
- End-to-end tests.
- Security checks.
- Accessibility checks.
- Browser tests.

### Validation Rules

- Validate frontend and backend independently.
- Validate their integration together.
- Fix regressions introduced by the feature.
- Distinguish pre-existing failures from new failures.
- Do not claim checks passed without executing them.
- Document unavailable environments and unverified checks.

---

## 20. Documentation

Update relevant documentation:

- Feature documentation.
- API documentation.
- Database migration notes.
- Architecture diagrams.
- Component documentation.
- Environment variables.
- Local setup instructions.
- Integration instructions.
- Operational runbooks.

Document breaking changes and deployment dependencies.

---

## 21. Deployment and Release Considerations

Before delivery, evaluate:

- Frontend and backend deployment compatibility.
- API version compatibility.
- Database migration ordering.
- Environment configuration.
- Feature flags.
- Backward compatibility.
- Rollback strategy.
- Monitoring requirements.

### Deployment Safety

For changes involving database and API contracts:

1. Determine the safe migration order.
2. Consider old and new application versions running simultaneously.
3. Avoid destructive schema changes during incompatible deployments.
4. Use backward-compatible transitions where practical.
5. Define rollback or forward-recovery procedures.

Do not assume frontend and backend are deployed simultaneously.

---

## 22. Final Delivery Report

Use:

- `templates/FEATURE-PLAN.template.md` for significant feature planning.
- `templates/REVIEW_REPORT.template.md` for formal engineering review.

The final response should contain:

### Feature Summary

- Business problem solved.
- User-facing functionality.
- Important technical decisions.

### Frontend Changes

| File | Change | Purpose |
|---|---|---|
| [File path] | [Added / Modified] | [Reason] |

### Backend Changes

| File | Change | Purpose |
|---|---|---|
| [File path] | [Added / Modified] | [Reason] |

### Database Changes

- Schema changes.
- Migrations.
- Indexes and constraints.
- Data migration requirements.

### API Changes

- New or modified endpoints.
- Request and response changes.
- Error handling.
- Compatibility impact.

### Integration Results

- Frontend and backend contract verification.
- Complete user journey verification.
- External integrations tested.

### Testing Results

| Test Type | Result |
|---|---|
| Frontend unit tests | [PASS / FAIL / NOT RUN] |
| Frontend component tests | [PASS / FAIL / NOT RUN] |
| Backend unit tests | [PASS / FAIL / NOT RUN] |
| Backend integration tests | [PASS / FAIL / NOT RUN] |
| API contract tests | [PASS / FAIL / NOT RUN] |
| End-to-end tests | [PASS / FAIL / NOT RUN] |
| Build | [PASS / FAIL / NOT RUN] |

### Remaining Work

- Known limitations.
- Pending dependencies.
- Follow-up tasks.

### Risks

Document unresolved technical, operational, or business risks.

---

## 23. Definition of Done

- [ ] Business requirements are understood.
- [ ] User journeys and acceptance criteria are defined.
- [ ] Existing project architecture is understood.
- [ ] Relevant skills are selected and applied.
- [ ] Feature plan is completed when appropriate.
- [ ] Frontend and backend responsibilities are clear.
- [ ] API contracts are agreed upon.
- [ ] Database changes are reviewed.
- [ ] Backend business logic is implemented.
- [ ] Frontend screens and components are implemented.
- [ ] Authentication and authorization are enforced.
- [ ] Cross-layer error handling is implemented.
- [ ] Loading, empty, success, and failure states are handled.
- [ ] Responsive and accessibility requirements are addressed.
- [ ] Frontend tests are added or updated.
- [ ] Backend tests are added or updated.
- [ ] Integration and contract tests are completed where applicable.
- [ ] End-to-end critical flows are verified.
- [ ] Performance and reliability are evaluated.
- [ ] Documentation is updated.
- [ ] Deployment and migration risks are assessed.
- [ ] Build and relevant validation commands are executed.
- [ ] Final delivery report is provided.
- [ ] Remaining risks and limitations are documented.

---

## 24. Important Instructions for AI Agents

1. Understand the complete user journey before implementation.
2. Read project instructions and `PROJECT_PROFILE.md`.
3. Inspect both frontend and backend architecture.
4. Read relevant skill files before applying them.
5. Establish API contracts before independent frontend and backend implementation.
6. Never invent backend behavior or API contracts.
7. Keep business-critical validation on the backend.
8. Maintain consistent request, response, and error models.
9. Do not introduce unnecessary frameworks or dependencies.
10. Do not duplicate business logic across frontend and backend.
11. Protect data integrity and authorization boundaries.
12. Test individual layers and their integration.
13. Do not claim unexecuted tests or checks have passed.
14. Avoid unrelated refactoring.
15. Ask for clarification when business rules are ambiguous.
16. Document assumptions and integration dependencies.
17. Consider deployment compatibility and database migrations.
18. Provide a factual final implementation report.

**The objective is to deliver a complete, integrated feature—not merely a frontend screen connected to an API.**
