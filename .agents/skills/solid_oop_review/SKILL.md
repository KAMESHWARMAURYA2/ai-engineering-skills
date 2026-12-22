
---
name: solid-oop-review
description: Apply and review object-oriented design and SOLID principles to build maintainable, extensible, testable software.
---

# Skill: SOLID and Object-Oriented Design Review

## 1. Purpose

Help the agent design and review object-oriented code using sound responsibility boundaries, encapsulation, composition, and SOLID principles.

The goal is not to force every SOLID principle into every class. Apply principles when they improve the design.

## 2. When to Use This Skill

Use when:
- Designing classes and interfaces.
- Implementing business logic.
- Refactoring large classes.
- Reducing coupling.
- Improving testability.
- Designing extensible modules.
- Reviewing inheritance and composition.
- Evaluating dependency injection.

## 3. Scope and Responsibilities

Covers:
- Encapsulation.
- Abstraction.
- Inheritance.
- Composition.
- Polymorphism.
- SOLID principles.
- Dependency inversion.
- Object collaboration.
- Responsibility assignment.

Related skills:
- `design-pattern-review`
- `engineering-review`
- `java-spring-review`
- `refactoring`

## 4. Engineering Principles

### 4.1 Single Responsibility Principle (SRP)

A class should have one cohesive responsibility and one primary reason to change.

Example:

A `PaymentService` should not also generate invoices, send emails, and manage user profiles.

Separate responsibilities when they represent independently changing concerns.

### 4.2 Open/Closed Principle (OCP)

Software entities should be open for extension and closed for modification where stable extension points are valuable.

Example:

A payment provider abstraction can allow new providers without repeatedly changing the core payment workflow.

Do not introduce interfaces for every class without a real extension or substitution need.

### 4.3 Liskov Substitution Principle (LSP)

A subtype must preserve the behavioral expectations of its parent abstraction.

A subtype should not unexpectedly:
- Reject valid operations supported by its contract.
- Weaken important guarantees.
- Change expected behavior.
- Introduce surprising side effects.

Prefer a better abstraction over forced inheritance.

### 4.4 Interface Segregation Principle (ISP)

Clients should not depend on methods they do not use.

Prefer focused interfaces over large interfaces containing unrelated operations.

### 4.5 Dependency Inversion Principle (DIP)

High-level business policies should not depend directly on low-level implementation details.

Both should depend on suitable abstractions.

Use dependency injection where it creates useful boundaries and improves testability.

### 4.6 Favor Composition Over Inheritance

Use composition when behavior can be assembled from independent collaborators.

Use inheritance when there is a genuine and stable subtype relationship.

## 5. Engineering Workflow

### Step 1: Identify Responsibilities

List what each class does and why it might change.

Look for unrelated business responsibilities.

### Step 2: Identify Dependencies

Inspect:
- Constructor dependencies.
- Static dependencies.
- Concrete implementation dependencies.
- Circular dependencies.
- Global state.

### Step 3: Evaluate Abstractions

Ask:
- Is this abstraction needed?
- Does it represent a meaningful contract?
- Are multiple implementations expected?
- Does it hide useful behavior unnecessarily?

### Step 4: Review Substitution

Check whether implementations honor their interfaces and parent contracts.

### Step 5: Refactor Incrementally

Extract responsibilities and introduce interfaces only where they improve design.

Preserve existing behavior.

### Step 6: Validate

Add or update tests to verify behavior and collaboration boundaries.

## 6. Engineering Standards

- Keep classes cohesive.
- Encapsulate mutable state.
- Prefer immutable objects where appropriate.
- Use constructor injection for required dependencies.
- Keep interfaces focused.
- Avoid inheritance solely for code reuse.
- Prefer domain-focused abstractions.
- Avoid unnecessary getters/setters that expose internal state.
- Avoid circular dependencies.
- Keep business rules independent of infrastructure when practical.

## 7. Decision Making and Trade-offs

Before introducing an abstraction, evaluate:
- Whether variation actually exists.
- Whether the abstraction clarifies the domain.
- Whether it reduces coupling.
- Whether it makes tests easier.
- Whether it introduces unnecessary indirection.

A direct implementation is often better when there is only one stable behavior and no meaningful extension requirement.

## 8. Anti-Patterns

Avoid:
- God objects.
- Fat interfaces.
- Deep inheritance hierarchies.
- Inheritance used only for code reuse.
- Interfaces with only one implementation created without a purpose.
- Leaking mutable internal collections.
- Circular dependencies.
- Abstract factories for trivial object creation.
- Applying SOLID mechanically.

## 9. Review Checklist

- [ ] Each class has a cohesive responsibility.
- [ ] Encapsulation protects internal state.
- [ ] Abstractions represent meaningful contracts.
- [ ] Extensions do not require unnecessary core modifications.
- [ ] Subtypes preserve expected behavior.
- [ ] Interfaces are focused.
- [ ] Dependencies point in appropriate directions.
- [ ] Composition is considered.
- [ ] Circular dependencies are avoided.
- [ ] Tests verify behavior and contracts.

## 10. Expected Output

Provide:
1. Existing object model assessment.
2. Responsibility and dependency issues.
3. SOLID violations with practical impact.
4. Proposed class and interface structure.
5. Before-and-after examples where useful.
6. Trade-offs.
7. Refactoring recommendations.
8. Validation checklist.

## 11. Related Skills

- `architecture-review`
- `engineering-review`
- `design-pattern-review`
- `java-spring-review`
- `refactoring`
