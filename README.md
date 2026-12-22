

# AI Engineering Skills — Complete Usage Guide

## 1. Introduction

The AI Engineering Skills repository is a reusable engineering knowledge system designed to help AI coding agents perform software development tasks with consistent engineering standards.

It provides:

- **Skills:** Specialized engineering knowledge and instructions.
- **Master skills:** Orchestrate multiple engineering skills for end-to-end development.
- **Workflows:** Step-by-step development processes.
- **Templates:** Standardized formats for implementation plans and review reports.
- **Agent instructions:** Shared guidance for AI coding agents.

The system can be used with:

- Cursor
- Claude Code
- Other AI coding agents that support compatible `SKILL.md` instructions

The goal is not just to generate code. The goal is to help agents understand requirements, inspect existing architecture, plan changes, implement correctly, test thoroughly, and review production readiness.

---

# 2. Repository Structure

The repository follows this structure:

```text
ai-engineering-skills/
│
├── .agents/
│   └── skills/
│       ├── end-to-end-feature-engineering/
│       ├── end-to-end-web-engineering/
│       ├── end-to-end-mobile-engineering/
│       │
│       ├── engineering-review/
│       ├── architecture-review/
│       ├── solid-oop-review/
│       ├── design-pattern-review/
│       ├── java-spring-review/
│       ├── database-review/
│       ├── api-design-review/
│       ├── security-review/
│       ├── performance-review/
│       ├── test-review/
│       ├── refactoring/
│       │
│       ├── ui-design-principles/
│       ├── design-system/
│       ├── ui-architecture/
│       ├── ui-component-engineering/
│       ├── ui-implementation/
│       ├── react-architecture/
│       ├── react-performance/
│       │
│       ├── mobile-ui-engineering/
│       ├── flutter-architecture/
│       ├── flutter-widget-engineering/
│       ├── react-native-architecture/
│       ├── react-native-component-engineering/
│       │
│       └── ...other engineering skills
│
├── workflows/
│   ├── backend-feature-development.md
│   ├── frontend-feature-development.md
│   ├── full-stack-feature-development.md
│   ├── mobile-feature-development.md
│   ├── desktop-feature-development.md
│   ├── production-readiness-review.md
│   └── visual-editor-development.md
│
├── templates/
│   ├── FEATURE-PLAN.template.md
│   ├── PROJECT-PROFILE.template.md
│   └── REVIEW_REPORT.template.md
│
├── scripts/
│   └── install-global.sh
│
├── docs/
│   └── USAGE-GUIDE.md
│
├── AGENTS.md
├── CLAUDE.md
├── CURSOR_GLOBAL_RULES.md
├── PROJECT_PROFILE.md
├── README.md
└── CHANGELOG.md
```

### Understanding the components

| Component | Responsibility |
|---|---|
| Individual skills | Specialized engineering knowledge |
| Master skills | Coordinate multiple skills for larger tasks |
| Workflows | Define the development sequence |
| Templates | Standardize plans and reports |
| Agent instructions | Define general engineering expectations |
| Project profile | Provide project-specific technical context |

---

# 3. Installation

The global installer creates symbolic links to your local skills repository.

It installs skills into the following locations:

| AI coding agent | Global skills directory |
|---|---|
| General agent skills | `~/.agents/skills/` |
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.cursor/skills/` |

### Step 1: Open the repository

```bash
cd /path/to/ai-engineering-skills
```

### Step 2: Make the installer executable

```bash
chmod +x scripts/install-global.sh
```

### Step 3: Validate the installer

```bash
bash -n scripts/install-global.sh
```

No output generally means the script passed the Bash syntax check.

### Step 4: Install all skills

```bash
./scripts/install-global.sh all
```

### Install specific categories

```bash
# Backend skills
./scripts/install-global.sh backend

# Frontend and web skills
./scripts/install-global.sh frontend

# Mobile skills
./scripts/install-global.sh mobile

# Desktop skills
./scripts/install-global.sh desktop

# Visual editor skills
./scripts/install-global.sh visual-editor

