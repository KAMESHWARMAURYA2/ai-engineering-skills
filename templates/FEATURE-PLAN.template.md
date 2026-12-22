
# Feature Implementation Plan

> Use this template before implementing a new feature or making a significant change to an existing feature.
> The AI agent must understand the requirements, inspect the existing codebase, identify dependencies, and prepare an implementation plan before writing code.

---

## 1. Feature Overview

### Feature Name
[Enter feature name]

### Feature Description
[Explain what needs to be implemented.]

### Business Objective
[Explain why this feature is required and what problem it solves.]

### Expected Outcome
[Describe the expected result from the user's perspective.]

---

## 2. Requirements

### Functional Requirements

List all expected functionalities.

1. [Requirement 1]
2. [Requirement 2]
3. [Requirement 3]

### Non-Functional Requirements

Consider relevant requirements:

- Performance:
- Security:
- Scalability:
- Reliability:
- Maintainability:
- Accessibility:
- Compatibility:

### Out of Scope

Explicitly mention what should not be implemented.

- [Out-of-scope item 1]
- [Out-of-scope item 2]

---

## 3. Existing Project Analysis

Before implementation, inspect the existing codebase.

### Existing Architecture

- Architecture style:
- Backend technology:
- Frontend technology:
- Database:
- Authentication:
- External integrations:

### Existing Components to Reuse

| Component | Location | Purpose |
|---|---|---|
| [Component] | [File path] | [Purpose] |

### Existing APIs to Reuse

| API | Method | Purpose |
|---|---|---|
| [API endpoint] | [HTTP method] | [Purpose] |

### Existing Database Tables / Collections

| Name | Purpose | Changes Required |
|---|---|---|
| [Table/Collection] | [Purpose] | [Yes/No] |

### Existing Patterns and Conventions

Document the project's existing conventions.

- Naming conventions:
- Error handling:
- Logging:
- Validation:
- State management:
- API integration:
- Testing:

---

## 4. Engineering Skills to Apply

Identify relevant skills from the AI Engineering Skills System.

### Architecture Skills

- [ ] architecture-review
- [ ] solid-oop-review
- [ ] design-pattern-review

### Backend Skills

- [ ] java-spring-review
- [ ] database-review
- [ ] api-design-review
- [ ] security-review
- [ ] performance-review
- [ ] backend-code-review

### Frontend Skills

- [ ] ui-architecture
- [ ] ui-component-engineering
- [ ] state-management
- [ ] navigation-routing
- [ ] forms-validation
- [ ] api-ui-integration

### Mobile / Desktop Skills

- [ ] mobile-ui-engineering
- [ ] flutter-architecture
- [ ] react-native-architecture
- [ ] desktop-ui-engineering
- [ ] electron-architecture
- [ ] tauri-architecture

### Quality Skills

- [ ] ui-testing
- [ ] visual-regression-testing
- [ ] ui-security-review
- [ ] ui-code-review
- [ ] test-review

### Additional Skills

- [Add other relevant skills]

Only select skills relevant to this feature. Read and apply their actual SKILL.md instructions.

---

## 5. Proposed Architecture

### Architecture Overview

[Explain how the feature fits into the existing architecture.]

### Components Involved

| Component | Responsibility |
|---|---|
| [Component 1] | [Responsibility] |
| [Component 2] | [Responsibility] |

### Data Flow

Describe the complete request or interaction lifecycle.

1. User initiates an action.
2. Frontend validates the input.
3. Request is sent to the backend.
4. Backend processes business logic.
5. Data is persisted or retrieved.
6. Response is returned.
7. Frontend updates the UI.

Adapt this flow to the actual feature.

### Architecture Diagram

[Add Mermaid diagram or link to architecture documentation.]

---

## 6. API Design

Complete this section when the feature involves APIs.

| Field | Description |
|---|---|
| Endpoint | [API path] |
| HTTP Method | [GET/POST/PUT/PATCH/DELETE] |
| Authentication | [Required/Not required] |
| Authorization | [Required permissions] |

### Request

```json
{
  "example": "value"
}
```

### Response

```json
{
  "success": true,
  "data": {}
}
```

### Validation Rules

- [Validation rule 1]
- [Validation rule 2]

### Error Scenarios

| Scenario | Expected Behavior |
|---|---|
| Invalid input | [Expected response] |
| Unauthorized request | [Expected response] |
| Resource not found | [Expected response] |
| Internal failure | [Expected response] |

---

## 7. Database Design

Complete this section when persistence changes are required.

### Schema Changes

| Table / Collection | Operation | Description |
|---|---|---|
| [Name] | [Create/Alter] | [Description] |

### Entity Relationships

[Describe relationships and cardinality.]

### Indexes

[List required indexes and the query patterns they support.]

### Data Integrity

- Unique constraints:
- Foreign keys:
- Transaction boundaries:
- Concurrency considerations:
- Migration and rollback strategy:

---

## 8. UI/UX Implementation

Complete this section when UI changes are required.

### Screens / Components

| Screen / Component | Responsibility |
|---|---|
| [Screen] | [Purpose] |

### UI States

- [ ] Initial state
- [ ] Loading state
- [ ] Success state
- [ ] Empty state
- [ ] Error state
- [ ] Disabled state
- [ ] Permission-denied state

### Interaction Requirements

- User actions:
- Navigation:
- Form validation:
- Responsive behavior:
- Accessibility:

### Design System

Reuse existing:
- Colors
- Typography
- Spacing
- Components
- Icons
- Interaction patterns

Do not introduce a new design system without justification.

---

## 9. Security and Reliability

Identify relevant risks.

- Authentication and authorization:
- Input validation:
- Sensitive data:
- API security:
- Rate limiting:
- Idempotency:
- Concurrency:
- Retry and timeout:
- Audit logging:
- Failure recovery:

Document assumptions and unresolved security questions.

---

## 10. Implementation Plan

Break the work into small, independently verifiable tasks.

| Phase | Task | Files / Modules | Dependencies | Status |
|---|---|---|---|---|
| 1 | Requirement analysis | [Paths] | None | Pending |
| 2 | Architecture design | [Paths] | Phase 1 | Pending |
| 3 | Database changes | [Paths] | Phase 2 | Pending |
| 4 | Backend implementation | [Paths] | Phase 3 | Pending |
| 5 | Frontend implementation | [Paths] | Phase 2/4 | Pending |
| 6 | Integration | [Paths] | Phase 4/5 | Pending |
| 7 | Testing | [Paths] | Phase 6 | Pending |
| 8 | Code review | [Paths] | Phase 7 | Pending |

Adapt the phases to the actual feature. Do not create unnecessary phases.

---

## 11. Testing Strategy

### Unit Tests

- [Test scenario 1]
- [Test scenario 2]

### Integration Tests

- [Test scenario 1]
- [Test scenario 2]

### API Tests

- [Test scenario 1]
- [Test scenario 2]

### UI Tests

- [Test scenario 1]
- [Test scenario 2]

### Edge Cases

- Invalid input.
- Missing data.
- Duplicate requests.
- Concurrent operations.
- External service failure.
- Network interruption.
- Permission failure.

### Acceptance Criteria

- [ ] All functional requirements are satisfied.
- [ ] Existing behavior is not broken.
- [ ] Important error cases are handled.
- [ ] Automated tests pass.
- [ ] Security considerations are addressed.
- [ ] Performance requirements are met.

---

## 12. Risks and Dependencies

| Risk / Dependency | Impact | Mitigation |
|---|---|---|
| [Risk] | [Impact] | [Mitigation] |

### External Dependencies

- Third-party APIs:
- Services:
- Packages:
- Infrastructure:

### Assumptions

- [Assumption 1]
- [Assumption 2]

---

## 13. Deployment and Rollback

### Deployment Requirements

- Environment variables:
- Database migrations:
- Feature flags:
- Infrastructure changes:
- Background jobs:

### Rollback Strategy

[Explain how to safely revert the feature.]

### Monitoring

- Application logs:
- Metrics:
- Alerts:
- Business events:

---

## 14. Final Implementation Summary

Complete this section after implementation.

### Implemented

[Summarize completed work.]

### Files Changed

| File | Change |
|---|---|
| [File path] | [Description] |

### Tests Executed

| Test | Result |
|---|---|
| [Test suite] | [Pass/Fail] |

### Known Limitations

[List unresolved issues.]

### Review Findings

[List important findings and their resolution.]

### Final Status

- [ ] Implementation complete
- [ ] Tests passing
- [ ] Code review complete
- [ ] Security review complete where applicable
- [ ] Documentation updated
- [ ] Ready for deployment

---

## Instructions for AI Agents

1. Read the project instructions and PROJECT-PROFILE.md.
2. Inspect the existing implementation before proposing changes.
3. Never assume a file, class, API, database table, or dependency exists without verifying it.
4. Identify reusable components and existing conventions.
5. Select and read the relevant engineering skills.
6. Create the implementation plan before making significant changes.
7. Identify ambiguities and ask for clarification when they affect architecture or business behavior.
8. Avoid unnecessary refactoring and unrelated changes.
9. Implement incrementally.
10. Run relevant tests and report actual results.
11. Update the final implementation summary.
12. Never claim tests or reviews passed unless they were actually executed.
