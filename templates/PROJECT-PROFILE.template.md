
---
profile_version: 1.0
project_name: "[PROJECT_NAME]"
project_type: "[Backend / Frontend / Mobile / Desktop / Full Stack]"
primary_language: "[LANGUAGE]"
status: "Active"
---

# Project Profile

> This document provides the technical and architectural context of the project to AI coding agents.
>
> Read this file before implementing features, refactoring code, or performing engineering reviews.
>
> Keep this document updated when major architectural or technology decisions change.

---

## 1. Project Overview

### Project Name

[Enter project name]

### Project Description

[Explain what the application does.]

### Business Domain

[For example: FinTech, Healthcare, E-commerce, SaaS, Education.]

### Business Objective

[Explain the problem this project solves.]

### Target Users

- [User type 1]
- [User type 2]

### Current Project Status

[Development / Production / Maintenance / Migration]

---

## 2. Technology Stack

Document the actual technologies used by the project.

### Backend

| Technology | Version | Purpose |
|---|---|---|
| Java | [Version] | Programming language |
| Spring Boot | [Version] | Application framework |
| Hibernate / JPA | [Version] | Persistence |
| Maven / Gradle | [Version] | Build tool |

### Frontend

| Technology | Version | Purpose |
|---|---|---|
| React / Angular / Vue | [Version] | UI framework |
| TypeScript / JavaScript | [Version] | Programming language |
| State Management | [Name] | State handling |
| Styling | [Name] | UI styling |

### Mobile

| Technology | Version | Purpose |
|---|---|---|
| Flutter / React Native | [Version] | Mobile framework |
| Dart / TypeScript | [Version] | Programming language |
| Navigation | [Name] | Navigation |
| State Management | [Name] | State handling |

### Desktop

| Technology | Version | Purpose |
|---|---|---|
| Electron / Tauri | [Version] | Desktop framework |
| React / Vue / Other | [Version] | UI framework |
| Native Integration | [Technology] | OS integration |

### Database and Storage

| Technology | Purpose |
|---|---|
| PostgreSQL / MySQL | Relational database |
| Redis | Caching |
| DynamoDB / MongoDB | NoSQL database |
| S3 / Object Storage | File storage |

### Infrastructure and DevOps

| Technology | Purpose |
|---|---|
| AWS / GCP / Azure | Cloud provider |
| Docker | Containerization |
| Kubernetes | Orchestration |
| GitHub Actions | CI/CD |
| Monitoring | [Tool] |

Only list technologies actually used by the project.

---

## 3. Repository Structure

Document the actual repository structure.

```text
project-root/
├── src/
│   ├── main/
│   └── test/
├── docs/
├── scripts/
├── pom.xml
├── README.md
└── PROJECT-PROFILE.md
```

### Important Directories

| Directory | Responsibility |
|---|---|
| [Path] | [Purpose] |
| [Path] | [Purpose] |

### Important Entry Points

| File | Responsibility |
|---|---|
| [File] | [Purpose] |

---

## 4. Architecture Overview

### Architecture Style

[Monolith / Modular Monolith / Microservices / Event Driven / Serverless / Other]

### Architecture Description

[Explain the major components and how they communicate.]

### Major Modules

| Module | Responsibility | Dependencies |
|---|---|---|
| [Module] | [Purpose] | [Dependencies] |

### Architecture Diagram

[Add Mermaid diagram or link to architecture documentation.]

### Request Lifecycle

Explain how a request travels through the application.

1. Client initiates request.
2. API or application entry point receives it.
3. Validation and authorization are performed.
4. Business logic executes.
5. Data is accessed or modified.
6. Response is returned.

Adapt this to the actual application architecture.

---

## 5. Coding Standards

### Naming Conventions

Document project-specific conventions.

- Classes:
- Interfaces:
- Methods:
- Variables:
- Constants:
- Packages:
- Database tables:
- API endpoints:

### Code Organization

[Describe where controllers, services, repositories, DTOs, domain models, and UI components belong.]

### Design Principles

Follow where appropriate:

- SOLID.
- KISS.
- DRY.
- YAGNI.
- Separation of Concerns.
- Composition over inheritance where appropriate.
- Explicit dependencies.
- Consistent error handling.

Avoid unnecessary abstraction and premature optimization.

---

## 6. Backend Engineering Standards

Complete when the project contains a backend.

### API Standards

- REST conventions:
- API versioning:
- Request validation:
- Response format:
- Error handling:
- Pagination:
- Authentication:
- Authorization:

### Database Standards

- Schema naming:
- Primary key strategy:
- Indexing strategy:
- Transaction management:
- Migration tool:
- Query conventions:

### Business Logic

[Explain where business rules belong and how services should interact.]

### External Integrations

