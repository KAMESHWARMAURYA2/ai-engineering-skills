
# Production Readiness Review Workflow

## 1. Purpose

This workflow defines a systematic process for evaluating whether an application, service, or major feature is ready for production deployment.

The review evaluates:

- Architecture and design.
- Code quality.
- Security.
- Reliability and fault tolerance.
- Performance and scalability.
- Database integrity.
- API stability.
- Testing and quality assurance.
- Observability and monitoring.
- Infrastructure and deployment.
- Backup and disaster recovery.
- Operational readiness.
- Rollback and incident response.

The objective is to identify production risks before they affect users, business operations, or data.

A production-readiness review must be evidence-based. Do not mark a control as passed merely because the implementation appears reasonable.

---

## 2. When to Use

Use this workflow:

- Before the first production deployment.
- Before launching a major feature.
- Before migrating an existing system.
- Before introducing a new microservice.
- Before a high-risk database migration.
- Before handling significantly higher traffic.
- Before launching a payment or financial workflow.
- Before exposing a new public API.
- After significant architecture changes.
- When investigating recurring production incidents.

This workflow can be applied to:

- Backend services.
- Frontend applications.
- Mobile applications.
- Desktop applications.
- Full-stack applications.
- Distributed systems.
- Infrastructure and deployment changes.

---

## 3. Review Principles

Follow these principles throughout the review.

### 3.1 Evidence-Based Review

Every important finding must have supporting evidence.

Examples:

- Source code.
- Configuration.
- Database schema.
- Test results.
- CI/CD configuration.
- Infrastructure definitions.
- Logs and monitoring configuration.
- Deployment documentation.

Do not assume that a control exists because it is mentioned in documentation.

### 3.2 Risk-Based Review

Prioritize findings according to:

- Business impact.
- User impact.
- Security impact.
- Data integrity impact.
- Probability of failure.
- Recovery difficulty.

A payment-processing failure and a minor UI inconsistency should not receive the same priority.

### 3.3 No False Assurance

Use these review statuses:

| Status | Meaning |
|---|---|
| PASS | Verified and satisfies the requirement. |
| FAIL | Verified and does not satisfy the requirement. |
| PARTIAL | Implemented but incomplete or insufficient. |
| NOT VERIFIED | Insufficient evidence to determine the status. |
| NOT APPLICABLE | Requirement does not apply, with justification. |

Missing evidence must not be treated as a pass.

---

# Phase 1: Project Discovery

## 4. Understand the Application

Before reviewing production readiness, understand the system.

Inspect:

- `AGENTS.md`
- `PROJECT_PROFILE.md`
- Architecture documentation.
- Deployment documentation.
- API documentation.
- Database documentation.
- Infrastructure configuration.
- CI/CD workflows.
- Environment configuration.
- Existing review reports.

Identify:

- Application type.
- Business purpose.
- Critical user journeys.
- Technology stack.
- Deployment architecture.
- Runtime environment.
- External dependencies.
- Data sensitivity.
- Traffic expectations.
- Availability requirements.
- Recovery expectations.

## 5. Identify Critical Components

Map important system components.

For example:

```text
Client
  |
  v
Load Balancer / API Gateway
  |
  v
Application Services
  |
  +---- Database
  |
  +---- Cache
  |
  +---- Message Broker
  |
  +---- External Services
  |
  +---- Object Storage
```

Identify critical dependencies and single points of failure.

For each component, understand:

- Its responsibility.
- Its dependencies.
- Its failure behavior.
- Its recovery mechanism.
- Its operational owner.

### Expected Output

A system overview identifying critical components, dependencies, and business-critical workflows.

---

# Phase 2: Review Planning

## 6. Define the Review Scope

Clarify:

- What is being released?
- Which services are affected?
- Which APIs are affected?
- Which databases are affected?
- Which user journeys are affected?
- Which infrastructure components are affected?
- Is this a new deployment or an upgrade?
- Are there breaking changes?
- Are migrations required?

