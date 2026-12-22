
---
name: security-review
description: Identify and prevent application security vulnerabilities across authentication, authorization, APIs, data handling, dependencies, infrastructure, and application code.
---

# Skill: Application Security Review

## 1. Purpose

Help the AI agent identify security risks and implement secure application behavior.

Security must be considered throughout design, development, testing, deployment, and maintenance.

The agent should prioritize vulnerabilities based on exploitability and business impact.

## 2. When to Use This Skill

Use when:
- Implementing authentication.
- Implementing authorization.
- Designing public APIs.
- Handling sensitive data.
- Integrating payment providers.
- Managing sessions and tokens.
- Implementing file uploads.
- Reviewing application code.
- Reviewing dependencies.
- Preparing applications for production.
- Investigating a potential security incident.

## 3. Scope and Responsibilities

### Identity and access
- Authentication.
- Authorization.
- Role-based access control.
- Attribute-based access control.
- Session management.
- Token validation.
- Password handling.

### Application security
- Input validation.
- Injection prevention.
- CSRF.
- XSS.
- SSRF.
- Access control.
- Secure file handling.
- Rate limiting.

### Data security
- Encryption in transit.
- Encryption at rest.
- Secret management.
- Sensitive data exposure.
- Data retention.

### Infrastructure and dependencies
- Dependency vulnerabilities.
- Secure configuration.
- Least privilege.
- Network boundaries.
- Logging and monitoring.

## 4. Engineering Principles

### 4.1 Defense in Depth

Do not depend on a single security control.

Use multiple appropriate layers:
- Authentication.
- Authorization.
- Input validation.
- Network restrictions.
- Encryption.
- Monitoring.
- Auditing.

### 4.2 Least Privilege

Give users, services, and processes only the permissions required for their responsibilities.

Avoid:
- Overly broad IAM permissions.
- Shared administrative credentials.
- Unrestricted service accounts.
- Unnecessary database privileges.

### 4.3 Never Trust Client Input

Validate and authorize all client-controlled input.

Never rely exclusively on:
- Hidden frontend fields.
- Client-side role checks.
- User-supplied ownership identifiers.
- Unverified redirect URLs.
- Client-provided prices or payment status.

### 4.4 Separate Authentication and Authorization

Authentication establishes identity.

Authorization determines what that identity can access or perform.

A valid authenticated user must not automatically gain access to every resource.

### 4.5 Protect Secrets

Never hardcode or commit:
- Passwords.
- API keys.
- Access tokens.
- Private keys.
- Database credentials.
- Signing secrets.

Use an appropriate secret-management mechanism.

### 4.6 Fail Securely

Security checks must not silently fail open.

When authorization or verification cannot be established, deny the sensitive operation unless a documented safe fallback exists.

### 4.7 Minimize Sensitive Data

Collect, store, expose, and log only the data required for the business operation.

## 5. Security Review Workflow

### Step 1: Identify Assets and Trust Boundaries

Identify:
- Sensitive data.
- Valuable business operations.
- User roles.
- External systems.
- Network boundaries.
- Privileged operations.

### Step 2: Threat Model

Consider:
- Who could attack the system?
- What assets are exposed?
- What entry points exist?
- What could go wrong?
- What controls reduce the risk?

Use STRIDE where useful:
- Spoofing.
- Tampering.
- Repudiation.
- Information disclosure.
- Denial of service.
- Elevation of privilege.

### Step 3: Review Authentication

Check:
- Identity verification.
- Token signature.
- Token issuer and audience.
- Expiration.
- Refresh behavior.
- Session invalidation.
- Password storage.
- Multi-factor authentication where appropriate.

### Step 4: Review Authorization

Check:
- Role permissions.
- Resource ownership.
- Tenant isolation.
- Privileged operations.
- Object-level access.
- Administrative endpoints.

Pay particular attention to IDOR and broken object-level authorization.

### Step 5: Review Input and Output

Check for:
- SQL injection.
- Command injection.
- Cross-site scripting.
- Path traversal.
- SSRF.
- Unsafe deserialization.
- Unsafe file uploads.
- Sensitive information exposure.

### Step 6: Review Data Protection

Check:
- Transport encryption.
- Storage encryption.
- Secret management.
- Sensitive field exposure.
- Data retention.
- Logging and auditing.

### Step 7: Review Dependencies and Configuration

Check:
- Known vulnerable dependencies.
- Unnecessary dependencies.
- Debug endpoints.
- Default credentials.
- CORS configuration.
- TLS configuration.
- Cloud IAM permissions.

### Step 8: Prioritize Findings

Use severity based on:
- Exploitability.
- Impact.
- Exposure.
- Required privileges.
- Data sensitivity.
- Business consequences.

### Step 9: Recommend and Validate Fixes

Provide actionable remediation and appropriate regression tests.

## 6. Java and Spring Security Standards

When working with Spring Boot:

- Use Spring Security for supported security mechanisms.
- Prefer established password-hashing algorithms such as Argon2id or appropriately configured BCrypt.
- Validate JWT signatures and relevant claims.
- Configure authorization at appropriate request and method boundaries.
- Protect sensitive actuator endpoints.
- Configure CORS narrowly.
- Use CSRF protection where the authentication and browser interaction model requires it.
- Keep secrets outside source code.
- Use secure cookie attributes where cookies are used.
- Avoid logging credentials and tokens.
- Verify object ownership and tenant boundaries in business operations.

Do not disable security controls merely to make an integration work.

## 7. Payment and Webhook Security

For payment integrations:

- Verify webhook signatures.
- Validate the provider and merchant context.
- Prevent replay where supported.
- Handle duplicate notifications safely.
- Do not trust frontend payment success callbacks.
- Verify payment status with the trusted provider.
- Protect idempotency records.
- Maintain an auditable transaction history.
- Avoid exposing payment credentials or sensitive card information.

Never treat a client-controlled status value as proof of payment.

## 8. Anti-Patterns

Avoid:
- Storing plaintext passwords.
- Hardcoding credentials.
- Trusting frontend authorization.
- Accepting arbitrary object identifiers without ownership checks.
- Disabling TLS verification.
- Permissive CORS without justification.
- Logging access tokens.
- Returning internal stack traces.
- Trusting unsigned webhook payloads.
- Using weak or custom cryptography.
- Giving every service administrative permissions.
- Disabling security checks to resolve implementation errors.

## 9. Review Checklist

- [ ] Assets and trust boundaries are identified.
- [ ] Authentication is correctly implemented.
- [ ] Authorization is checked for every protected operation.
- [ ] Resource ownership is verified.
- [ ] Tenant isolation is maintained.
- [ ] Inputs are validated.
- [ ] Injection risks are addressed.
- [ ] Sensitive data is protected.
- [ ] Secrets are managed securely.
- [ ] Webhooks are authenticated.
- [ ] Dependencies are reviewed.
- [ ] Security configuration is appropriate.
- [ ] Logs do not expose sensitive information.
- [ ] Security regression tests exist.

## 10. Expected Output

Provide:
1. Security scope and assumptions.
2. Threat model summary.
3. Findings with severity.
4. Affected files or endpoints.
5. Attack scenario and impact.
6. Recommended remediation.
7. Regression tests.
8. Remaining risks.

Do not claim that an application is completely secure based only on a code review.

## 11. Related Skills

- `architecture-review`
- `java-spring-review`
- `api-design-review`
- `database-review`
- `performance-review`
- `test-review`
