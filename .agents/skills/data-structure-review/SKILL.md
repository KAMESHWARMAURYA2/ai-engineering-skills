
---
name: data-structure-review
description: Review existing source code to determine whether the selected data structures are appropriate for the problem, operations, access patterns, data volume, concurrency requirements, and performance expectations. Identify inefficient or unsuitable structures, explain their limitations, analyze time and space complexity, and recommend better alternatives with evidence-based trade-offs and implementation guidance.
---

# Data Structure Review

## 1. Purpose

This skill evaluates the suitability and efficiency of data structures used in existing source code.

The primary objective is to determine:

1. Which data structures are currently being used?
2. Why are these data structures being used?
3. Are they appropriate for the actual business and technical requirements?
4. What operations are performed on them?
5. What are their time and space complexities?
6. What limitations does the current selection introduce?
7. Is there a more suitable data structure?
8. What performance or maintainability improvements would an alternative provide?

The review must go beyond identifying the data structure.

It must evaluate whether the selected structure is appropriate for the workload.

A data structure that is technically valid may still be inefficient for the operations performed by the application.

---

## 2. When to Use

Use this skill when:

- Reviewing newly written source code.
- Reviewing existing application modules.
- Optimizing performance-critical code.
- Investigating slow lookup operations.
- Investigating excessive memory consumption.
- Reviewing collections and data manipulation logic.
- Evaluating algorithms that operate on large datasets.
- Reviewing nested loops and repeated collection operations.
- Designing new modules or business workflows.
- Refactoring inefficient collection usage.
- Reviewing concurrent data access.
- Preparing code for higher traffic or larger datasets.

This skill can be used with any programming language.

Examples include:

- Java
- Kotlin
- Python
- JavaScript
- TypeScript
- C++
- C#
- Go
- Rust

Use language-specific data structure behavior and implementation details when evaluating code.

---

## 3. Core Review Principles

### 3.1 Understand the Problem Before Evaluating the Structure

Never recommend a data structure based only on its name.

First understand:

- What problem the code solves.
- What data is stored.
- How frequently data is inserted.
- How frequently data is deleted.
- How frequently data is searched.
- Whether ordered traversal is required.
- Whether duplicate values are allowed.
- Whether key-based access is required.
- Whether range queries are required.
- Whether data is accessed concurrently.

A HashMap is not automatically better than a List.

A TreeMap is not automatically better than a HashMap.

The correct choice depends on the actual workload.

### 3.2 Evaluate Actual Operations

Identify the operations performed on each data structure.

Examples:

| Operation | Important Consideration |
|---|---|
| Access by index | Random access efficiency |
| Search by value | Lookup complexity |
| Search by key | Key-based lookup |
| Insert at end | Insertion complexity |
| Insert at beginning | Shifting or pointer updates |
| Delete by value | Search plus removal cost |
| Delete by index | Access and removal cost |
| Iterate | Traversal efficiency |
| Sort | Sorting complexity |
| Find minimum/maximum | Ordering or heap behavior |
| Find range | Ordered structure requirements |
| Check duplicates | Uniqueness guarantees |
| Membership testing | Lookup efficiency |

Do not evaluate only the operation visible in one method.

Inspect the complete lifecycle of the data structure across relevant methods.

### 3.3 Evaluate the Workload

Estimate the frequency of each operation.

For example:

```text
Read operations:       80%
Insert operations:     10%
Delete operations:      5%
Update operations:      5%
```

These percentages are illustrative.

Use actual measurements when available. Otherwise, document assumptions.

A read-heavy workload may benefit from a different structure than a write-heavy workload.

### 3.4 Prefer the Simplest Suitable Structure

Do not recommend complex structures without a meaningful benefit.

Consider:

- Performance.
- Memory usage.
- Implementation complexity.
- Maintainability.
- Thread safety.
- Operational behavior.

An O(n) solution can be preferable to an O(log n) or O(1) alternative when the dataset is small and the simpler solution is easier to maintain.

---

# 4. Review Methodology

Follow this sequence for every review.

## Step 1: Discover Data Structures