Do not perform an unbounded review without identifying the release scope.

## 7. Select Relevant Skills

Inspect `.agents/skills/` and read relevant skills.

### General engineering

- `engineering-review`
- `architecture-review`
- `design-pattern-review`
- `solid-oop-review`
- `backend-code-review`

### Backend and data

- `java-spring-review`
- `database-review`
- `api-design-review`
- `security-review`
- `performance-review`
- `test-review`
- `refactoring`

### Frontend and UI

- `ui-code-review`
- `ui-design-review`
- `accessibility-review`
- `ui-testing`
- `visual-regression-testing`
- `rendering-performance`

### Mobile and desktop

- `mobile-performance`
- `mobile-lifecycle-permissions`
- `desktop-performance`
- `desktop-security`
- `desktop-native-integration`

### Platform and operations

Use available project-specific deployment, infrastructure, cloud, container, and observability skills.

Do not assume a skill exists if it is absent from the repository.

## 8. Create a Review Plan

Use:

`templates/REVIEW_REPORT.template.md`

Define:

- Review scope.
- Critical components.
- Review categories.
- Required evidence.
- Test and build commands.
- Expected deployment environment.
- Risk areas.
- Review limitations.

---

# Phase 3: Architecture and Design Review

## 9. Architecture Readiness

Evaluate:

- Is the architecture understood and documented?
- Are service responsibilities clear?
- Are module boundaries appropriate?
- Are dependencies manageable?
- Are critical components overly coupled?
- Are there unnecessary single points of failure?
- Are external integrations isolated?
- Are failure boundaries understood?
- Are architecture decisions documented?

For distributed systems, additionally inspect:

- Service-to-service communication.
- Timeouts.
- Retries.
- Circuit breakers.
- Idempotency.
- Distributed transactions or consistency strategy.
- Message delivery guarantees.
- Service discovery.
- Failure isolation.

### Expected Evidence

- Architecture diagrams.
- Service dependency maps.
- Relevant source code.
- Configuration.
- Architecture decision records.

---

# Phase 4: Security Review

## 10. Authentication and Authorization

Verify:

- Authentication is required where appropriate.
- Authorization is checked on protected operations.
- Role-based access is enforced server-side.
- Resource ownership is validated.
- Privilege escalation is prevented.
- Session handling is secure.
- Token validation is correct.
- Sensitive endpoints are protected.

Do not rely on frontend checks as the security boundary.

## 11. Input Validation

Review:

- Request validation.
- Type validation.
- Range validation.
- File upload validation.
- Query parameter validation.
- Path validation.
- Serialization and deserialization.
- External API responses.

Check for:

- SQL injection.
- Cross-site scripting.
- Command injection.
- Path traversal.
- Server-side request forgery.
- Unsafe deserialization.
- Improper file handling.

## 12. Sensitive Data Protection

Verify:

- Secrets are not committed to source control.
- Credentials are not hardcoded.
- Sensitive values are not logged.
- Data is encrypted in transit.
- Sensitive stored data is protected appropriately.
- Access to secrets is restricted.
- Personal information is handled according to applicable requirements.
- Data retention and deletion rules are defined.

## 13. Dependency and Supply Chain Security

Inspect:

- Dependency versions.
- Known vulnerabilities.
- Unnecessary dependencies.
- Lock files.
- Build scripts.
- Container base images.
- Third-party SDKs.
- Dependency update practices.

Do not upgrade dependencies blindly during a production-readiness review.

Record vulnerabilities and recommended remediation.

## 14. Security Review Result

Classify security findings by severity.

Pay special attention to:

- Authentication bypass.
- Authorization bypass.
- Sensitive data exposure.
- Remote code execution.
- Payment manipulation.
- Privilege escalation.
- Unrestricted administrative operations.

Critical security findings must be resolved or explicitly accepted through an authorized risk decision before release.