# Quality and review skills
./scripts/install-global.sh quality
```

### Install one specific skill

```bash
./scripts/install-global.sh skill java-spring-review
```

### See available commands

```bash
./scripts/install-global.sh help
```

### Step 5: Verify installation

```bash
ls -la ~/.agents/skills
ls -la ~/.claude/skills
ls -la ~/.cursor/skills
```

Check a specific skill:

```bash
cat ~/.cursor/skills/end-to-end-feature-engineering/SKILL.md
```

The installer installs the skill directories. It does not automatically distribute the repository's workflows, templates, or root-level agent instruction files into every project.

---

# 4. Using the Skills with Cursor

## 4.1 Open your project

1. Open Cursor.
2. Open the software project you want to work on.
3. Open the Agent chat.
4. Make sure the agent has access to your project files.

Cursor should be able to discover the globally installed skills through its supported skills configuration.

## 4.2 Verify skill discovery

Send this prompt to Cursor:

```text
List all engineering skills available to you.

For each skill, provide:

1. Skill name.
2. Description.
3. Whether it is available globally or at project level.
4. Its SKILL.md location.

Identify the master engineering skills separately.

Do not modify any project files.
```

If Cursor does not discover the skills:

1. Restart Cursor.
2. Check the global skills directory.
3. Verify that the symbolic links point to the correct repository.
4. Check that each skill contains a valid `SKILL.md`.
5. Check Cursor's current skills configuration and supported discovery locations.

## 4.3 Invoke a skill manually

You can ask Cursor to use a particular skill.

For example:

```text
Use the end-to-end-feature-engineering skill
to implement this backend feature.
```

You can also try slash-based skill invocation where supported by your Cursor version.

Examples:

```text
/end-to-end-feature-engineering
/java-spring-review
/security-review
/architecture-review
/end-to-end-web-engineering
/end-to-end-mobile-engineering
```

The exact slash-command experience depends on the agent and Cursor version.

## 4.4 Let Cursor select skills automatically

You do not always need to specify the skill name.

Example:

```text
Implement a new REST API for employee expense claims.

Analyze the existing architecture and select the relevant
engineering skills automatically.

Create an implementation plan, implement the feature,
write tests, and perform a production-readiness review.
```

The agent should identify and use relevant skills based on their descriptions and instructions.

## 4.5 Recommended Cursor usage

For a new backend feature:

```text
Read the available engineering skills before making changes.

Use the end-to-end-feature-engineering master skill.

Understand the existing project architecture first.
Analyze my requirements and create an implementation plan.
Select the relevant specialized skills.

Implement the feature, write tests, and complete a
production-readiness review.

Do not skip the review phase.
```

For a new web feature:

```text
Use the end-to-end-web-engineering master skill.

Understand the existing frontend architecture, design system,
routing, state management, and API integration patterns.

Implement the requested feature using the existing conventions.
Verify responsive behavior, accessibility, performance,
and test coverage.
```

For a new mobile feature:

```text
Use the end-to-end-mobile-engineering master skill.

Inspect the existing mobile architecture and platform conventions.

Implement the feature with appropriate navigation, state management,
lifecycle handling, permissions, offline behavior, accessibility,
and performance considerations.

Run the relevant tests and perform a production-readiness review.
```

---

# 5. Using the Skills with Claude Code

## 5.1 Verify installation

Run:

```bash
ls -la ~/.claude/skills
```

Verify a specific skill:

```bash
test -f ~/.claude/skills/end-to-end-feature-engineering/SKILL.md \
  && echo "Skill found" \
  || echo "Skill missing"
```

## 5.2 Open your project

```bash
cd /path/to/your-project
claude
```

Claude Code should discover personal skills from its supported global skills directory.

## 5.3 Verify skill discovery

Ask Claude Code:

```text
List all engineering skills available to you.

For each skill, show:

1. Skill name.
2. Description.
3. Location.
4. Whether it is a master skill or specialized skill.

Do not modify any files.
```

## 5.4 Invoke skills

You can ask Claude Code to use a skill directly.

Examples:

```text
/end-to-end-feature-engineering
/java-spring-review
/database-review
/security-review
/end-to-end-web-engineering
/end-to-end-mobile-engineering
```

You can also describe the task in natural language and let Claude Code select the relevant skills.

## 5.5 Recommended Claude Code usage

Backend feature:

```text
Use the end-to-end-feature-engineering skill.

First inspect the existing codebase and understand its architecture.

Analyze the requirement, identify relevant engineering skills,
and prepare an implementation plan.

After approval of the plan, implement the feature.

Review database design, API contracts, security, concurrency,
performance, error handling, and test coverage.

Run the relevant tests and perform a production-readiness review.

Do not skip any important engineering phase.
```

Mobile feature:

```text
Use the end-to-end-mobile-engineering skill.

Inspect the existing application architecture and identify
the relevant mobile engineering skills.

Prepare a plan before implementation.

Implement the feature following the existing platform conventions.