Inspect the source code and identify all meaningful data structures.

Examples:

Java:

```java
List<User> users = new ArrayList<>();
Map<Long, User> userMap = new HashMap<>();
Set<String> emails = new HashSet<>();
Queue<Task> tasks = new LinkedList<>();
Deque<String> history = new ArrayDeque<>();
PriorityQueue<Job> jobs = new PriorityQueue<>();
```

Python:

```python
users = []
user_map = {}
unique_emails = set()
tasks = deque()
```

JavaScript:

```javascript
const users = [];
const userMap = new Map();
const uniqueEmails = new Set();
```

Do not limit the review to explicitly declared collections.

Identify structures created indirectly through:

- Framework APIs.
- Utility classes.
- Custom implementations.
- Database access patterns.
- Caches.
- Nested objects.
- Repeated transformations.
- Temporary collections.

## Step 2: Identify the Purpose

For every important data structure, determine:

- What information does it store?
- What is its business purpose?
- Which methods access it?
- Which methods modify it?
- How long does it remain in memory?
- How large can it become?
- Is it shared between threads or requests?

## Step 3: Identify Operations

Create an operation inventory.

Example:

```java
List<User> users = new ArrayList<>();

public User findUser(Long id) {
    return users.stream()
        .filter(user -> user.getId().equals(id))
        .findFirst()
        .orElse(null);
}
```

Observed operations:

1. Store users.
2. Iterate through all users.
3. Search by user ID.
4. Return the matching user.

The review should recognize that searching through the List is O(n).

It should then evaluate whether a Map indexed by user ID would better match the access pattern.

## Step 4: Analyze Complexity

Evaluate time and space complexity.

Consider:

- Best case.
- Average case.
- Worst case.
- Amortized complexity.
- Additional memory overhead.

Do not present average-case complexity as a guaranteed worst-case guarantee.

Document assumptions where implementation behavior depends on hashing, balancing, resizing, or input characteristics.

## Step 5: Evaluate Suitability

Determine whether the current data structure satisfies:

- Required operations.
- Performance expectations.
- Ordering requirements.
- Duplicate handling.
- Memory constraints.
- Concurrency requirements.
- Data consistency requirements.

## Step 6: Identify Limitations

Explain concrete limitations introduced by the current structure.

Examples:

- Linear search for frequent key lookups.
- Expensive insertion at the beginning of an array-backed list.
- Additional memory consumption from linked nodes.
- Unnecessary sorting overhead.
- Lack of deterministic ordering.
- Expensive range queries.
- Inefficient minimum/maximum retrieval.
- Contention in a shared concurrent collection.

Do not report theoretical disadvantages that are irrelevant to the actual code.

## Step 7: Recommend Alternatives

Recommend one primary alternative when justified.

Also consider other alternatives where meaningful.

For each recommendation, explain:

1. Why the alternative is more suitable.
2. Which operations become faster.
3. Which operations may become slower.
4. Memory implications.
5. Implementation complexity.
6. Whether migration is worthwhile.

## Step 8: Evaluate the Actual Improvement

Compare the current and recommended implementations.

Do not claim that a replacement is universally faster.

Explain which workload benefits from the change.

---

# 5. Data Structure Selection Reference

Use this section as a reference, not as an automatic replacement table.

## 5.1 Array

Use when:

- Fixed-size storage is appropriate.
- Indexed access is important.
- Data is contiguous and predictable.
- Iteration performance matters.

Limitations:

- Fixed size in many languages.
- Insertion and deletion may require shifting elements.
- Searching by value is generally O(n).

Consider alternatives:

- Dynamic arrays.
- Linked lists.
- Hash-based collections.
- Specialized primitive arrays.

## 5.2 ArrayList / Dynamic Array

Use when:

- Random indexed access is frequent.
- Appending elements is common.
- Iteration is frequent.
- Insertions and deletions in the middle are relatively uncommon.

Typical complexity:

| Operation | Complexity |
|---|---|
| Get by index | O(1) |
| Set by index | O(1) |
| Append | Amortized O(1) |
| Insert at beginning | O(n) |
| Remove at beginning | O(n) |
| Search by value | O(n) |
| Contains | O(n) |