---

# Phase 5: API and Integration Review

## 15. API Contract

Review:

- Endpoint naming.
- HTTP methods.
- Request validation.
- Response consistency.
- Error formats.
- Status codes.
- Pagination.
- Filtering and sorting.
- API versioning.
- Backward compatibility.
- Documentation.

## 16. Reliability of External Integrations

For every external dependency, inspect:

- Connection timeouts.
- Response timeouts.
- Retry policy.
- Retry limits.
- Exponential backoff.
- Circuit breaker.
- Rate limits.
- Error mapping.
- Fallback behavior.
- Monitoring.

Retries must not create duplicate business operations.

For non-idempotent operations, verify the idempotency strategy.

## 17. Webhooks and Event Processing

Review:

- Signature verification.
- Authentication.
- Duplicate event handling.
- Idempotency.
- Event ordering assumptions.
- Retry behavior.
- Dead-letter handling.
- Event persistence.
- Reconciliation mechanisms.

For financial workflows, verify that transaction state changes are safe under duplicate and delayed events.

---

# Phase 6: Database and Data Integrity Review

## 18. Database Design

Review:

- Table and collection design.
- Primary keys.
- Foreign keys.
- Unique constraints.
- Indexes.
- Query patterns.
- Data types.
- Nullability.
- Referential integrity.
- Data ownership.

## 19. Transaction Management

Verify:

- Transaction boundaries.
- Isolation requirements.
- Concurrent update behavior.
- Locking strategy.
- Deadlock handling.
- Duplicate operation prevention.
- Atomicity of critical business operations.

For money-related workflows, verify that balances and transaction records cannot become inconsistent.

## 20. Database Migration Safety

Review:

- Schema migrations.
- Data migrations.
- Backward compatibility.
- Migration ordering.
- Locking impact.
- Table rewrite impact.
- Rollback feasibility.
- Migration execution time.

Prefer backward-compatible migration strategies for systems that must remain available during deployment.

For example:

1. Add the new nullable column.
2. Deploy code compatible with old and new schema.
3. Backfill existing data.
4. Verify the data.
5. Enforce stricter constraints when safe.
6. Remove obsolete schema in a later release.

Do not assume every migration can be safely rolled back after data has changed.

## 21. Backup and Recovery

Verify:

- Backup frequency.
- Backup retention.
- Backup encryption.
- Backup access restrictions.
- Restore procedures.
- Recovery testing.
- Recovery Point Objective (RPO).
- Recovery Time Objective (RTO).

A backup is not proven reliable until restoration has been tested.

---

# Phase 7: Performance and Scalability Review

## 22. Application Performance

Evaluate:

- Response time.
- Throughput.
- CPU utilization.
- Memory utilization.
- Thread usage.
- Connection pool configuration.
- Garbage collection.
- Resource leaks.
- Expensive computations.

## 23. Database Performance

Review:

- Slow queries.
- Missing indexes.
- Full table scans.
- N+1 queries.
- Connection pool exhaustion.
- Lock contention.
- Long-running transactions.
- Excessive data retrieval.

## 24. Caching

If caching is used, verify:

- Cache key design.
- TTL configuration.
- Invalidation strategy.
- Cache consistency.
- Cache failure behavior.
- Memory limits.
- Stampede prevention.

Caching should not introduce incorrect business results.

## 25. Load and Capacity

Define expected:

- Daily active users.
- Peak concurrent users.
- Requests per second.
- Background job volume.
- Database growth.
- File or object storage growth.
- External API consumption.

Use load testing where appropriate.

Test realistic traffic patterns and identify bottlenecks.

Do not invent capacity guarantees from theoretical estimates alone.

---

# Phase 8: Reliability and Resilience Review

## 26. Failure Handling

Identify what happens when:

- Database becomes unavailable.
- Cache becomes unavailable.
- Message broker becomes unavailable.
- External API times out.
- Network connectivity is lost.
- Application process crashes.
- A background job fails.
- A dependency returns invalid data.

Verify that failures are handled predictably.

## 27. Resilience Mechanisms

Evaluate where appropriate:

- Timeouts.
- Retries.
- Circuit breakers.
- Bulkheads.
- Rate limiting.
- Graceful degradation.
- Dead-letter queues.
- Health checks.
- Job recovery.
- Reconciliation.

Do not add resilience patterns indiscriminately. Each mechanism should address a real failure mode.

## 28. Critical Business Workflows

Trace the most important business operations end to end.

Examples:

- User registration.
- Authentication.
- Payment initiation.
- Payment confirmation.
- Order creation.
- Refund processing.
- Document upload.
- Data import.
- Report generation.

For each workflow, verify:

1. Input validation.
2. Authorization.
3. Business rule enforcement.
4. Transaction boundaries.
5. Duplicate request handling.
6. External dependency behavior.
7. Failure recovery.
8. Auditability.
9. Monitoring.

---

# Phase 9: Testing Readiness

## 29. Test Coverage

Review the presence and quality of:

- Unit tests.
- Integration tests.
- API tests.
- Contract tests.
- End-to-end tests.
- Regression tests.
- Security tests.
- Performance tests.

Coverage percentage alone does not prove correctness.

## 30. Critical Scenario Testing

Ensure critical business scenarios are covered.

Examples:

- Valid requests.
- Invalid requests.
- Unauthorized requests.
- Duplicate requests.
- Concurrent requests.
- Dependency timeouts.
- Partial failures.
- Database failures.
- Recovery scenarios.

## 31. Test Environment

Verify:

- Test configuration.
- Test data.
- External service mocks or sandboxes.
- Database isolation.
- Environment-specific settings.
- Test repeatability.
- CI execution.

Never use production credentials or sensitive production data in tests without an explicitly approved and safe process.

## 32. Build and Quality Gates

Run applicable project commands:

- Formatting.
- Linting.
- Static analysis.
- Type checking.
- Unit tests.
- Integration tests.
- Security scanning.
- Dependency scanning.
- Production build.

Use actual repository commands.

Record commands and results. Do not claim a check passed if it was not executed.

---

# Phase 10: Observability and Monitoring

## 33. Logging

Verify:

- Structured logs.
- Consistent log levels.
- Request or correlation IDs.
- Error context.
- Appropriate retention.
- Sensitive data redaction.

Logs should support investigation without exposing credentials or private information.

## 34. Metrics

Review whether important metrics exist.

Examples:

- Request count.
- Error rate.
- Response latency.
- Database connection usage.
- Queue depth.
- Job success and failure.
- External API latency.
- Resource utilization.

For critical business workflows, include business-level metrics where appropriate.

## 35. Distributed Tracing

For distributed systems, verify:

- Trace propagation.
- Service spans.
- Dependency spans.
- Correlation with logs.
- Sampling configuration.
- Sensitive data handling.

## 36. Alerting

Check that alerts exist for actionable failures.

Examples:

- High error rate.
- Elevated latency.
- Database unavailable.
- Queue backlog.
- Job failure.
- Resource exhaustion.
- External dependency outage.

Avoid noisy alerts that do not lead to meaningful action.

## 37. Dashboards

Verify that operators can understand:

- Application health.
- Service health.
- Traffic.
- Errors.
- Latency.
- Resource usage.
- Dependency health.
- Business-critical operations.

---

# Phase 11: Infrastructure and Deployment Review

## 38. Environment Configuration

Review:

- Development configuration.
- Staging configuration.
- Production configuration.
- Environment variables.
- Secret management.
- Feature flags.
- Resource limits.
- Network access.
- Service permissions.

Ensure production configuration is not accidentally inherited from development.

## 39. Infrastructure Readiness

Where applicable, inspect:

- Compute resources.
- Load balancers.
- Networking.
- Firewall rules.
- DNS.
- TLS certificates.
- Storage.
- Database capacity.
- Cache capacity.
- Message brokers.
- Autoscaling.
- Container configuration.

Verify resource limits and health checks.

## 40. CI/CD Pipeline

Review:

- Build process.
- Test execution.
- Artifact creation.
- Artifact storage.
- Deployment approvals.
- Environment separation.
- Secret handling.
- Deployment verification.
- Rollback process.

Production deployments should be traceable to a specific source revision and build artifact.

## 41. Deployment Strategy

Identify the deployment approach:

- Rolling deployment.
- Blue-green deployment.
- Canary deployment.
- Controlled maintenance window.
- Other project-specific strategy.

Evaluate compatibility between old and new application versions.

Consider in-flight requests, background jobs, and database changes.

---

# Phase 12: Rollback and Incident Readiness

## 42. Rollback Plan

Document:

- Deployment rollback steps.
- Application version rollback.
- Database compatibility.
- Configuration rollback.
- Feature flag rollback.
- External integration considerations.
- Data recovery limitations.

Do not assume that reverting application code reverses database changes or external side effects.

## 43. Incident Response

Verify:

- Incident ownership.
- Escalation process.
- Alert routing.
- Operational runbooks.
- Support contacts.
- Troubleshooting instructions.
- Communication process.

## 44. Operational Runbooks

Important runbooks should explain:

- How to identify the issue.
- How to assess impact.
- How to inspect relevant logs and metrics.
- How to mitigate the problem.
- How to recover the service.
- How to verify recovery.
- When to escalate.

---

# Phase 13: Final Readiness Assessment

## 45. Findings Classification

Classify each finding.

| Severity | Meaning |
|---|---|
| CRITICAL | Immediate severe risk to security, data, or core business operations. |
| HIGH | Significant production risk requiring resolution before release in normal circumstances. |
| MEDIUM | Important issue that should be addressed according to release risk and timeline. |
| LOW | Limited impact or improvement opportunity. |
| INFO | Observation or recommendation without an identified defect. |

For every finding, record:

- Finding ID.
- Severity.
- Category.
- Evidence.
- Affected component.
- Business impact.
- Technical impact.
- Recommended remediation.
- Validation method.
- Owner, if known.
- Resolution status.

## 46. Readiness Decision

Use one of these outcomes:

### READY

No unresolved release-blocking findings were identified, and the required controls have been verified.

### READY WITH CONDITIONS

The remaining risks are understood, documented, and explicitly accepted by authorized stakeholders, with mitigation and ownership.

### NOT READY

One or more release-blocking issues remain unresolved or required readiness evidence is missing.

### INSUFFICIENT EVIDENCE

The review could not verify enough critical controls to make a reliable readiness decision.

The AI agent must provide its recommendation, but must not claim to authorize or approve a production release on behalf of the responsible organization.

---

# Phase 14: Final Report

## 47. Generate the Review Report

Use:

`templates/REVIEW_REPORT.template.md`

The final report must include:

### Executive Summary

- Application or release reviewed.
- Review scope.
- Overall readiness decision.
- Critical risks.
- Recommended next actions.

### Review Coverage

Summarize the status of:

- Architecture.
- Security.
- API and integrations.
- Database.
- Performance.
- Reliability.
- Testing.
- Observability.
- Infrastructure.
- Deployment.
- Recovery.

### Findings

List all findings with severity and evidence.

### Release Blockers

Clearly identify unresolved issues that should prevent release.

### Accepted Risks

Record risks explicitly accepted by authorized stakeholders. Do not infer acceptance from silence.

### Recommended Action Plan

Prioritize remediation by severity and dependency.

### Verification Results

Include commands executed, tests run, and build results.

### Limitations

Document:

- Areas not inspected.
- Missing evidence.
- Tests not executed.
- Environments not available.
- Assumptions made.

