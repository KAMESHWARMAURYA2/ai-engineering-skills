
---
name: mobile-offline-first
description: Design mobile applications that remain useful with unreliable or unavailable networks using local persistence, synchronization, conflict resolution, and retry strategies.
---

# Mobile Offline-First Engineering

## Purpose

Build reliable mobile experiences when network connectivity is slow, intermittent, unavailable, or restored after a period offline.

## When to Use

- Building applications for unreliable networks.
- Supporting offline editing.
- Implementing local data persistence.
- Synchronizing data with backend services.
- Supporting background uploads.
- Handling conflicting updates.
- Designing retry and recovery behavior.

## Core Principles

### 1. Identify Offline Requirements

Classify features into:

- Fully available offline.
- Read-only offline.
- Editable offline.
- Online-only.

Do not assume every feature should work without connectivity.

### 2. Local Persistence

Select storage based on data requirements.

Examples:
- Key-value storage for simple preferences.
- Local relational database for structured data.
- File storage for documents and media.
- Secure storage for sensitive credentials.

Consider encryption, retention, backup, and device storage limitations.

### 3. Local-First Interaction

Where appropriate:

1. Save the user change locally.
2. Update the interface immediately.
3. Mark the change as pending synchronization.
4. Synchronize when connectivity is available.
5. Reflect the server result.

Do not show a change as permanently synchronized before server confirmation.

### 4. Synchronization

Define:
- Synchronization direction.
- Data ownership.
- Sync frequency.
- Retry policy.
- Incremental updates.
- Deletion handling.
- Conflict resolution.

Use stable identifiers and versioning where appropriate.

### 5. Conflict Resolution

Conflicts can happen when the same record changes on multiple devices or on the server.

Choose a strategy based on business requirements:

- Server wins.
- Client wins.
- Last-write-wins, when acceptable.
- Field-level merge.
- Manual conflict resolution.

Do not use timestamps alone as a universal conflict solution.

### 6. Reliable Mutations

For operations such as payments, orders, or submissions:

- Use idempotency keys where supported.
- Track pending operations.
- Avoid duplicate submissions.
- Reconcile uncertain outcomes with the backend.
- Never assume a timeout means the operation failed.

### 7. Connectivity Awareness

Connectivity indicators do not guarantee backend availability.

Handle:
- No network.
- Limited network.
- DNS failure.
- Timeout.
- Server unavailable.
- Authentication expiration.

## Engineering Workflow

1. Identify offline-capable features.
2. Define local data ownership.
3. Select storage.
4. Define pending operation representation.
5. Design synchronization protocol.
6. Define conflict resolution.
7. Implement safe retry behavior.
8. Handle authentication expiration.
9. Test interrupted synchronization.
10. Validate data consistency.

## Anti-Patterns

- Treating connectivity as a guarantee of API availability.
- Storing all data without retention rules.
- Retrying every mutation blindly.
- Assuming timestamps always resolve conflicts.
- Losing unsynchronized user changes.
- Reporting local changes as server-confirmed.
- Ignoring duplicate operations.

## Review Checklist

- [ ] Offline requirements are classified.
- [ ] Local persistence is appropriate.
- [ ] Pending operations are tracked.
- [ ] Sync behavior is defined.
- [ ] Conflicts are handled.
- [ ] Mutations are idempotent where necessary.
- [ ] Authentication expiration is handled.
- [ ] Interrupted sync can recover.
- [ ] Data consistency is tested.

## Expected Output

Provide:
1. Offline feature matrix.
2. Local storage architecture.
3. Synchronization design.
4. Conflict-resolution strategy.
5. Retry and idempotency strategy.
6. Failure recovery.
7. Test scenarios.

## Related Skills

- mobile-lifecycle-permissions
- mobile-performance
- api-ui-integration
- state-management
- database-review
- architecture-review