Limitations:

- Shifting elements during middle or beginning insertion/deletion.
- Capacity growth can cause copying.
- Search by value is linear.

Consider alternatives:

- HashMap for frequent key lookups.
- HashSet for frequent membership checks.
- LinkedList for specific insertion/removal workloads where node references are already available.
- Tree structures for ordered range operations.

## 5.3 LinkedList

Use when:

- Frequent insertion or deletion occurs through an existing node or iterator position.
- Sequential traversal is acceptable.
- The implementation benefits from linked-node operations.

Typical complexity:

| Operation | Complexity |
|---|---|
| Access by index | O(n) |
| Search by value | O(n) |
| Add/remove at ends | O(1) |
| Insert/remove with node reference | O(1) |

Limitations:

- Poor random access.
- Additional node memory.
- Pointer traversal.
- Often worse cache locality than array-backed structures.

Important:

In Java, LinkedList should not automatically replace ArrayList for frequent insertions.

If locating the insertion position requires traversal, the overall operation may still be O(n).

Consider alternatives:

- ArrayDeque for queue and deque operations.
- ArrayList for indexed access and iteration.
- Specialized linked structures when node-based operations are genuinely required.

## 5.4 HashMap

Use when:

- Key-based lookup is frequent.
- Ordering is not required.
- Keys are unique.
- Fast insertion and retrieval are important.

Typical complexity:

| Operation | Average Complexity |
|---|---|
| Get | O(1) |
| Put | O(1) |
| Remove | O(1) |
| ContainsKey | O(1) |
| Iterate | O(n) |

Worst-case behavior depends on implementation and key distribution.

Limitations:

- No general sorted-key guarantee.
- Hashing and resizing overhead.
- Additional memory consumption.
- Poorly distributed hash codes can affect performance.

Consider alternatives:

- TreeMap for sorted keys and range queries.
- LinkedHashMap for predictable insertion/access ordering.
- ConcurrentHashMap for concurrent access patterns.
- ArrayList for small collections where iteration dominates and key lookup is unnecessary.

## 5.5 HashSet

Use when:

- Unique values are required.
- Membership testing is frequent.
- Ordering is unnecessary.

Typical operations:

- Add: average O(1).
- Remove: average O(1).
- Contains: average O(1).

Limitations:

- No general sorted ordering.
- Hashing overhead.
- Additional memory consumption.

Consider alternatives:

- TreeSet for sorted uniqueness and range operations.
- ArrayList for very small collections with simple sequential processing.
- BitSet for suitable bounded integer domains.

## 5.6 TreeMap / TreeSet

Use when:

- Sorted ordering is required.
- Range queries are frequent.
- Minimum and maximum access matter.
- Ordered traversal is needed.

Typical complexity:

| Operation | Complexity |
|---|---|
| Search | O(log n) |
| Insert | O(log n) |
| Delete | O(log n) |
| Minimum/maximum | O(log n) to locate; O(1) after iterator positioning in appropriate traversal contexts |

Limitations:

- Higher operation cost than average-case hash lookup.
- Tree-node memory overhead.
- More complex balancing behavior.

Consider alternatives:

- HashMap when ordering is unnecessary.
- HashSet when only uniqueness is required.
- PriorityQueue when only repeated minimum or maximum extraction is required.

## 5.7 Queue

Use when:

- FIFO processing is required.
- Tasks must be processed in arrival order.
- Producer-consumer workflows are needed.

Consider:

- ArrayDeque for in-memory FIFO operations.
- LinkedBlockingQueue for suitable blocking producer-consumer workflows.
- Distributed message brokers for durable distributed messaging.

Do not confuse an in-memory Queue with a durable message queue.

## 5.8 Deque

Use when:

- Insertion and removal are required at both ends.
- Sliding-window algorithms are needed.
- A stack and queue interface are both useful.

In Java, ArrayDeque is often a suitable default for ordinary in-memory stack and queue operations.

## 5.9 Stack

Use when:

- LIFO behavior is required.
- Expression evaluation is performed.
- Backtracking is needed.
- Nested structures are processed.

In Java, prefer ArrayDeque for ordinary stack behavior over the legacy Stack class unless compatibility requirements justify otherwise.

## 5.10 PriorityQueue / Heap

Use when:

- Minimum or maximum elements must be retrieved repeatedly.
- Scheduling by priority is required.
- Top-K problems are being solved.
- Events must be processed by priority.

Typical binary heap complexity:

| Operation | Complexity |
|---|---|
| Peek | O(1) |
| Insert | O(log n) |
| Remove top | O(log n) |
| Build heap | O(n) |

Limitations:

- Arbitrary search is O(n).
- Arbitrary deletion is generally O(n) without an additional index.
- Full sorted traversal is not guaranteed.

Consider alternatives:

- TreeMap for ordered traversal.
- HashMap for key-based lookup.
- Sorting when the collection is static and repeated ordered traversal is required.

## 5.11 Trie

Use when:

- Prefix searches are frequent.
- Autocomplete is required.
- Dictionary lookup by prefix is needed.

Limitations:

- Memory consumption can be significant.
- Implementation complexity.
- Character-set and normalization considerations.

Consider alternatives:

- HashMap for exact-key lookup.
- Sorted arrays or lists for smaller static dictionaries.
- Compressed tries for suitable memory-sensitive workloads.

## 5.12 Graph

Use when:

- Relationships between entities are important.
- Network traversal is required.
- Dependency resolution is needed.
- Shortest paths or connectivity must be calculated.

Consider:

- Adjacency list for sparse graphs.
- Adjacency matrix for dense graphs or frequent edge checks on small graphs.
- Specialized graph representations for weighted or large-scale graph workloads.

Typical space complexity:

- Adjacency list: O(V + E).
- Adjacency matrix: O(V²).

## 5.13 BitSet

Use when:

- Values belong to a bounded integer range.
- Compact membership representation is useful.
- Set operations over integer positions are frequent.

Limitations:

- Not suitable for arbitrary objects.
- Requires a meaningful mapping to integer positions.
- Range size affects memory requirements.

## 5.14 Concurrent Data Structures

When multiple threads access shared data, evaluate:

- ConcurrentHashMap.
- BlockingQueue implementations.
- ConcurrentLinkedQueue.
- CopyOnWriteArrayList.
- Atomic variables.
- Locks and synchronized collections.

Do not choose a concurrent collection merely because an application uses multiple threads.

Consider:

- Read/write ratio.
- Consistency requirements.
- Iteration semantics.
- Contention.
- Atomicity of compound operations.
- Memory overhead.

A thread-safe collection does not automatically make a multi-step business operation atomic.

---

# 6. Detailed Review Examples

## Example 1: List Used for Frequent Lookup

Current implementation:

```java
public User findUser(Long id, List<User> users) {
    for (User user : users) {
        if (user.getId().equals(id)) {
            return user;
        }
    }

    return null;
}
```

### Analysis

Current structure:

ArrayList or List.

Primary operation:

Search by user ID.

Complexity:

O(n) per lookup.

Limitation:

Every lookup may require scanning the collection.

If the collection contains N users and M lookups occur, repeated lookup can cost O(M × N).

### Recommendation

Consider a HashMap indexed by user ID.

```java
Map<Long, User> usersById = new HashMap<>();

public User findUser(Long id) {
    return usersById.get(id);
}
```

Average lookup complexity:

O(1).

### Trade-offs

Benefits:

- Faster repeated ID lookup.
- Clear key-based access.
- Avoids repeated linear scans.

Costs:

- Additional memory for the map.
- Initial indexing cost.
- Updates must keep the index consistent.

Important:

If the collection is tiny or only searched once, converting it to a HashMap may not be worthwhile.

---

## Example 2: HashMap Used When Sorted Traversal Is Required

Current implementation:

```java
Map<Integer, String> scores = new HashMap<>();
```

Requirement:

Display scores in ascending key order and support range queries.

### Analysis

HashMap does not provide a sorted-key guarantee.

Sorting all keys repeatedly may introduce unnecessary work.

