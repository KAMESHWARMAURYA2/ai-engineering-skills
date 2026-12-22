
# Engineering Skills

This directory contains reusable engineering skills for AI coding agents.

Each skill provides focused engineering knowledge, principles, workflows, implementation standards, and review checklists for a specific engineering responsibility.

## Directory Structure

```text
.agents/
└── skills/
    ├── README.md
    ├── skill-template/
    │   └── SKILL.md
    ├── java-spring-review/
    │   └── SKILL.md
    ├── database-review/
    │   └── SKILL.md
    └── ...
```

Every skill must be placed directly under `skills/`.

## What Is a Skill?

A skill is a reusable set of instructions that helps an AI agent perform a particular engineering task consistently.

A skill is not:
- An independent AI agent.
- A background process.
- A replacement for project documentation.
- A guarantee that the coding agent will automatically execute its instructions.

The coding agent must discover, read, and apply the relevant `SKILL.md`.

## How to Select Skills

Before starting a task, the coding agent should:

1. Understand the user's requested outcome.
2. Identify the engineering areas involved.
3. Find relevant skills in this directory.
4. Read the selected skill instructions.
5. Apply their workflows and standards.
6. Validate the implementation against their review checklists.

Prefer the smallest set of skills that fully covers the task.

## Using One Skill

Use one skill when the task has a focused engineering responsibility.

Examples:

| Task | Skill |
|---|---|
| Review a Java service | `java-spring-review` |
| Review SQL queries and indexes | `database-review` |
| Review REST endpoints | `api-design-review` |
| Evaluate application security | `security-review` |
| Refactor existing code | `refactoring` |

Example prompt:

> Read and apply the java-spring-review skill. Review the existing service and identify design, maintainability, error-handling, and performance issues. Do not modify code until you present the findings.

## Combining Multiple Skills

Use multiple skills when a task crosses engineering boundaries.

The agent should:
- Identify dependencies between the skills.
- Read all selected skills before implementation.
- Resolve conflicting recommendations using project requirements and engineering trade-offs.
- Avoid repeating the same review.
- Produce one consolidated implementation and review.

Example: Building a payment API

```text
api-design-review
        +
java-spring-review
        +
database-review
        +
security-review
        +
test-review
        =
Payment API engineering workflow
```

Example prompt:

> Implement a payment API. Read and apply the api-design-review, java-spring-review, database-review, security-review, and test-review skills. First inspect the existing architecture. Then propose the implementation plan, implement it, and validate the result.

## Skill Selection Principles

- Do not load every skill for every task.
- Prefer task-specific skills.
- Combine skills when multiple engineering disciplines are involved.
- Use orchestration skills for larger end-to-end features.
- Follow existing project architecture and conventions.
- Ask for clarification when a critical requirement is missing.
- Never claim that a skill was applied unless its instructions were actually read and used.

## Creating a New Skill

1. Create a directory using a lowercase kebab-case name.
2. Add a `SKILL.md` file.
3. Follow the structure in `skill-template/SKILL.md`.
4. Include practical workflows and engineering standards.
5. Add clear anti-patterns and review checklists.
6. Keep instructions actionable, specific, and technology-aware.
7. Update the main repository README and skill catalog when the skill is added.

## Naming Convention

Use lowercase kebab-case.

Good:
- `java-spring-review`
- `mobile-ui-engineering`
- `flutter-architecture`
- `database-review`

Avoid:
- `JavaSkill`
- `Mobile Skill`
- `review1`

## Quality Expectations

Every skill should:
- Have a clearly defined purpose.
- Explain when it should be used.
- Provide a repeatable engineering workflow.
- Explain important design decisions and trade-offs.
- Include practical implementation guidance.
- Identify common anti-patterns.
- Include a review checklist.
- Define the expected output.

Skills should be framework-aware where necessary, but should not unnecessarily duplicate general engineering principles.