---

# 48. Production Readiness Checklist

## Architecture

- [ ] Architecture is documented.
- [ ] Critical dependencies are identified.
- [ ] Failure boundaries are understood.
- [ ] No unjustified single points of failure remain.

## Security

- [ ] Authentication is verified.
- [ ] Authorization is enforced.
- [ ] Inputs are validated.
- [ ] Sensitive data is protected.
- [ ] Secrets are managed securely.
- [ ] Dependencies have been reviewed.
- [ ] Critical security findings are resolved or formally handled.

## API and Integrations

- [ ] API contracts are stable.
- [ ] Error handling is consistent.
- [ ] Timeouts and retry policies are appropriate.
- [ ] Idempotency is implemented where required.
- [ ] Webhooks and events are handled safely.

## Database

- [ ] Schema and indexes are reviewed.
- [ ] Transactions are correct.
- [ ] Concurrency risks are considered.
- [ ] Migrations are reviewed.
- [ ] Backup and restore procedures are verified.

## Performance

- [ ] Critical queries are reviewed.
- [ ] Resource usage is understood.
- [ ] Performance tests are performed where needed.
- [ ] Capacity assumptions are documented.
- [ ] Bottlenecks are addressed.

## Reliability

- [ ] Dependency failures are handled.
- [ ] Critical workflows are tested.
- [ ] Recovery behavior is understood.
- [ ] Background jobs are recoverable.
- [ ] Reconciliation is available where required.

## Testing

- [ ] Unit tests pass.
- [ ] Integration tests pass.
- [ ] Critical end-to-end tests pass.
- [ ] Regression tests pass.
- [ ] Security and performance tests are considered.
- [ ] CI quality gates pass.

## Observability

- [ ] Structured logging is available.
- [ ] Important metrics are available.
- [ ] Distributed tracing is configured where needed.
- [ ] Actionable alerts exist.
- [ ] Operational dashboards are available.

## Deployment

- [ ] Production configuration is reviewed.
- [ ] Infrastructure is ready.
- [ ] CI/CD is validated.
- [ ] Deployment strategy is documented.
- [ ] Rollback strategy is documented.
- [ ] Database compatibility is considered.

## Operations

- [ ] Runbooks exist for critical operations.
- [ ] Incident ownership is defined.
- [ ] Escalation paths are known.
- [ ] Backup recovery is tested.
- [ ] Monitoring and support responsibilities are clear.

---

# 49. Instructions for AI Coding Agents

When performing a production-readiness review:

1. Read the repository's `AGENTS.md`, `PROJECT_PROFILE.md`, and applicable project instructions.
2. Understand the release scope before inspecting implementation details.
3. Inspect the actual source code and deployment configuration.
4. Read relevant skills before conducting the review.
5. Use `templates/REVIEW_REPORT.template.md`.
6. Prioritize security, data integrity, and critical business workflows.
7. Trace critical operations across all relevant components.
8. Verify configuration and infrastructure where access is available.
9. Execute relevant tests and quality checks when possible.
10. Record exact evidence for every important finding.
11. Distinguish verified failures from unverified assumptions.
12. Do not modify production infrastructure or deploy changes during a review unless explicitly authorized.
13. Do not silently fix findings and hide the original risk assessment.
14. Do not mark unverified controls as passed.
15. Clearly distinguish recommendations from mandatory release blockers.
16. Provide a prioritized remediation plan.
17. State the readiness decision and its limitations.

## Important Rules

- Never claim production readiness based only on successful compilation.
- Never treat test coverage percentage as proof of correctness.
- Never assume backups are valid without restore verification.
- Never assume a rollback is safe without considering data changes.
- Never ignore security or data integrity risks.
- Never invent monitoring, test, or deployment results.
- Never represent an AI-generated assessment as formal organizational approval.
- Always make findings actionable, evidence-based, and traceable.

---

# End of Workflow