### Recommendation

Consider TreeMap.

```java
NavigableMap<Integer, String> scores = new TreeMap<>();
```

Benefits:

- Sorted key traversal.
- Efficient range queries.
- Efficient navigation to nearby keys.

Trade-off:

Average-case HashMap operations are generally faster for basic lookup and insertion.

TreeMap operations are O(log n).

---

## Example 3: List Used for Duplicate Detection

Current implementation:

```java
List<String> emails = new ArrayList<>();

if (!emails.contains(email)) {
    emails.add(email);
}
```

### Analysis

contains() is O(n).

Repeated duplicate checks may result in O(n²) total work while building a collection.

### Recommendation

Consider HashSet.

```java
Set<String> emails = new HashSet<>();

boolean added = emails.add(email);
```

Average add operation:

O(1).

The return value indicates whether the value was newly added.

Trade-offs:

- HashSet does not preserve general insertion order.
- Additional hashing and memory overhead.
- If ordered output is required, consider LinkedHashSet.

---

## Example 4: List Used as a Queue

Current implementation:

```java
List<Task> tasks = new ArrayList<>();

tasks.add(task);

Task next = tasks.remove(0);
```

### Analysis

Removing the first element from an array-backed list shifts remaining elements.

Removal complexity:

O(n).

Repeated front removals may result in O(n²) total shifting work.

### Recommendation

Consider ArrayDeque.

```java
Deque<Task> tasks = new ArrayDeque<>();

tasks.offerLast(task);

Task next = tasks.pollFirst();
```

Both end operations are amortized O(1).

Trade-offs:

- ArrayDeque is not a blocking queue.
- It is not thread-safe by default.
- Null elements are not supported.

For concurrent producer-consumer workflows, evaluate an appropriate BlockingQueue instead.

---

## Example 5: Sorting a Collection Repeatedly

Current implementation:

```java
public Job getNextJob(List<Job> jobs) {
    jobs.sort(Comparator.comparing(Job::getPriority));

    return jobs.remove(0);
}
```

### Analysis

Every retrieval sorts the complete collection.

If new jobs are continuously added and the minimum-priority job must be retrieved repeatedly, repeated full sorting can be inefficient.

### Recommendation

Consider PriorityQueue.

```java
PriorityQueue<Job> jobs =
    new PriorityQueue<>(Comparator.comparing(Job::getPriority));

jobs.offer(job);

Job next = jobs.poll();
```

Typical operations:

- Insert: O(log n).
- Retrieve minimum: O(1).
- Remove minimum: O(log n).

Trade-offs:

- Iteration is not sorted.
- Arbitrary removal is not efficient.
- Updating an element's priority requires appropriate remove/reinsert handling or another design.

---

# 7. Advanced Suitability Analysis

## 7.1 Time Complexity

Analyze relevant operations using Big-O notation.

Include:

- O(1)
- O(log n)
- O(n)
- O(n log n)
- O(n²)
- O(2^n)
- Other relevant complexities.

Explain what N represents.

Examples:

- Number of users.
- Number of records.
- Number of graph vertices.
- Number of graph edges.
- Number of tasks.

Do not use Big-O without connecting it to the actual code.

## 7.2 Space Complexity

Evaluate:

- Primary storage.
- Auxiliary collections.
- Temporary objects.
- Indexes.
- Node overhead.
- Resizing overhead.
- Duplicate data.
- Caching.

Explain whether the additional memory is justified by the performance improvement.

## 7.3 Access Patterns

Classify workloads:

- Read-heavy.
- Write-heavy.
- Append-heavy.
- Search-heavy.
- Range-query-heavy.
- Ordered traversal.
- Random access.
- Sequential processing.
- Concurrent access.

Recommend structures according to the dominant operations.

## 7.4 Dataset Size

Consider:

- Small datasets.
- Medium datasets.
- Large datasets.
- Continuously growing datasets.
- Unbounded streams.

A structure that performs well for 100 records may behave differently with 10 million records.

Do not assume the application will always operate on a small dataset.

## 7.5 Memory and Cache Locality

