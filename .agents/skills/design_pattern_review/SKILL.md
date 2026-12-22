
---
name: design-pattern-review
description: Identify and apply appropriate object-oriented and enterprise design patterns without introducing unnecessary complexity.
---

# Skill: Design Pattern Review

## 1. Purpose

Help the agent select, implement, and review design patterns that solve real software design problems.

The goal is to understand the problem first and select a pattern only when it provides a meaningful benefit.

## 2. When to Use This Skill

Use when:
- Multiple implementations share a common contract.
- Object creation is becoming complex.
- Business workflows have interchangeable steps.
- Behavior varies based on type or state.
- Modules are tightly coupled.
- Event-driven behavior is needed.
- Existing code contains complex conditional logic.
- Evaluating a proposed design pattern.

## 3. Scope and Responsibilities

Covers:
- Creational patterns.
- Structural patterns.
- Behavioral patterns.
- Enterprise application patterns.
- Pattern selection.
- Pattern trade-offs.
- Pattern misuse detection.

Related skills:
- `solid-oop-review`
- `architecture-review`
- `java-spring-review`
- `refactoring`

## 4. Engineering Principles

### 4.1 Understand the Problem Before Choosing a Pattern

Do not start with a pattern name.

First identify:
- What is changing?
- What is coupled?
- What behavior varies?
- What complexity must be isolated?
- What extension is expected?

### 4.2 Prefer the Simplest Suitable Design

A straightforward conditional may be better than a Strategy or Factory hierarchy when the variation is small and stable.

### 4.3 Use Patterns to Improve Design

A pattern should improve at least one meaningful quality:
- Extensibility.
- Separation of concerns.
- Testability.
- Maintainability.
- Reusability.
- Dependency management.

### 4.4 Understand Pattern Costs

Patterns can introduce:
- More classes.
- More indirection.
- More configuration.
- Additional lifecycle complexity.
- Harder debugging.

Evaluate these costs before adoption.

## 5. Pattern Selection Guide

### Creational Patterns

| Pattern | Typical use |
|---|---|
| Factory Method | Delegate object creation to implementations |
| Abstract Factory | Create compatible families of objects |
| Builder | Construct complex objects step by step |
| Singleton | Enforce one shared instance when genuinely required |
| Prototype | Create objects by cloning an existing instance |

### Structural Patterns

| Pattern | Typical use |
|---|---|
| Adapter | Integrate incompatible interfaces |
| Decorator | Add behavior without modifying the original object |
| Facade | Simplify access to a complex subsystem |
| Proxy | Control access to another object |
| Composite | Treat individual objects and groups uniformly |
| Bridge | Separate abstraction from implementation |

### Behavioral Patterns

| Pattern | Typical use |
|---|---|
| Strategy | Select interchangeable algorithms |
| Observer | Notify interested subscribers of changes |
| State | Change behavior based on internal state |
| Command | Represent an operation as an object |
| Chain of Responsibility | Pass a request through handlers |
| Template Method | Define workflow structure with customizable steps |
| Mediator | Coordinate interactions between collaborators |
| Specification | Encapsulate reusable business rules |

### Enterprise Application Patterns

Consider:
- Repository.
- Unit of Work.
- Service Layer.
- Data Transfer Object.
- Domain Events.
- Transactional Outbox.
- Saga.
- Anti-Corruption Layer.

These patterns are not interchangeable with the classic object-oriented patterns. Choose based on application architecture and consistency requirements.

## 6. Engineering Workflow

### Step 1: Understand the Existing Design

Inspect classes, interfaces, dependencies, and control flow.

### Step 2: Identify the Design Problem

Describe the problem without using a pattern name.

Example:

"Payment provider selection is mixed into the payment workflow, so adding a provider requires modifying the central service."

### Step 3: Evaluate Alternatives

Consider:
- Direct implementation.
- Composition.
- Strategy.
- Factory.
- Template Method.
- Other suitable patterns.

### Step 4: Select the Pattern

Explain why the selected pattern solves the identified problem.

### Step 5: Design Collaborators

Define:
- Responsibilities.
- Contracts.
- Dependencies.
- Creation lifecycle.
- Error behavior.

### Step 6: Implement Incrementally

Preserve existing behavior and avoid unrelated refactoring.

### Step 7: Validate

Test both current behavior and extension scenarios.

## 7. Engineering Standards

- Apply patterns only when justified.
- Keep pattern implementations understandable.
- Avoid unnecessary interfaces.
- Respect SOLID principles.
- Prefer composition where appropriate.
- Keep domain behavior explicit.
- Test behavior rather than class structure.
- Document non-obvious pattern decisions.

## 8. Anti-Patterns

Avoid:
- Pattern obsession.
- Singleton used as a global variable.
- Factory for simple object construction.
- Strategy for behavior that never varies.
- Deep decorator chains without clear benefit.
- Abstract Factory for unrelated objects.
- Overusing repositories around trivial data access.
- Introducing event-driven architecture for simple synchronous workflows.
- Using patterns to hide poor domain modeling.

## 9. Review Checklist

- [ ] The actual design problem is identified.
- [ ] The pattern solves that problem.
- [ ] Simpler alternatives were considered.
- [ ] Responsibilities are clear.
- [ ] Dependencies are controlled.
- [ ] Pattern complexity is justified.
- [ ] Existing behavior is preserved.
- [ ] Extension scenarios are testable.
- [ ] The implementation follows relevant design principles.

## 10. Expected Output

Provide:
1. Problem description.
2. Existing design analysis.
3. Suitable pattern candidates.
4. Recommended pattern and reason.
5. Class and interaction design.
6. Example implementation where useful.
7. Trade-offs.
8. Tests and validation.
9. Explanation of why simpler alternatives were not selected.

## 11. Related Skills

- `solid-oop-review`
- `architecture-review`
- `engineering-review`
- `java-spring-review`
- `refactoring`
