
---
name: architecture-review
description: Design, evaluate, and improve software architecture, including monoliths, microservices, service boundaries, scalability, reliability, and architectural trade-offs.
---

# Skill: Architecture Review

## 1. Purpose

Help the AI agent design and evaluate software architecture that is maintainable, reliable, scalable, secure, and appropriate for the actual requirements.

The goal is not to introduce the most sophisticated architecture. The goal is to select the simplest architecture that satisfies current requirements while allowing reasonable future evolution.

## 2. When to Use This Skill

Use this skill when:
- Designing a new application or major feature.
- Deciding between a monolith and microservices.
- Defining service boundaries.
- Splitting an existing application into services.
- Evaluating synchronous versus asynchronous communication.
- Designing high-availability systems.
- Reviewing architectural bottlenecks.
- Planning scalability and reliability improvements.
- Evaluating architecture changes with significant operational impact.

Do not use this skill for a small isolated code change unless it has architectural consequences.

## 3. Scope and Responsibilities

This skill covers:
- Application architecture.
- Component and service boundaries.
- Dependency direction.
- Data ownership.
- Communication patterns.
- Scalability.
- Reliability and fault tolerance.
- Deployment architecture.
- Architectural trade-offs.
- Architecture documentation.

Related skills:
- `engineering-review`
- `java-spring-review`
- `database-review`
- `api-design-review`
- `security-review`
- `performance-review`

## 4. Engineering Principles

### 4.1 Start with Requirements

Understand functional and non-functional requirements before selecting technologies.

Identify:
- Expected users and traffic.
- Read/write patterns.
- Data consistency requirements.
- Availability expectations.
- Latency requirements.
- Security and compliance requirements.
- Deployment and operational constraints.

Do not assume that a system needs microservices or distributed infrastructure without evidence.

### 4.2 Prefer Simplicity

Start with the simplest design that meets the requirements.

Avoid:
- Premature microservices.
- Unnecessary abstraction layers.
- Excessive infrastructure.
- Distributed transactions without justification.
- Multiple databases without clear ownership requirements.

### 4.3 High Cohesion and Low Coupling

Keep related responsibilities together and minimize unnecessary dependencies.

A component should have a clear responsibility and a well-defined interface.

### 4.4 Define Clear Service Boundaries

For microservices:
- Each service should own a business capability.
- Each service should own its data.
- Avoid sharing database tables between services.
- Communicate through explicit contracts.
- Avoid creating services based only on database tables or technical layers.

### 4.5 Design for Failure

Assume network calls, databases, queues, and external providers can fail.

Consider:
- Timeouts.
- Bounded retries.
- Circuit breakers.
- Idempotency.
- Dead-letter queues.
- Graceful degradation.
- Recovery and reconciliation.

### 4.6 Make Trade-offs Explicit

Architecture decisions have costs.

Evaluate:
- Complexity.
- Development speed.
- Operational overhead.
- Performance.
- Scalability.
- Reliability.
- Security.
- Cost.
- Team ownership.

## 5. Architecture Workflow

### Step 1: Understand the System

Inspect existing documentation, source code, infrastructure, and dependencies.

Identify:
- Business capabilities.
- System boundaries.
- Users and external systems.
- Critical workflows.
- Existing architectural constraints.

### Step 2: Define Requirements

Separate functional and non-functional requirements.

Record assumptions explicitly.

Do not invent traffic or availability numbers. Ask for missing critical requirements or use clearly labeled estimates.

### Step 3: Identify Components

Define:
- Responsibilities.
- Inputs and outputs.
- Dependencies.
- Data ownership.
- External integrations.

### Step 4: Evaluate Architecture Options

Consider appropriate options such as:
- Modular monolith.
- Microservices.
- Event-driven architecture.
- Layered architecture.
- Hexagonal architecture.
- Clean architecture.

Explain why the selected option is suitable.

### Step 5: Design Communication

Evaluate:
- Synchronous REST or gRPC.
- Asynchronous messaging.
- Events.
- Webhooks.
- Scheduled processing.

Choose based on consistency, latency, coupling, and failure requirements.

### Step 6: Design Data Ownership

Identify:
- Source of truth.
- Transaction boundaries.
- Consistency requirements.
- Data duplication.
- Eventual consistency.
- Reconciliation requirements.

### Step 7: Evaluate Reliability and Scaling

Review:
- Single points of failure.
- Bottlenecks.
- Horizontal scaling.
- Load balancing.
- Caching.
- Queue backpressure.
- Failure recovery.

### Step 8: Document Decisions

Record important decisions using Architecture Decision Records (ADRs).

Each ADR should contain:
- Context.
- Problem.
- Considered options.
- Decision.
- Consequences.
- Risks.

## 6. Architecture Standards

The proposed architecture should:
- Have clearly defined responsibilities.
- Minimize unnecessary coupling.
- Respect data ownership.
- Define communication contracts.
- Address security boundaries.
- Consider observability.
- Support testing.
- Include deployment and failure considerations.
- Avoid unnecessary infrastructure.

## 7. Decision Making and Trade-offs

For each major decision, explain:

| Dimension | Questions |
|---|---|
| Complexity | Does this add unnecessary moving parts? |
| Scalability | Can the system handle expected growth? |
| Reliability | What happens when a dependency fails? |
| Consistency | What consistency guarantees are required? |
| Performance | What is the latency and throughput impact? |
| Security | Are trust boundaries clear? |
| Operations | Can the team deploy and operate it? |
| Cost | Is the operational cost justified? |

## 8. Anti-Patterns

Avoid:
- Microservices without independent business boundaries.
- Shared databases across independently deployed services.
- Distributed transactions by default.
- Synchronous chains of excessive service calls.
- Unbounded retries.
- Circular service dependencies.
- Designing for hypothetical traffic.
- Choosing technology before understanding requirements.
- Architecture diagrams that do not match implementation.

## 9. Review Checklist

- [ ] Requirements are understood.
- [ ] Architecture fits actual scale and constraints.
- [ ] Component responsibilities are clear.
- [ ] Service boundaries are justified.
- [ ] Data ownership is defined.
- [ ] Communication patterns are appropriate.
- [ ] Failure scenarios are considered.
- [ ] Security boundaries are identified.
- [ ] Scalability bottlenecks are understood.
- [ ] Observability is included.
- [ ] Deployment and operations are considered.
- [ ] Major decisions and trade-offs are documented.

## 10. Expected Output

Provide:
1. Existing architecture assessment.
2. Requirements and assumptions.
3. Proposed architecture.
4. Component and service responsibilities.
5. Communication and data-flow design.
6. Technology recommendations with reasons.
7. Failure and scalability considerations.
8. Alternatives and trade-offs.
9. Risks and unresolved questions.
10. Architecture diagram when useful.

## 11. Related Skills

- `engineering-review`
- `java-spring-review`
- `database-review`
- `api-design-review`
- `security-review`
- `performance-review`