Verify UI behavior, state management, navigation, lifecycle,
permissions, API integration, offline handling, accessibility,
performance, and testing.

Finish with a production-readiness review.
```

If Claude Code does not discover the skills, restart the session and verify the skill paths and `SKILL.md` files. Refer to the official [Claude Code documentation](https://code.claude.com/docs/) for current discovery behavior.

---

# 6. Master Engineering Skills

The repository has three primary end-to-end master skills.

## 6.1 Backend and general feature engineering

**Skill:** `end-to-end-feature-engineering`

Use it for:

- Java and Spring Boot backend development.
- REST API implementation.
- Database-driven features.
- Microservices.
- Payment integrations.
- Business logic.
- Backend refactoring.
- Backend production-readiness reviews.

It coordinates requirements analysis, architecture, database design, API design, security, performance, testing, implementation, and review.

## 6.2 Web engineering

**Skill:** `end-to-end-web-engineering`

Use it for:

- React applications.
- TypeScript applications.
- Next.js applications.
- Frontend architecture.
- UI implementation.
- Responsive layouts.
- State management.
- Routing.
- API integration.
- Web security and accessibility.
- Web performance.

## 6.3 Mobile engineering

**Skill:** `end-to-end-mobile-engineering`

Use it for:

- Flutter applications.
- React Native applications.
- Android/Kotlin applications.
- iOS/Swift applications.
- Mobile architecture.
- Navigation and state management.
- Native integrations.
- Offline-first applications.
- Mobile performance.
- Mobile production readiness.

### Important

Master skills coordinate specialized skills. You do not need to manually invoke every individual skill for every feature.

However, you can explicitly mention additional skills when you want the agent to focus on a particular engineering area.

---

# 7. Using Multiple Skills Together

The system is designed to combine skills.

For example, a Spring Boot payment feature may require:

```text
end-to-end-feature-engineering
    |
    ├── architecture-review
    ├── java-spring-review
    ├── solid-oop-review
    ├── design-pattern-review
    ├── database-review
    ├── api-design-review
    ├── security-review
    ├── performance-review
    ├── test-review
    └── engineering-review
```

A React feature may require:

```text
end-to-end-web-engineering
    |
    ├── ui-design-principles
    ├── design-system
    ├── ui-architecture
    ├── react-architecture
    ├── react-component-engineering
    ├── react-state-management
    ├── react-performance
    ├── react-accessibility
    ├── api-ui-integration
    └── ui-testing
```

A Flutter feature may require:

```text
end-to-end-mobile-engineering
    |
    ├── mobile-ui-engineering
    ├── flutter-architecture
    ├── flutter-widget-engineering
    ├── flutter-state-management
    ├── flutter-animation-performance
    ├── mobile-lifecycle-permissions
    ├── mobile-offline-first
    ├── mobile-performance
    └── mobile-platform-integration
```

The agent should select skills based on the actual requirements and project technology.

Avoid loading unrelated skills simply to increase the number of skills used.

---

# 8. Using Workflows

Workflows define the sequence of activities for common engineering tasks.

They are located in:

```text
workflows/
```

Available workflows:

| Workflow | Purpose |
|---|---|
| `backend-feature-development.md` | Backend feature development |
| `frontend-feature-development.md` | Frontend feature development |
| `full-stack-feature-development.md` | End-to-end full-stack development |
| `mobile-feature-development.md` | Mobile feature development |
| `desktop-feature-development.md` | Desktop application development |
| `production-readiness-review.md` | Production-readiness assessment |
| `visual-editor-development.md` | Visual editor and canvas-based development |

## 8.1 How to use a workflow

Ask your agent to read the workflow from the repository.

Example:

```text
Read and follow:

workflows/backend-feature-development.md

Also use the end-to-end-feature-engineering master skill.

Understand the existing project before making changes.
Follow the workflow phases in order.
```

For a full-stack feature:

```text
Read and follow:

workflows/full-stack-feature-development.md

Use the relevant backend and web engineering skills.

Implement the complete feature across frontend and backend.
Verify API integration and end-to-end behavior.
```

**Important:** The workflow file must be accessible to the agent. If your skills repository is not inside the current project, provide its absolute path or open the skills repository alongside your project.

---

# 9. Using Templates

Templates provide consistent documentation for development tasks.

They are located in:

```text
templates/
```

## 9.1 Feature plan

File:

```text
templates/FEATURE-PLAN.template.md
```

Use this when starting a new feature.

It helps document:

- Requirements.
- Scope and assumptions.
- Existing architecture.
- Proposed architecture.
- Database changes.
- API contracts.
- Security considerations.
- Implementation tasks.
- Test strategy.
- Deployment considerations.

Prompt:

```text
Read templates/FEATURE-PLAN.template.md.