Consider:

- Contiguous versus node-based storage.
- Object allocation overhead.
- Pointer chasing.
- Cache locality.
- Garbage collection pressure.
- Boxing and unboxing.
- Primitive versus object collections.

Where relevant, consider specialized primitive collections.

Do not recommend specialized libraries without evaluating dependency and maintenance costs.

## 7.6 Concurrency

Evaluate:

- Concurrent reads.
- Concurrent writes.
- Lock contention.
- Iteration consistency.
- Atomic updates.
- Synchronization.
- Thread safety.

Distinguish between:

1. A data structure being thread-safe.
2. A sequence of operations being atomic.
3. A business workflow being transactionally consistent.

These are different guarantees.

---

# 8. Recommendation Decision Framework

When selecting a better structure, use the following process.

### Step 1: Identify Required Operations

List the important operations and their frequency.

### Step 2: Identify Constraints

Determine:

- Ordering requirements.
- Duplicate handling.
- Key lookup.
- Range queries.
- Dataset size.
- Memory limits.
- Concurrency requirements.

### Step 3: Identify Candidate Structures

Compare at least two plausible structures when the selection is non-obvious.

### Step 4: Compare Trade-offs

Evaluate:

- Time complexity.
- Space complexity.
- Implementation complexity.
- Maintainability.
- Runtime behavior.

### Step 5: Select the Best Fit

Choose the structure that best satisfies the actual workload.

Do not optimize a theoretical bottleneck without evidence.

### Step 6: Validate the Recommendation

Where appropriate:

- Benchmark representative datasets.
- Compare alternative implementations.
- Measure CPU and memory.
- Evaluate real operation distributions.

---

# 9. Review Output Format

Every complete review must produce a structured report.

Use the following format.

## 9.1 Executive Summary

Provide:

- Overall suitability assessment.
- Number of structures reviewed.
- Number of issues identified.
- Most important optimization opportunities.

## 9.2 Data Structure Inventory

| File / Class | Variable | Current Structure | Purpose | Main Operations |
|---|---|---|---|---|
| UserService.java | users | ArrayList | Store users | Search, iterate |
| UserService.java | userMap | HashMap | User lookup | Get, put |
| TaskService.java | tasks | LinkedList | Task processing | Add, remove |

Include only structures actually identified in the source code.

## 9.3 Detailed Findings

For each finding, provide:

### Finding ID

DS-001

### Location

File path, class, method, and relevant line numbers when available.

### Current Data Structure

Name and implementation.

### Actual Usage

Explain how the code uses it.

### Suitability

Choose one:

- OPTIMAL
- ACCEPTABLE
- SUBOPTIMAL
- UNSUITABLE
- NEEDS MORE CONTEXT

### Complexity Analysis

| Operation | Current Complexity | Recommended Complexity |
|---|---|---|
| Search | O(n) | Average O(1) |
| Insert | O(1) amortized | Average O(1) |

Use the actual operations involved. Do not invent complexity improvements.

### Current Limitations

Explain the concrete problem.

### Recommended Data Structure

Name the recommended structure.

### Why This Is Better

Explain how it fits the workload.

### Trade-offs

Mention disadvantages and migration considerations.

### Suggested Implementation

Provide a code example when useful.

### Expected Impact

Explain the likely improvement and any assumptions.

### Confidence

- High
- Medium
- Low

---

# 10. Finding Severity

Classify findings according to actual impact.

| Severity | Meaning |
|---|---|
| CRITICAL | Structure or access pattern creates a severe production risk, such as uncontrolled memory growth or major scalability failure. |
| HIGH | Significant performance or resource issue in a critical workflow. |
| MEDIUM | Meaningful inefficiency that should be addressed as the workload grows. |
| LOW | Minor improvement or maintainability concern. |
| INFO | Observation or optimization opportunity without a demonstrated defect. |

Do not assign HIGH or CRITICAL severity based only on theoretical complexity.

Consider:

- Actual dataset size.
- Operation frequency.
- Business importance.
- Measured performance.
- Memory impact.
- Production usage.

---

# 11. False Positive Prevention

