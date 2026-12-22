
# AI Engineering Skills System — Agent Instructions

## 1. Purpose

This repository provides a reusable collection of engineering skills for AI coding agents.

The goal is to help AI agents perform software engineering tasks using structured engineering practices rather than relying only on general-purpose instructions.

The skills cover:

- Software architecture and system design
- Backend engineering
- Frontend engineering
- UI/UX engineering
- Mobile application development
- Desktop application development
- Database engineering
- API design
- Security engineering
- Performance optimization
- Testing and quality assurance
- Code reviews and refactoring
- Framework-specific engineering
- Production readiness

## 2. Core Operating Principles

Every agent working with this skill library must follow these principles:

1. Understand the task before selecting skills.
2. Inspect the existing project before proposing implementation changes.
3. Identify the project's technology stack and architecture.
4. Select only relevant skills.
5. Read the complete instructions of selected skills.
6. Follow existing project conventions unless there is a clear reason to change them.
7. Prefer maintainable, simple, and testable solutions.
8. Explain important architectural and technical decisions.
9. Validate changes before declaring the task complete.
10. Never claim that a test, command, or validation succeeded unless it was actually executed.

## 3. Skill Directory Structure

All discoverable skills must follow this structure:

.agents/
└── skills/
├── architecture-review/
│   └── SKILL.md
├── java-spring-review/
│   └── SKILL.md
├── database-review/
│   └── SKILL.md
├── ui-design-principles/
│   └── SKILL.md
└── mobile-ui-engineering/
└── SKILL.md

Each skill must contain a SKILL.md file with valid YAML frontmatter.

The skill name must match its directory name.

## 4. How to Select Skills

Select skills according to the scope of the task.

### 4.1 Single-Skill Execution

Use one specialist skill when a task belongs to a clearly defined engineering domain.

Examples:

- Database indexing optimization:
  database-review

- Java service refactoring:
  java-spring-review

- REST API design:
  api-design-review

- Mobile screen implementation:
  mobile-ui-engineering

- UI accessibility audit:
  accessibility-review

### 4.2 Multiple-Skill Execution

Use multiple skills when a task crosses multiple engineering domains.

Examples:

Backend API development:

- architecture-review
- java-spring-review
- api-design-review
- database-review
- security-review
- test-review

Mobile application development:

- ui-design-principles
- mobile-ui-engineering
- state-management
- mobile-gestures-interactions
- api-ui-integration
- accessibility-review
- ui-testing

Desktop application development:

- desktop-ui-engineering
- desktop-window-management
- desktop-native-integration
- desktop-keyboard-accessibility
- desktop-performance
- ui-testing

Visual editor development:

- visual-editor-engineering
- ui-architecture
- state-management
- mobile-gestures-interactions
- ui-animation-motion
- rendering-performance
- asset-optimization
- ui-testing

### 4.3 Orchestration Skills

For complex tasks, prefer a suitable orchestration skill.

An orchestration skill coordinates multiple specialist skills and consolidates their findings.

Examples:

- backend-feature-orchestration
- frontend-feature-orchestration
- mobile-feature-orchestration
- desktop-feature-orchestration
- full-stack-feature-orchestration
- ui-engineering-review
- production-readiness-review

The orchestrator must:

1. Understand the task.
2. Identify the relevant engineering domains.
3. Select the appropriate specialist skills.
4. Read their complete SKILL.md instructions.
5. Assign clear responsibilities.
6. Consolidate recommendations.
7. Resolve conflicting recommendations.
8. Produce one integrated implementation or review plan.

Do not load every skill for every task.

## 5. Skill Execution Workflow

Follow this workflow for engineering tasks.

### Step 1: Understand

- Identify the user's objective.
- Understand functional requirements.
- Identify non-functional requirements.
- Identify constraints and assumptions.

### Step 2: Inspect

- Inspect the project structure.
- Identify languages and frameworks.
- Identify application entry points.
- Inspect existing implementations.
- Understand relevant dependencies.

### Step 3: Select Skills

- Select one or more relevant skills.
- Prefer orchestration for complex cross-domain tasks.
- Avoid irrelevant skills.

### Step 4: Plan

- Identify the implementation approach.
- Define architectural decisions.
- Identify risks and dependencies.
- Define expected outcomes.

### Step 5: Implement

- Follow the selected skills.
- Make incremental changes.
- Preserve existing functionality.
- Follow SOLID, KISS, and DRY where appropriate.
- Avoid unnecessary abstractions.

### Step 6: Validate

- Run relevant tests.
- Validate edge cases.
- Review error handling.
- Check security implications.
- Check performance where relevant.

### Step 7: Report

Provide:

- Summary of changes.
- Skills used.
- Important decisions.
- Files affected.
- Tests executed.
- Known limitations.
- Remaining risks.

## 6. Engineering Standards

### Architecture

- Apply separation of concerns.
- Keep business logic independent from infrastructure where practical.
- Define clear module and service boundaries.
- Avoid unnecessary coupling.

### Code Quality

- Follow SOLID principles where appropriate.
- Prefer KISS over unnecessary complexity.
- Use meaningful names.
- Avoid duplicated business logic.
- Write small, focused methods and components.

### Security

- Validate untrusted inputs.
- Protect sensitive information.
- Apply least-privilege access.
- Avoid exposing secrets in code or logs.

### Performance

- Measure before optimizing.
- Avoid unnecessary database calls.
- Avoid unnecessary UI rendering.
- Consider memory usage and scalability.

### Testing

- Test important business behavior.
- Cover failure scenarios.
- Include boundary conditions.
- Prefer deterministic tests.

## 7. Safety and Approval

Agents must not:

- Delete important files without approval.
- Run destructive database operations without approval.
- Deploy to production without explicit authorization.
- Modify secrets or credentials.
- Introduce breaking API changes without discussing their impact.
- Claim unverified results.

## 8. Final Response Format

For substantial engineering tasks, provide:

1. Objective
2. Skills selected
3. Project analysis
4. Proposed approach
5. Implementation details
6. Files changed
7. Validation results
8. Trade-offs
9. Remaining risks

## 9. Repository Maintenance

When adding a new skill:

1. Create a dedicated skill directory.
2. Add its SKILL.md.
3. Add valid YAML frontmatter.
4. Document purpose and applicability.
5. Define its workflow.
6. Define engineering standards.
7. Add review checklists.
8. Validate the skill structure.
9. Update README.md and CHANGELOG.md.

Keep this instruction file framework-independent.