Analyze my requirement and create a completed feature plan
using this template.

Inspect the existing project before proposing changes.

Do not start implementation until the plan is ready.
```

## 9.2 Project profile

File:

```text
templates/PROJECT-PROFILE.template.md
```

Use this to describe the technical context of your project.

It can contain:

- Project overview.
- Technology stack.
- Architecture.
- Coding standards.
- Database information.
- API conventions.
- Authentication and authorization.
- Testing standards.
- Deployment infrastructure.
- Important constraints.

Prompt:

```text
Read templates/PROJECT-PROFILE.template.md.

Inspect the existing codebase and prepare a PROJECT_PROFILE.md
that accurately describes the project.

Do not invent missing technical details.
Mark unknown information clearly.
```

## 9.3 Review report

File:

```text
templates/REVIEW_REPORT.template.md
```

Use this for engineering reviews.

It helps document:

- Findings.
- Severity.
- Impact.
- Evidence.
- Recommended fixes.
- Test coverage.
- Security concerns.
- Performance concerns.
- Production-readiness status.

Prompt:

```text
Read templates/REVIEW_REPORT.template.md.

Perform a comprehensive review of the current implementation.

Document findings using the template.
Include severity, affected files, evidence, impact,
and recommended remediation.

Do not modify files unless explicitly requested.
```

---

# 10. Common Prompts for Cursor and Claude Code

The following prompts can be used with either Cursor Agent or Claude Code.

Before using them, ensure the relevant skills are installed and discoverable.

## 10.1 General Backend Feature Development

**Recommended master skill:** `end-to-end-feature-engineering`

```text
Read the available engineering skills before making changes.

I want to implement a new backend feature.

First:

1. Understand the existing project architecture.
2. Analyze my requirements and identify ambiguities.
3. Select the relevant engineering skills.
4. Inspect existing code, conventions, and dependencies.
5. Create an implementation plan using
   templates/FEATURE-PLAN.template.md.
6. Review architecture, SOLID principles, design patterns,
   database design, API contracts, security, data structures,
   concurrency, performance, and test coverage.
7. Identify potential edge cases and failure scenarios.
8. Implement the feature following the approved plan.
9. Write unit tests and integration tests where appropriate.
10. Run the relevant tests and inspect the results.
11. Perform a complete code review.
12. Perform a production-readiness review.

Follow the engineering standards defined in the installed skills.

Do not skip the planning or review phases.

Do not claim tests passed unless you actually ran them.
Do not introduce unnecessary dependencies or unrelated changes.
```

## 10.2 Complete Web Application Development

**Recommended master skill:** `end-to-end-web-engineering`

```text
Read the available engineering skills before making changes.

I want to implement a web application or a major web feature.

First:

1. Understand the existing frontend architecture.
2. Identify the framework, language, routing, and state management.
3. Understand the existing design system and component conventions.
4. Analyze the requirements and identify missing details.
5. Select the relevant web, UI/UX, accessibility,
   architecture, and testing skills.
6. Create a complete implementation plan.
7. Define component boundaries and reusable components.
8. Review responsive behavior, accessibility, and UX.
9. Review API integration, authentication, authorization,
   and frontend security.
10. Review state management, loading states, error states,
    empty states, and form validation.
11. Review rendering performance and bundle size.
12. Implement the feature following the plan.
13. Write appropriate component, integration, and end-to-end tests.
14. Verify responsive layouts and browser behavior.
15. Perform a final UI and code review.

Follow the existing project conventions.

Avoid unnecessary dependencies, duplicate components,
and unrelated architectural changes.

Do not skip accessibility, testing, or production-readiness checks.
```

## 10.3 Complete Mobile Application Development

**Recommended master skill:** `end-to-end-mobile-engineering`

```text
Read the available engineering skills before making changes.

I want to implement a mobile application feature.

First:

1. Understand the existing mobile application architecture.
2. Identify whether the application uses Flutter,
   React Native, Android/Kotlin, or iOS/Swift.
3. Understand navigation, state management, API integration,
   and existing UI conventions.
4. Analyze the requirements and identify missing details.
5. Select the relevant mobile engineering skills.
6. Create a complete implementation plan.
7. Review UI/UX, responsive layouts, accessibility,
   and platform-specific behavior.