The reviewer must avoid recommending unnecessary changes.

### Scenario 1: Small List

A List with linear search is not automatically a defect.

For a small, rarely accessed collection, the overhead of a HashMap may outweigh the benefit.

### Scenario 2: Ordering Is Important

Do not replace a List with a HashSet when order and duplicates are required.

### Scenario 3: Duplicate Values Are Valid

Do not recommend Set when duplicate values are part of the business requirement.

### Scenario 4: Iteration Dominates

A sequential collection may be more suitable than a map when most operations involve full traversal.

### Scenario 5: Database Already Provides Indexing

Do not introduce an unnecessary in-memory index if the application is already using an appropriately indexed database query.

Evaluate the complete data access path.

### Scenario 6: Data Structure Is Not the Bottleneck

Do not recommend a collection replacement when the actual bottleneck is:

- Database latency.
- Network latency.
- External service latency.
- Excessive serialization.
- Lock contention.
- Unnecessary computation.

### Scenario 7: Concurrent Access

Do not replace a standard collection with a concurrent collection unless the access model requires it.

### Scenario 8: Premature Optimization

Do not introduce advanced data structures where a simple implementation is sufficient.

---

# 12. Refactoring Guidance

When a data structure should be changed, evaluate the impact of migration.

Consider:

- Existing public interfaces.
- Method return types.
- Iteration order.
- Duplicate behavior.
- Null handling.
- Serialization compatibility.
- Thread-safety expectations.
- Existing tests.
- Database synchronization.
- Cache consistency.

Prefer small, controlled refactoring steps.

Do not modify unrelated business logic.

Before suggesting a production change, verify that the replacement preserves functional behavior.

---

# 13. Testing and Benchmarking

Where performance improvements are important, recommend representative tests.

Consider:

- Small dataset.
- Expected production dataset.
- Large dataset.
- Worst-case input.
- High-frequency operations.
- Concurrent access where relevant.

For Java, consider JMH for reliable microbenchmarks.

For other languages, use appropriate benchmarking tools.

Avoid relying on a single execution or simplistic wall-clock measurements.

Benchmark:

- Operation throughput.
- Latency.
- Memory allocation.
- Garbage collection impact.
- Scaling behavior.

Separate algorithmic complexity analysis from actual benchmark results.

Never invent benchmark numbers.

---

# 14. Instructions for AI Coding Agents

When this skill is invoked:

1. Read the applicable repository instructions.
2. Inspect the relevant source code.
3. Identify meaningful data structures.
4. Trace how each structure is used across methods.
5. Understand the business purpose and access patterns.
6. Identify important operations and their frequency.
7. Analyze time complexity.
8. Analyze space complexity.
9. Evaluate ordering, uniqueness, and lookup requirements.
10. Evaluate concurrency and thread-safety requirements.
11. Identify actual limitations.
12. Compare suitable alternatives.
13. Recommend changes only when justified.
14. Provide implementation examples where useful.
15. Identify migration risks.
16. Provide a structured review report.
17. Distinguish theoretical improvements from measured improvements.

## Review Modes

Support three review modes.

### Mode A: Review Only

Analyze existing data structures and produce findings.

Do not modify source code.

### Mode B: Review and Recommend

Analyze existing structures and provide recommended alternatives, implementation examples, and trade-offs.

Do not modify source code unless explicitly authorized.

### Mode C: Review and Refactor

Analyze the code, propose improvements, and implement approved changes.

After refactoring:

- Run relevant tests.
- Verify behavior.
- Compare complexity.
- Benchmark when justified.
- Document remaining limitations.

## Final Rules

- Never recommend a structure without understanding the use case.
- Never assume O(1) means universally faster.
- Never ignore memory overhead.
- Never ignore ordering or duplicate requirements.
- Never overlook concurrency semantics.
- Never claim performance improvements without evidence.
- Never introduce unnecessary complexity.
- Never modify code during review-only mode.
- Always explain why the current structure is suitable or unsuitable.
- Always explain the trade-offs of the recommended alternative.
- Always prioritize correctness before optimization.

---

# End of Skill
