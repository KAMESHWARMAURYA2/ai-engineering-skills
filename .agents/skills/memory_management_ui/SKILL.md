
---
name: memory-management-ui
description: Manage UI memory usage, resource ownership, component lifecycle, image and media resources, caches, event listeners, and memory leak prevention.
---

# UI Memory Management

## Purpose

Prevent memory leaks, excessive allocations, unbounded caching, and resource retention in frontend, mobile, and desktop applications.

## When to Use

- Investigating growing memory consumption.
- Fixing memory leaks.
- Building image or video editors.
- Managing large collections of UI objects.
- Implementing caching.
- Handling event subscriptions.
- Reviewing application resource lifecycle.

## Core Principles

### 1. Understand Resource Ownership

Every resource should have a clear owner.

Examples:
- Event listeners.
- Timers.
- Subscriptions.
- Animation controllers.
- Media decoders.
- File handles.
- Native resources.
- Temporary files.
- Cached objects.

Define who creates, uses, and releases each resource.

### 2. Component and Screen Lifecycle

When a screen or component is removed:

- Cancel unnecessary subscriptions.
- Remove event listeners.
- Stop timers.
- Dispose controllers where required.
- Cancel obsolete asynchronous work.
- Release owned native resources.

Follow the lifecycle rules of the selected framework.

### 3. Avoid Memory Leaks

Common causes include:

- Unremoved event listeners.
- Retained closures.
- Unreleased subscriptions.
- Timers that continue running.
- Controllers not disposed.
- References to removed components.
- Unbounded collections.
- Native resource leaks.

Do not assume garbage collection will solve every resource-management problem.

### 4. Image and Media Memory

Large decoded images can consume much more memory than their compressed file size.

Consider:
- Decoding at appropriate dimensions.
- Thumbnail usage.
- Releasing unused image references.
- Limiting concurrent decoding.
- Managing video controllers.
- Streaming large files.
- Avoiding unnecessary copies.

### 5. Cache Management

Every cache should define:

- Maximum size.
- Expiration policy.
- Eviction strategy.
- Invalidation behavior.
- Persistence requirements.

Avoid unlimited in-memory caches.

### 6. Large Collections and Editors

For large UI datasets:

- Use pagination or virtualization.
- Release deleted objects.
- Avoid retaining obsolete document versions.
- Use incremental loading.
- Manage undo/redo history limits.
- Avoid duplicating large media buffers unnecessarily.

### 7. Asynchronous Resource Safety

Handle:
- Component disposal during requests.
- Cancellation.
- Stale responses.
- Race conditions.
- Repeated subscriptions.
- Resources created after a screen has closed.

An asynchronous operation must not update disposed UI state.

### 8. Sensitive Data

Avoid retaining sensitive information longer than required.

Consider:
- Authentication data.
- Personal documents.
- Temporary exports.
- Clipboard content.
- Cached user information.

Use appropriate secure storage and cleanup mechanisms.

## Investigation Workflow

1. Reproduce memory growth.
2. Establish a baseline.
3. Record memory usage over time.
4. Perform the relevant user workflow repeatedly.
5. Capture heap or native-memory profiles.
6. Identify retained objects and ownership.
7. Fix leaks or excessive allocations.
8. Validate cleanup.
9. Repeat the same workflow.
10. Compare measurements.

## Anti-Patterns

- Unlimited caches.
- Unreleased media controllers.
- Event listeners without cleanup.
- Retaining large deleted objects.
- Unbounded undo history.
- Ignoring native memory.
- Keeping sensitive data unnecessarily.
- Fixing memory issues without profiling.

## Review Checklist

- [ ] Resource ownership is defined.
- [ ] Component cleanup is implemented.
- [ ] Event listeners are removed.
- [ ] Timers and subscriptions are cancelled.
- [ ] Controllers and native resources are released.
- [ ] Cache limits exist.
- [ ] Large media resources are managed.
- [ ] Async operations handle disposal.
- [ ] Memory behavior is profiled.
- [ ] Repeated workflows do not cause uncontrolled growth.

## Expected Output

Provide:
1. Memory usage baseline.
2. Suspected leak or allocation source.
3. Resource ownership analysis.
4. Recommended cleanup strategy.
5. Implementation changes.
6. Before-and-after measurements.
7. Memory regression test scenarios.

## Related Skills

- rendering-performance
- asset-optimization
- animation-performance
- mobile-performance
- desktop-performance
- ui-profiling
- test-review