8. Review navigation, state management, and component architecture.
9. Review lifecycle handling, permissions, and native integrations.
10. Review offline behavior, caching, and network failure handling.
11. Review security, sensitive data storage, and authentication.
12. Review rendering performance, memory usage, and battery impact.
13. Implement the feature.
14. Write appropriate unit, widget/component, and integration tests.
15. Verify behavior on relevant platforms and screen sizes.
16. Perform a production-readiness review.

Follow platform-specific best practices.

Do not apply web development assumptions to mobile applications.
Do not skip lifecycle, security, accessibility, or performance reviews.
```

## 10.4 Full-Stack Feature Development

**Recommended skills:**

- `end-to-end-feature-engineering`
- `end-to-end-web-engineering`

```text
Read the available engineering skills before making changes.

I want to implement a complete full-stack feature.

First:

1. Understand the existing frontend and backend architecture.
2. Identify the frontend framework and backend technology.
3. Understand the existing API contracts and database structure.
4. Analyze the requirements and identify ambiguities.
5. Select the relevant backend and web engineering skills.
6. Create a complete implementation plan.
7. Define the frontend components and state management.
8. Define backend APIs, business logic, and service boundaries.
9. Review database schema, indexes, and data integrity.
10. Define request/response contracts and validation.
11. Review authentication, authorization, and security.
12. Review error handling, loading states, and failure scenarios.
13. Implement backend and frontend changes.
14. Integrate the frontend with the backend.
15. Write unit, integration, and end-to-end tests.
16. Verify complete user flows.
17. Review performance, accessibility, and production readiness.

Ensure the frontend and backend implementations remain consistent.

Do not implement only the UI or only the API.
Verify the complete feature flow.
```

## 10.5 Complete Codebase Engineering Review

**Recommended skills:**

- `engineering-review`
- `architecture-review`
- `backend-code-review`
- `security-review`
- `performance-review`
- `test-review`

```text
Perform a comprehensive engineering review of this codebase.

Read and use the relevant installed engineering skills.

Review the following areas:

1. Overall architecture and project structure.
2. Code quality and maintainability.
3. SOLID principles and object-oriented design.
4. Design patterns and separation of concerns.
5. Duplicate code and unnecessary complexity.
6. API design and error handling.
7. Database design, indexes, queries, and transactions.
8. Security and authorization.
9. Performance and scalability.
10. Concurrency and race conditions.
11. Logging and observability.
12. Unit and integration test coverage.
13. Configuration and environment management.
14. Dependency management.
15. Deployment and production readiness.

For every finding, provide:

- Severity: Critical, High, Medium, or Low.
- Affected file and location.
- Evidence from the code.
- Why it is a problem.
- Potential business or technical impact.
- Recommended solution.

Use templates/REVIEW_REPORT.template.md.

Do not modify the codebase.

Do not report hypothetical issues as confirmed findings.
Distinguish verified issues from risks that require further validation.
```

## 10.6 Refactoring and Code Quality Improvement

**Recommended skill:** `refactoring`

```text
I want to improve the quality and maintainability of the existing code.

First:

1. Understand the existing implementation.
2. Identify code smells and unnecessary complexity.
3. Identify duplicate logic and tightly coupled components.
4. Review SOLID principles and design patterns.
5. Identify opportunities for better separation of concerns.
6. Review error handling and validation.
7. Review performance implications.
8. Prepare a refactoring plan.
9. Identify behavior that must remain unchanged.
10. Implement refactoring incrementally.
11. Add or update tests to protect existing behavior.
12. Run relevant tests.
13. Review the final implementation.

Important constraints:

- Preserve existing business behavior.
- Avoid unnecessary architectural changes.
- Do not introduce abstractions without a clear benefit.
- Avoid adding dependencies unless justified.
- Do not refactor unrelated modules.
- Verify that the refactored implementation behaves correctly.
```

## 10.7 Database and API Design Review

**Recommended skills:**

- `database-review`
- `api-design-review`
- `architecture-review`

```text
Review the database design and API contracts for this feature.

First understand the existing database and API conventions.

Database review:

1. Table and entity design.
2. Relationships and constraints.
3. Primary and foreign keys.
4. Index strategy.
5. Query efficiency.
6. Transaction boundaries.
7. Data consistency.
8. Concurrency and locking.
9. Migration and rollback strategy.
10. Data growth and scalability.

API review:

1. Resource naming and endpoint structure.
2. HTTP methods and status codes.
3. Request and response contracts.
4. Validation.
5. Authentication and authorization.
6. Error response consistency.
7. Pagination, sorting, and filtering.
8. Idempotency where required.
9. Versioning and backward compatibility.
10. Rate limiting and abuse prevention.

