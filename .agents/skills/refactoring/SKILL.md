
---
name: refactoring
description: Improve existing code structure, readability, modularity, and maintainability while preserving externally observable behavior.
---

# Skill: Code Refactoring

## 1. Purpose

Help the AI agent improve the internal structure of existing software without unintentionally changing its externally observable behavior.

Refactoring should reduce complexity, improve readability, clarify responsibilities, and make future changes safer.

The goal is not to rewrite everything or introduce new architecture without justification.

## 2. When to Use This Skill

Use when:
- Classes have too many responsibilities.
- Methods are difficult to understand.
- Business logic is duplicated.
- Dependencies are tightly coupled.
- Existing code is difficult to test.
- Conditional logic is becoming complex.
- A module is difficult to extend.
- Technical debt is slowing development.
- Preparing a codebase for future features.

## 3. Scope and Responsibilities

Covers:
- Method extraction.
- Class extraction.
- Responsibility separation.
- Dependency cleanup.
- Naming improvements.
- Duplication removal.
- Simplifying conditionals.
- Composition.
- Design pattern adoption where justified.
- Testability improvements.
- Safe incremental changes.

Related skills:
- `engineering-review`
- `solid-oop-review`
- `design-pattern-review`
- `architecture-review`
- `java-spring-review`

## 4. Engineering Principles

### 4.1 Preserve Observable Behavior

The defining requirement of refactoring is behavior preservation.

Unless explicitly requested, do not change:
- API contracts.
- Business rules.
- Database behavior.
- Event semantics.
- Error behavior.
- Side effects.
- Authorization behavior.

When a behavior change is required, identify it separately.

### 4.2 Establish a Safety Net

Before restructuring important code:
- Inspect existing tests.
- Identify missing regression coverage.
- Understand critical workflows.
- Record existing behavior.

Add tests before refactoring when necessary.

### 4.3 Refactor Incrementally

Make small, understandable changes.

After each logical change:
- Compile.
- Run targeted tests.
- Inspect the diff.
- Verify behavior.

Avoid large, simultaneous rewrites.

### 4.4 Improve Structure, Not Just Appearance

Meaningful refactoring improves:
- Responsibility boundaries.
- Dependency direction.
- Readability.
- Testability.
- Change isolation.
- Duplication.

Renaming variables alone is not always sufficient to address a deeper design problem.

### 4.5 Avoid Unnecessary Abstractions

Do not introduce interfaces, factories, wrappers, or frameworks unless they improve the actual design.

## 5. Refactoring Workflow

### Step 1: Understand the Existing Code

Inspect:
- Callers.
- Dependencies.
- Business rules.
- Side effects.
- Data flow.
- Tests.
- API and persistence contracts.

### Step 2: Identify the Problem

Examples:
- One service handles unrelated workflows.
- A method contains several business responsibilities.
- The same rule is duplicated.
- Dependencies create circular coupling.
- Conditional logic is difficult to extend.

Explain why the existing structure is problematic.

### Step 3: Establish Baseline Behavior

Identify relevant tests and missing test coverage.

Record expected inputs, outputs, and side effects for critical workflows.

### Step 4: Propose a Refactoring Plan

Define:
- Files to change.
- Responsibilities to separate.
- Dependencies to improve.
- Behavior that must remain unchanged.
- Risks and validation steps.

### Step 5: Refactor Incrementally

Use appropriate techniques:
- Extract Method.
- Extract Class.
- Move Method.
- Replace Magic Number with Constant.
- Replace Conditional with Polymorphism.
- Introduce Parameter Object.
- Replace Inheritance with Composition.
- Encapsulate Collection.

Apply only techniques that solve a real problem.

### Step 6: Validate Each Change

Run:
- Compilation.
- Targeted unit tests.
- Relevant integration tests.
- Regression tests.

Inspect the final diff.

### Step 7: Report

Explain what changed, why it changed, and how behavior was validated.

## 6. Engineering Standards

- Preserve existing behavior.
- Keep changes focused.
- Follow project conventions.
- Avoid unnecessary dependency changes.
- Avoid unrelated formatting changes.
- Maintain public contracts.
- Keep tests meaningful.
- Document intentional behavior changes separately.
- Preserve backward compatibility where required.

## 7. Refactoring Techniques

### Simplifying Methods

- Extract cohesive logic.
- Reduce nesting.
- Use meaningful names.
- Separate validation from business operations where appropriate.

### Improving Classes

- Extract independent responsibilities.
- Reduce excessive dependencies.
- Encapsulate mutable state.
- Introduce focused interfaces where justified.

### Improving Dependencies

- Remove circular dependencies.
- Use dependency injection.
- Separate business policies from infrastructure.
- Prefer composition where appropriate.

### Reducing Duplication

- Identify genuinely shared behavior.
- Avoid extracting code that only looks similar but represents different business rules.
- Keep domain terminology clear.

## 8. Anti-Patterns

Avoid:
- Rewriting entire modules unnecessarily.
- Changing business behavior unintentionally.
- Large refactoring without regression tests.
- Introducing patterns just to demonstrate design knowledge.
- Extracting classes with no meaningful responsibility.
- Premature generalization.
- Renaming unrelated APIs.
- Mixing formatting changes with functional changes.
- Removing tests because they fail after refactoring.
- Claiming behavior preservation without validation.

## 9. Review Checklist

- [ ] Existing behavior is understood.
- [ ] Callers and dependencies are inspected.
- [ ] Relevant regression tests exist.
- [ ] Refactoring objective is clear.
- [ ] Changes are incremental.
- [ ] Responsibilities are clearer.
- [ ] Coupling is reduced where appropriate.
- [ ] Duplication is reduced meaningfully.
- [ ] Public contracts remain stable.
- [ ] No unnecessary abstractions are introduced.
- [ ] Compilation succeeds.
- [ ] Relevant tests pass.
- [ ] Final diff contains no unrelated changes.

## 10. Expected Output

Provide:
1. Existing code assessment.
2. Problems identified.
3. Refactoring objective.
4. Proposed plan.
5. Files and responsibilities changed.
6. Before-and-after explanation where useful.
7. Tests executed.
8. Behavior-preservation assessment.
9. Remaining technical debt.

Clearly disclose any behavior change or unverified assumption.

## 11. Related Skills

- `engineering-review`
- `solid-oop-review`
- `design-pattern-review`
- `architecture-review`
- `java-spring-review`
- `test-review`
