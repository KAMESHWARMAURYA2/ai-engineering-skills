
# Claude Code Instructions

## 1. Purpose

This repository contains reusable engineering skills for AI-assisted software development.

Claude Code should use these skills as structured engineering guidance when analyzing, designing, implementing, testing, or reviewing software.

## 2. Primary Instruction Source

Follow these files in order:

1. AGENTS.md — shared engineering instructions.
2. PROJECT_PROFILE.md — project-specific technology and architecture context.
3. Relevant skill files under .agents/skills/.
4. Task-specific requirements supplied by the user.

If instructions conflict, respect higher-priority system and developer instructions, then resolve repository-level conflicts using the most specific applicable project instruction.

## 3. Skill Discovery

Skills are located at:

.agents/skills/<skill-name>/SKILL.md

Before performing a substantial engineering task:

1. Understand the task.
2. Inspect the repository.
3. Identify the relevant engineering domains.
4. Read the appropriate skill files.
5. Apply their guidance.

Do not assume a skill has been applied merely because its name appears in a prompt.

## 4. Skill Selection

Use a single skill for focused tasks.

Use multiple skills for cross-domain tasks.

Examples:

### Backend Development

- architecture-review
- java-spring-review
- api-design-review
- database-review
- security-review
- test-review

### Frontend Development

- ui-design-principles
- ui-architecture
- ui-component-engineering
- state-management
- responsive-adaptive-design
- accessibility-review
- ui-testing

### Mobile Development

- mobile-ui-engineering
- mobile-gestures-interactions
- mobile-lifecycle-permissions
- mobile-performance
- api-ui-integration
- ui-testing

### Desktop Development

- desktop-ui-engineering
- desktop-window-management
- desktop-native-integration
- desktop-performance
- desktop-security

### Full-Stack Development

- architecture-review
- ui-architecture
- api-design-review
- java-spring-review
- database-review
- security-review
- test-review

## 5. Orchestration

For complex engineering tasks, use the relevant orchestration skill.

Examples:

- backend-feature-orchestration
- frontend-feature-orchestration
- mobile-feature-orchestration
- desktop-feature-orchestration
- full-stack-feature-orchestration
- production-readiness-review

The orchestrator should coordinate specialist skills and produce one consolidated result.

Avoid loading the complete skill library into context.

## 6. Implementation Rules

- Inspect existing code before editing.
- Follow the project's existing conventions.
- Prefer incremental changes.
- Keep changes focused on the requested task.
- Apply SOLID and KISS appropriately.
- Avoid unnecessary dependencies.
- Explain important trade-offs.
- Preserve existing behavior unless a change is requested.
- Add or update tests when behavior changes.

## 7. Testing and Validation

Before reporting completion:

- Run relevant tests where possible.
- Check compilation and build results.
- Review edge cases.
- Inspect error handling.
- Check security implications.
- Report tests that could not be executed.

Never report a test as successful unless it was actually executed and passed.

## 8. User Approval

Ask before:

- Destructive file or data operations.
- Production deployments.
- Database migrations that can cause data loss.
- Breaking API changes.
- Significant architectural changes outside the requested scope.

## 9. Final Response

For substantial tasks, summarize:

- What was implemented.
- Which skills were used.
- Important technical decisions.
- Files changed.
- Validation performed.
- Remaining risks or limitations.