Identify problems and provide concrete recommendations.

Do not modify files unless explicitly requested.
```

## 10.8 Security Review

**Recommended skill:** `security-review`

```text
Perform a security review of this application or feature.

Inspect the implementation for:

1. Authentication and authorization weaknesses.
2. Broken access control.
3. Insecure API endpoints.
4. Input validation issues.
5. Injection vulnerabilities.
6. Sensitive data exposure.
7. Insecure secrets and configuration management.
8. Insecure file uploads and downloads.
9. Session and token handling.
10. Dependency vulnerabilities.
11. Logging of sensitive information.
12. Rate limiting and abuse protection.
13. Data encryption and secure storage.
14. CORS and browser security where applicable.
15. Security of third-party integrations.

For each finding, provide:

- Severity.
- Affected file or endpoint.
- Evidence.
- Attack scenario at a high level.
- Impact.
- Recommended remediation.
- Suggested verification test.

Do not expose secrets in the review report.

Do not claim that the application is secure based only on a limited code inspection.
```

## 10.9 Performance and Scalability Review

**Recommended skill:** `performance-review`

```text
Perform a performance and scalability review.

Understand the existing architecture before evaluating performance.

Review:

1. CPU and memory-intensive operations.
2. Database query efficiency.
3. Missing or inefficient indexes.
4. N+1 query problems.
5. Caching opportunities and cache invalidation.
6. Synchronous versus asynchronous processing.
7. Thread and connection pool configuration.
8. Concurrency and contention.
9. External API latency and timeout handling.
10. Retry and circuit breaker strategies.
11. Background jobs and message processing.
12. Large payloads and unnecessary data transfer.
13. Resource cleanup and memory leaks.
14. Horizontal scalability.
15. Observability and performance metrics.

Identify bottlenecks and recommend improvements.

Where possible, provide measurable validation methods.

Do not invent benchmark results or claim improvements
without actually measuring them.
```

## 10.10 Production Readiness Review

**Recommended workflow:** `workflows/production-readiness-review.md`

```text
Perform a complete production-readiness review.

Read and follow:

workflows/production-readiness-review.md

Use the relevant engineering skills.

Review:

1. Architecture and reliability.
2. Security and authorization.
3. Database migrations and data integrity.
4. API validation and error handling.
5. Performance and scalability.
6. Concurrency and failure handling.
7. Logging and monitoring.
8. Metrics and alerting.
9. Retry, timeout, and circuit breaker behavior.
10. Configuration and environment variables.
11. Secrets management.
12. Test coverage.
13. Deployment and rollback strategy.
14. Backward compatibility.
15. Operational documentation.

Classify findings as:

- Critical
- High
- Medium
- Low
- Informational

Provide a final production-readiness assessment.

Clearly identify blockers and unresolved risks.

Do not deploy or perform destructive operations.
Do not claim production readiness if critical checks remain unverified.
```

## 10.11 Visual Editor Development

**Recommended workflow:** `workflows/visual-editor-development.md`

```text
I want to develop or improve a visual editor.

Read and follow:

workflows/visual-editor-development.md

Select the relevant UI, architecture, rendering,
interaction, and performance skills.

First understand the existing editor architecture.

Review:

1. Canvas and rendering architecture.
2. Document and element data models.
3. Selection and multi-selection.
4. Drag, resize, rotate, and transform interactions.
5. Keyboard shortcuts.
6. Undo and redo history.
7. Layer and object management.
8. Zoom, pan, and viewport handling.
9. Snapping, alignment, and guides.
10. Text and image editing.
11. Asset loading and management.
12. Serialization and persistence.
13. Rendering performance.
14. Memory management.
15. Responsive behavior and accessibility.
16. Export and import functionality.

Prepare an implementation plan before making changes.

Implement the requested feature using the existing architecture.

Verify interaction correctness, rendering performance,
history behavior, and test coverage.
```

## 10.12 Project Profile Generation

**Recommended template:** `templates/PROJECT-PROFILE.template.md`

```text
Inspect this project and generate a PROJECT_PROFILE.md.

Read:

templates/PROJECT-PROFILE.template.md

Analyze the existing codebase and document:

1. Project overview.
2. Technology stack.
3. Architecture and module structure.
4. Application entry points.
5. Database and persistence.
6. API conventions.
7. Authentication and authorization.
8. State management.
9. Testing strategy.
10. Build and deployment process.
11. Coding conventions.
12. Important dependencies.
13. Known constraints and technical debt.