| Service | Purpose | Integration Method |
|---|---|---|
| [Service] | [Purpose] | [REST / Events / SDK] |

### Reliability Standards

- Timeouts:
- Retry policies:
- Circuit breakers:
- Idempotency:
- Logging:
- Metrics:
- Tracing:

---

## 7. Frontend Engineering Standards

Complete when the project contains a frontend.

### UI Architecture

[Describe page, feature, component, and shared UI organization.]

### Component Standards

- Component naming:
- Component responsibility:
- Reusability:
- Shared components:
- Styling approach:

### State Management

[Document local, global, server, and persisted state strategies.]

### API Integration

[Describe API client, authentication handling, error handling, and data fetching.]

### UI/UX Standards

- Responsive behavior:
- Accessibility:
- Loading states:
- Empty states:
- Error states:
- Design system:
- Animation conventions:

---

## 8. Mobile and Desktop Standards

Complete relevant sections only.

### Mobile

- Navigation:
- Lifecycle handling:
- Permissions:
- Offline behavior:
- Platform-specific behavior:
- Secure storage:
- Performance requirements:

### Desktop

- Window management:
- Native integration:
- IPC or command boundaries:
- Filesystem access:
- Deep links:
- Application updates:
- Security configuration:

---

## 9. Security Standards

Document the project's security requirements.

### Authentication

[Authentication approach and session management.]

### Authorization

[Roles, permissions, and access-control model.]

### Sensitive Data

[Describe sensitive information and how it is protected.]

### Security Requirements

- Never hardcode secrets.
- Validate untrusted input.
- Enforce authorization on trusted backend boundaries.
- Use secure communication.
- Avoid exposing sensitive information in logs.
- Keep dependencies updated.
- Follow least privilege.
- Review third-party integrations.

### Compliance Requirements

[List applicable requirements, if any.]

---

## 10. Testing Standards

### Test Frameworks

| Test Type | Framework / Tool |
|---|---|
| Unit Testing | [Tool] |
| Integration Testing | [Tool] |
| API Testing | [Tool] |
| UI Testing | [Tool] |
| E2E Testing | [Tool] |
| Performance Testing | [Tool] |

### Testing Conventions

- Test directory:
- Test naming:
- Test data strategy:
- Mocking strategy:
- CI test execution:

### Quality Gates

- [ ] Unit tests pass.
- [ ] Integration tests pass.
- [ ] Critical user journeys are tested.
- [ ] Security-sensitive changes are reviewed.
- [ ] No critical known defects remain.

---

## 11. Development Workflow

### Local Setup

[Document prerequisites and setup instructions.]

### Build Commands

```bash
# Install dependencies
[COMMAND]

# Build project
[COMMAND]

# Run application
[COMMAND]

# Run tests
[COMMAND]
```

### Environment Variables

| Variable | Purpose | Required |
|---|---|---|
| [VARIABLE_NAME] | [Purpose] | [Yes/No] |

Never store actual credentials or secrets in this document.

### Branching Strategy

[Describe branch naming and merge conventions.]

### Pull Request Standards

[Describe review and approval requirements.]

---

## 12. Engineering Constraints

Document decisions that must not be violated.

### Technology Constraints

- [Constraint]

### Architectural Constraints

- [Constraint]

### Business Constraints

- [Constraint]

### Performance Constraints

- [Constraint]

### Compatibility Constraints

- [Constraint]

---

## 13. Important Architectural Decisions

Record decisions that influence future implementation.

| Decision | Reason | Date | Status |
|---|---|---|---|
| [Decision] | [Reason] | [Date] | Accepted |

For significant decisions, maintain separate Architecture Decision Records (ADRs).

---

## 14. AI Agent Instructions

AI agents working on this project must:

1. Read this project profile before starting significant work.
2. Read the root AGENTS.md and applicable agent-specific instructions.
3. Inspect the actual repository before making assumptions.
4. Follow existing project architecture and conventions.
5. Reuse existing utilities and components where appropriate.
6. Avoid unnecessary dependencies.
7. Avoid unrelated refactoring.
8. Preserve backward compatibility unless a breaking change is explicitly requested.
9. Consider security, performance, reliability, and maintainability.
10. Write tests for important changes.
11. Run relevant build and test commands.
12. Report actual results and unresolved limitations.
13. Update project documentation when architecture or conventions change.

### Skill Selection

Select relevant skills from `.agents/skills/` based on the task.

Do not load every skill for every request.

Combine multiple skills when the task crosses engineering boundaries.

---

## 15. Profile Maintenance

Update this document when:

- The technology stack changes.
- Major architectural decisions change.
- New modules are introduced.
- API conventions change.
- Database strategy changes.
- Security requirements change.
- Development workflow changes.

### Last Updated

[YYYY-MM-DD]

### Maintained By

[Team / Owner]
