
---
name: skill-template
description: A reusable template for creating consistent, actionable engineering skills for AI coding agents.
---

# Skill: Skill Template

## 1. Purpose

Explain what this skill helps the AI coding agent accomplish.

Clearly define:
- The engineering responsibility.
- The problems this skill addresses.
- The expected engineering outcome.

## 2. When to Use This Skill

Describe the situations in which this skill should be activated.

Examples:
- When implementing a new feature.
- When reviewing existing code.
- When debugging a specific problem.
- When improving architecture or maintainability.
- When preparing code for production.

Also explain when this skill should NOT be used.

## 3. Scope and Responsibilities

Define what this skill owns.

Include:
- Responsibilities covered.
- Responsibilities outside its scope.
- Related skills that may be needed.
- Dependencies on other engineering disciplines.

## 4. Engineering Principles

Explain the principles that should guide decisions.

For each principle, describe:
- What it means.
- Why it matters.
- When to apply it.
- Relevant trade-offs.

Avoid listing principles without explaining their practical impact.

## 5. Engineering Workflow

Define a repeatable, step-by-step workflow.

### Step 1: Understand the Requirement

- Identify the actual problem.
- Understand functional and non-functional requirements.
- Identify assumptions and constraints.

### Step 2: Inspect Existing Implementation

- Understand the existing architecture.
- Inspect relevant files and dependencies.
- Identify existing conventions.
- Avoid unnecessary changes.

### Step 3: Plan the Solution

- Identify possible approaches.
- Evaluate trade-offs.
- Select an appropriate design.
- Identify risks and dependencies.

### Step 4: Implement

- Follow the existing project conventions.
- Keep the solution simple and maintainable.
- Handle errors and edge cases.
- Avoid unrelated modifications.

### Step 5: Validate

- Run relevant tests.
- Review correctness and maintainability.
- Check performance and security where applicable.
- Verify the acceptance criteria.

### Step 6: Report

Summarize the implementation, decisions, validation, and remaining risks.

## 6. Engineering Standards

Define the standards that implementations must follow.

Include relevant areas such as:
- Code quality.
- Naming conventions.
- Architecture.
- Error handling.
- Logging and observability.
- Performance.
- Security.
- Testing.
- Documentation.

Only include standards relevant to this skill.

## 7. Decision Making and Trade-offs

Explain how the agent should evaluate alternatives.

For important decisions, consider:
- Simplicity.
- Maintainability.
- Scalability.
- Performance.
- Reliability.
- Security.
- Development complexity.
- Operational cost.

Do not introduce complex solutions without a clear requirement.

## 8. Anti-Patterns

List common mistakes that must be avoided.

For every important anti-pattern, explain:
- What the mistake looks like.
- Why it is problematic.
- What the preferred approach is.

## 9. Review Checklist

Before completing the task, verify:

- [ ] Requirements are satisfied.
- [ ] Existing project conventions are respected.
- [ ] Implementation is correct.
- [ ] Edge cases are handled.
- [ ] Error handling is appropriate.
- [ ] Security requirements are considered.
- [ ] Performance implications are understood.
- [ ] Tests are added or updated.
- [ ] No unrelated changes are introduced.
- [ ] Documentation is updated where necessary.

Customize this checklist for the specific skill.

## 10. Expected Output

Define what the AI agent should provide after applying this skill.

A typical response includes:

1. Understanding of the task.
2. Existing implementation analysis.
3. Proposed approach.
4. Important engineering decisions and trade-offs.
5. Implementation summary.
6. Files changed.
7. Tests and validation results.
8. Risks or limitations.
9. Recommended next steps.

## 11. Related Skills

List other skills that may complement this skill.

Examples:

- `architecture-review`
- `security-review`
- `test-review`

Only reference skills that actually exist in the repository.

## 12. Skill Maintenance

When updating this skill:

- Keep instructions practical and current.
- Avoid duplicating other skills.
- Preserve the standard structure.
- Add examples when they improve clarity.
- Update related documentation when necessary.