Only include facts verified from the repository.

Mark unknown or unverified information clearly.

Do not modify application source code.
```

## 10.13 Recommended Default Prompt

Use this when you are unsure which engineering skills are needed.

```text
Before making any changes, read the available engineering skills
and understand the existing project.

I will provide a feature requirement or implementation task.

Your responsibility is to complete the task using
production-quality engineering practices.

Follow this process:

PHASE 1 — UNDERSTAND

1. Inspect the project structure.
2. Understand the existing architecture.
3. Identify technology stack and conventions.
4. Analyze the requirements.
5. Identify missing information and assumptions.

PHASE 2 — SELECT SKILLS

1. Identify the master engineering skill.
2. Select relevant specialized engineering skills.
3. Read the applicable workflow.
4. Read relevant templates.

PHASE 3 — PLAN

1. Define the proposed architecture.
2. Identify impacted modules and files.
3. Define database and API changes.
4. Identify security and performance concerns.
5. Define the implementation and test strategy.
6. Prepare the feature plan.

PHASE 4 — REVIEW DESIGN

Review:

- Architecture.
- SOLID principles.
- Design patterns.
- Database design.
- API contracts.
- Security.
- Data structures and algorithms.
- Concurrency.
- Performance.
- Error handling.
- Test coverage.

PHASE 5 — IMPLEMENT

1. Follow the approved plan.
2. Follow existing project conventions.
3. Write maintainable and readable code.
4. Avoid unnecessary abstractions and dependencies.
5. Handle edge cases and failure scenarios.
6. Update documentation where needed.

PHASE 6 — VERIFY

1. Run relevant tests.
2. Add missing tests.
3. Review error handling.
4. Review security.
5. Review performance.
6. Review backward compatibility.
7. Verify the complete user or business flow.

PHASE 7 — FINAL REVIEW

Perform a production-readiness review.

Provide:

1. Summary of changes.
2. Architecture decisions.
3. Files created or modified.
4. Tests executed and actual results.
5. Review findings.
6. Remaining risks.
7. Deployment considerations.
8. Production-readiness assessment.

IMPORTANT:

- Never skip planning or review.
- Never invent project details.
- Never claim tests passed without running them.
- Never hide unresolved issues.
- Do not modify unrelated files.
- Do not perform destructive operations or production deployments
  without explicit permission.

Use the relevant installed engineering skills throughout the task.
```

---

# 11. How to Use These Prompts

These prompts are compatible with both Cursor Agent and Claude Code.

### Recommended process

1. Open your project in Cursor or Claude Code.
2. Confirm that the required skills are discoverable.
3. Copy the relevant prompt.
4. Replace the feature description with your actual requirement.
5. Let the agent inspect the project.
6. Review the implementation plan.
7. Allow implementation to proceed according to the requested scope.
8. Review the final report and test results.

### Example: A real backend feature

Suppose you want to implement a wallet system using Java and Spring Boot.

You can start with:

```text
Use the end-to-end-feature-engineering master skill.

I want to implement a wallet system.

Requirements:

1. Users can create a wallet.
2. Users can add money.
3. Users can transfer money.
4. Users can view transaction history.
5. Every transaction must be consistent.
6. Duplicate requests must not create duplicate transactions.
7. Concurrent transactions must not cause incorrect balances.

Understand the existing project architecture.

Create an implementation plan covering:

- Database schema.
- Wallet and transaction entities.
- API contracts.
- Transaction boundaries.
- Concurrency control.
- Idempotency.
- Security.
- Error handling.
- Testing.
- Scalability.

Select the required engineering skills.

Do not start implementation until the plan is complete.
```

This lets the agent apply backend architecture, Java/Spring, database, API, security, concurrency, and testing skills together.

---

# 12. Updating the Skills Repository

Whenever you add or modify skills, workflows, templates, or agent instructions, push the changes to GitHub.

From the repository root:

```bash
git status
git add .
git commit -m "Update AI engineering skills"
git push
```

For a new machine:

```bash
git clone https://github.com/YOUR_USERNAME/ai-engineering-skills.git

cd ai-engineering-skills

chmod +x scripts/install-global.sh

