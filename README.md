# AI Engineering Skills System

A reusable engineering skills library designed to help AI coding agents build, review, test, and maintain production-quality software.

The repository provides specialized engineering skills for backend, frontend, mobile, desktop, visual editors, UI/UX, system architecture, security, testing, and code quality.

It is designed to work with AI coding agents such as Cursor and Claude Code, along with other agents that support the Agent Skills convention.

---

## 1. What is this repository?

This repository contains reusable engineering instructions that AI coding agents can apply when performing software engineering tasks.

Instead of asking an AI agent to implement everything using generic instructions, you can provide specialized engineering skills.

For example:

- Backend development → Backend Engineering Skills
- React development → React Engineering Skills
- Flutter development → Flutter Engineering Skills
- Visual editor development → Visual Editor Engineering Skills
- Code review → Backend or UI Code Review Skills
- Security review → Security Review Skills

Each skill is maintained independently and can be combined with other skills.

## 2. Repository Structure

```text
ai-engineering-skills/
│
├── .agents/
│   └── skills/
│       ├── engineering-review/
│       ├── architecture-review/
│       ├── java-spring-review/
│       ├── backend-code-review/
│       ├── database-review/
│       ├── api-design-review/
│       ├── ui-architecture/
│       ├── ui-component-engineering/
│       ├── ui-testing/
│       ├── ui-security-review/
│       ├── ui-code-review/
│       ├── visual-editor-engineering/
│       ├── visual-regression-testing/
│       ├── flutter-architecture/
│       ├── react-native-architecture/
│       ├── react-architecture/
│       ├── electron-architecture/
│       └── tauri-architecture/
│
├── scripts/
│   ├── install-global.sh
│   ├── validate-skills.sh
│   ├── uninstall-global.sh
│   └── bootstrap.sh
│
├── .github/
│   └── workflows/
│       └── validate-skills.yml
│
├── AGENTS.md
├── CLAUDE.md
├── CURSOR_GLOBAL_RULES.md
├── PROJECT_PROFILE.md
├── CHANGELOG.md
└── README.md
```

The directory listing above illustrates the structure; the actual repository may contain additional skills.

---

## 3. Prerequisites

- macOS or Linux.
- Git.
- Bash 4 or newer for the supplied installer.
- A compatible AI coding agent.
- Access to the repository.

On macOS, install a newer Bash if needed:

```bash
brew install bash
```

Clone the repository:

```bash
git clone https://github.com/OWNER/ai-engineering-skills.git

cd ai-engineering-skills
```

Replace `OWNER` with the GitHub username or organization.

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

---

## 4. Global Installation

Use `install-global.sh` to install skills globally.

Global installation creates symbolic links to the repository's skill folders. This allows updates in the repository to be reflected in the linked installation.

### Install all skills

```bash
./scripts/install-global.sh all
```

### Install a specific engineering category

| Category | Command |
|---|---|
| All skills | `./scripts/install-global.sh all` |
| Backend | `./scripts/install-global.sh backend` |
| Frontend | `./scripts/install-global.sh frontend` |
| Mobile | `./scripts/install-global.sh mobile` |
| Desktop | `./scripts/install-global.sh desktop` |
| Visual Editor | `./scripts/install-global.sh visual-editor` |
| Code Quality | `./scripts/install-global.sh quality` |

### Install an individual skill

```bash
./scripts/install-global.sh skill java-spring-review
```

Other examples:

```bash
./scripts/install-global.sh skill backend-code-review

./scripts/install-global.sh skill ui-testing

./scripts/install-global.sh skill visual-editor-engineering

./scripts/install-global.sh skill flutter-architecture

./scripts/install-global.sh skill react-architecture
```

### Display available commands

```bash
./scripts/install-global.sh help
```

---

## 5. Where Are Skills Installed?

The global installer targets these locations:

| AI Agent | Global Skill Directory |
|---|---|
| General compatible agents | `~/.agents/skills/` |
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.cursor/skills/` |

The installer preserves existing directories and conflicting links rather than overwriting them.

**Note:** Agent-specific skill discovery varies. Verify the current installation and configuration requirements of your chosen agent. Cursor Cloud Agents may also require skill synchronization to be enabled.

---

## 6. How to Use Skills with AI Agents

Installing a skill makes its instructions available to an agent. It does not guarantee that the agent will automatically invoke every skill.

You should explicitly request the relevant skill or use the agent's supported skill invocation mechanism.

### Example 1: Backend Development

Prompt:

```text
Use the following skills:

- java-spring-review
- architecture-review
- database-review
- api-design-review

Implement a new payment history API using Java and Spring Boot.

Requirements:
1. Follow existing project architecture.
2. Use appropriate DTOs.
3. Implement pagination.
4. Add validation and error handling.
5. Consider database indexes.
6. Add unit and integration tests.

Read and apply the relevant SKILL.md instructions before implementation.
```

### Example 2: React Frontend Development

```text
Use these skills:

- react-architecture
- react-component-engineering
- react-state-management
- react-performance
- react-accessibility

Build a responsive dashboard using React.

Follow the existing design system and project conventions.

Apply component separation, appropriate state management,
accessibility, and performance best practices.
```

### Example 3: Flutter Mobile Application

```text
Use these skills:

- flutter-architecture
- flutter-widget-engineering
- flutter-state-management
- flutter-animation-performance
- mobile-performance
- mobile-platform-integration

Implement a production-ready mobile screen.

Follow Flutter architecture conventions and keep
business logic separate from UI presentation.
```

### Example 4: Visual Editor Application

```text
Use these skills:

- visual-editor-engineering
- ui-architecture
- ui-component-engineering
- rendering-performance
- ui-testing
- visual-regression-testing

Implement a template-based visual editor.

The editor must support:

1. Image and text elements.
2. Drag and drop.
3. Resize and rotation.
4. Layer management.
5. Undo and redo.
6. Zoom and pan.
7. Save and restore projects.
8. Preview and export.

Pay attention to coordinate transformations,
rendering performance, and export consistency.
```

### Example 5: Backend Code Review

```text
Use these skills:

- backend-code-review
- architecture-review
- database-review
- security-review
- performance-review
- test-review

Review the current pull request.

Identify actual bugs, security risks, concurrency problems,
database issues, and missing test cases.

For every finding provide:
- Severity.
- File and line number.
- Problem.
- Impact.
- Recommended fix.

Do not modify code unless explicitly requested.
```

### Example 6: UI Security Review

```text
Use these skills:

- ui-security-review
- ui-code-review
- security-review

Perform a security review of the frontend.

Inspect authentication, authorization assumptions,
XSS, unsafe HTML rendering, token storage,
API communication, file uploads, and sensitive data exposure.

Report actionable findings with severity and remediation.
```

---

## 7. Combining Multiple Skills

Skills are designed to be composable.

A single task may require multiple engineering disciplines.

### Recommended combinations

| Task | Skills to combine |
|---|---|
| Full-stack feature | Backend + Frontend + API Design + Testing |
| Payment integration | Backend + Database + Security + API Design |
| React application | React Architecture + Components + State Management |
| Flutter application | Flutter Architecture + Widgets + State Management |
| React Native application | RN Architecture + Navigation + Performance |
| Desktop application | Electron/Tauri Architecture + Desktop Security |
| Visual editor | Visual Editor + Rendering Performance + UI Testing |
| UI code review | UI Code Review + UI Security Review + UI Testing |
| Backend review | Backend Code Review + Database Review + Security Review |
| Production readiness | Architecture Review + Security + Performance + Testing |

### Full-stack feature example

```text
Use the following skills together:

Backend:
- architecture-review
- java-spring-review
- api-design-review
- database-review

Frontend:
- react-architecture
- react-component-engineering
- react-state-management
- api-ui-integration

Quality:
- ui-testing
- backend-code-review
- ui-code-review

Task:
Implement an employee expense management feature.

Work in the following order:

1. Understand the requirements.
2. Design the API and database changes.
3. Implement backend functionality.
4. Implement frontend functionality.
5. Integrate APIs.
6. Add tests.
7. Review security and error handling.
8. Perform a final engineering review.

Apply each skill to its relevant responsibility.
Do not blindly mix unrelated recommendations.
```

---

## 8. Project-Level Usage

Global installation is useful when you want skills available across multiple projects.

For project-specific instructions, you can also keep the skills repository in your project and reference its skill files.

Example:

```text
my-project/
├── .agents/
│   └── skills/
├── src/
├── AGENTS.md
└── README.md
```

Project-level skills can be version-controlled alongside application code.

Use global installation for reusable engineering knowledge and project-level instructions for project-specific architecture, technology choices, and conventions.

---

## 9. Validate Skills

Run:

```bash
./scripts/validate-skills.sh
```

The validator checks the skill definitions and their required metadata.

You should run validation before committing changes.

---

## 10. Uninstall Global Skills

Run:

```bash
./scripts/uninstall-global.sh
```

The uninstaller should remove only symlinks pointing to this repository, preserving unrelated user-created skills.

---

## 11. Bootstrap Installation

If the repository contains a configured bootstrap script, use:

```bash
./scripts/bootstrap.sh
```

This should validate the repository and then invoke the global installer.

To select a category, if supported by your bootstrap implementation:

```bash
./scripts/bootstrap.sh backend
```

---

## 12. How to Add a New Skill

Create a new folder under:

```text
.agents/skills/
```

Example:

```text
.agents/skills/my-new-skill/
└── SKILL.md
```

Every skill should contain:

```markdown
---
name: my-new-skill
description: Explain what this skill does and when it should be used.
---

# My New Skill

## Purpose

Explain the purpose.

## When to Use

Describe relevant scenarios.

## Core Principles

Describe engineering principles.

## Workflow

Explain the recommended workflow.

## Standards

Define quality expectations.

## Common Anti-Patterns

Describe what should be avoided.

## Completion Checklist

- [ ] Requirement completed.
- [ ] Tests completed.

## Expected Output

Describe the expected agent output.

## Related Skills

List related skills.
```

Use lowercase kebab-case folder names and keep the frontmatter `name` identical to the folder name.

After adding the skill:

```bash
./scripts/validate-skills.sh

./scripts/install-global.sh skill my-new-skill
```

---

## 13. Engineering Principles

All skills should encourage:

- SOLID principles.
- KISS and YAGNI.
- Clean architecture where appropriate.
- Separation of concerns.
- Secure coding.
- Maintainable implementations.
- Testable design.
- Performance based on evidence.
- Clear documentation.
- Production readiness.

The goal is not to introduce unnecessary complexity. The goal is to help AI agents make sound engineering decisions.

---

## 14. Contribution Guidelines

Before submitting a new skill:

1. Follow the existing skill structure.
2. Use clear, actionable instructions.
3. Avoid technology-specific assumptions unless relevant.
4. Include practical workflows.
5. Include anti-patterns.
6. Include a completion checklist.
7. Identify related skills.
8. Run the validation script.
9. Update the changelog.

Contributions should make the skill library more useful, accurate, and reusable.

---

## 15. Important Notes

- Skills are engineering instructions, not autonomous agents.
- Installing skills does not guarantee automatic invocation.
- Explicitly request skills when the agent does not discover them.
- Combine only skills relevant to the task.
- Follow the actual project's technology stack and conventions.
- Review generated code before merging or deploying.
- Never treat a skill checklist as proof that an implementation is secure or production-ready.

---

## 16. Roadmap

Potential future improvements:

- More specialized engineering skills.
- Automated skill dependency resolution.
- Skill combination profiles.
- Versioned skill releases.
- Installation verification.
- Cross-agent compatibility testing.
- More comprehensive skill validation.
- Automated quality scoring.

---

**AI Engineering Skills System**

*Reusable engineering knowledge for AI-powered software development.*