./scripts/install-global.sh all
```

Replace `YOUR_USERNAME` with your GitHub username.

### Recommended update routine

1. Make changes to the skills repository.
2. Validate the changed Markdown files.
3. Test the skills with Cursor or Claude Code.
4. Commit the changes.
5. Push to GitHub.
6. Pull the latest changes on other machines.
7. Run the installer again if new skills were added.

---

# 13. Troubleshooting

## Problem 1: Cursor cannot find skills

Verify:

```bash
ls -la ~/.cursor/skills
```

Check:

```bash
cat ~/.cursor/skills/end-to-end-feature-engineering/SKILL.md
```

Then restart Cursor and verify its supported skills configuration.

## Problem 2: Claude Code cannot find skills

Verify:

```bash
ls -la ~/.claude/skills
```

Check:

```bash
cat ~/.claude/skills/end-to-end-feature-engineering/SKILL.md
```

Restart Claude Code and verify skill discovery.

## Problem 3: Symbolic link is broken

Check:

```bash
ls -la ~/.cursor/skills/end-to-end-feature-engineering
```

Check the original repository directory:

```bash
ls -la .agents/skills/end-to-end-feature-engineering
```

If the original repository has moved, rerun the installer from the correct repository location.

## Problem 4: A workflow cannot be found

Remember that the global installer installs skills, not workflows.

Provide the workflow's actual path to the agent, or open the skills repository so that the agent can access it.

For example:

```text
Read the workflow at:

/absolute/path/to/ai-engineering-skills/workflows/backend-feature-development.md
```

## Problem 5: The agent ignores a skill

Try explicitly instructing it:

```text
Read the following skill before continuing:

/absolute/path/to/ai-engineering-skills/.agents/skills/end-to-end-feature-engineering/SKILL.md

Follow its instructions throughout this task.

Do not proceed until you have inspected the skill.
```

Also verify that the skill's description and frontmatter are valid for the agent you are using.

## Problem 6: New skills are not available after updating GitHub

On the machine where you use the skills:

```bash
cd /path/to/ai-engineering-skills

git pull origin main

./scripts/install-global.sh all
```

Restart your AI coding agent if necessary.

---

# 14. Best Practices

Follow these recommendations to get consistent results.

### 1. Use master skills for complete features

Prefer:

```text
end-to-end-feature-engineering
```

instead of manually listing every backend skill for a normal backend feature.

### 2. Use specialized skills for focused reviews

For example:

```text
Review this implementation using:

- java-spring-review
- database-review
- security-review
- performance-review
```

### 3. Always understand the existing codebase

Do not allow the agent to start implementing a large feature without inspecting the current architecture.

### 4. Plan before implementation

For substantial changes, ask the agent to create a feature plan first.

### 5. Keep project context updated

Maintain a project-specific `PROJECT_PROFILE.md` so agents can understand your architecture and engineering conventions.

### 6. Require evidence for verification

Ask the agent to report actual test commands and results. A code inspection is not equivalent to running tests.

### 7. Avoid unnecessary changes

The agent should modify only files relevant to the requested task.

### 8. Perform production-readiness reviews

A feature is not complete merely because its main functionality works.

Security, performance, failure handling, observability, testing, and deployment considerations matter too.

---

# 15. Recommended Daily Usage

| Task | Recommended skill or workflow |
|---|---|
| New backend feature | `end-to-end-feature-engineering` |
| New Spring Boot API | `end-to-end-feature-engineering` + `java-spring-review` |
| Database optimization | `database-review` |
| API design | `api-design-review` |
| Security assessment | `security-review` |
| Backend performance | `performance-review` |
| New React feature | `end-to-end-web-engineering` |
| UI implementation | `ui-implementation` |
| React performance | `react-performance` |
| Flutter feature | `end-to-end-mobile-engineering` |
| React Native feature | `end-to-end-mobile-engineering` |
| Full-stack development | `full-stack-feature-development.md` |
| Desktop application | `desktop-feature-development.md` |
| Visual editor | `visual-editor-development.md` |
| Complete code review | `engineering-review` |
| Production readiness | `production-readiness-review.md` |

---

# 16. Final Recommendation

Use this repository as your central engineering standards library.

The recommended approach is:

```text
Your Requirement
       |
       v
Understand Existing Project
       |
       v
Select Master Engineering Skill
       |
       v
Select Relevant Specialized Skills
       |
       v
Read Applicable Workflow
       |
       v
Create Feature Plan
       |
       v
Review Architecture and Design
       |
       v
Implement Feature
       |
       v
Run Tests and Verify
       |
       v
Perform Engineering Review
       |
       v
Production Readiness Review
       |
       v
Final Implementation Report
```

**The most important principle:**

Do not use AI coding agents only to generate code. Use them to follow a complete engineering process: understand, analyze, plan, design, implement, test, review, and verify.

