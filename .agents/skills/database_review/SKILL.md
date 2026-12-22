
---
name: database-review
description: Design, review, optimize, and troubleshoot relational and NoSQL database schemas, queries, transactions, indexes, consistency, and data access patterns.
---

# Skill: Database Engineering Review

## 1. Purpose

Help the AI agent design and maintain efficient, reliable, consistent, and scalable database systems.

The skill covers relational databases, NoSQL databases, schema design, query optimization, transactions, concurrency, indexing, migrations, and data integrity.

The goal is to choose the correct data model and access strategy based on application requirements.

## 2. When to Use This Skill

Use when:
- Designing a new database schema.
- Creating or modifying tables and collections.
- Reviewing entity relationships.
- Writing or optimizing SQL queries.
- Investigating slow database operations.
- Designing indexes.
- Handling concurrent updates.
- Implementing transaction workflows.
- Planning database migrations.
- Choosing between SQL and NoSQL.
- Reviewing JPA/Hibernate persistence behavior.
- Designing data ownership across microservices.

## 3. Scope and Responsibilities

### Relational databases
- PostgreSQL.
- MySQL.
- SQL.
- Normalization.
- Joins.
- Constraints.
- Indexes.
- Transactions.
- Isolation levels.
- Locking.
- Query plans.

### NoSQL databases
- DynamoDB.
- MongoDB.
- Key-value databases.
- Document databases.
- Partition keys.
- Access-pattern-driven modeling.
- Eventual consistency.

### Data engineering
- Schema evolution.
- Migrations.
- Backups.
- Data integrity.
- Data retention.
- Archiving.
- Reconciliation.

## 4. Engineering Principles

### 4.1 Design Around Access Patterns

Understand how the application reads and writes data before selecting the schema.

Identify:
- Most common queries.
- Expected query frequency.
- Read/write ratio.
- Data volume.
- Sorting and filtering requirements.
- Transaction requirements.
- Growth expectations.

Do not design a database schema without understanding how the application will access it.

### 4.2 Maintain Data Integrity

Use appropriate:
- Primary keys.
- Foreign keys.
- Unique constraints.
- Check constraints.
- Not-null constraints.
- Referential integrity.
- Transaction boundaries.

Do not rely exclusively on application code to enforce rules that the database can safely guarantee.

### 4.3 Normalize Relational Data Appropriately

Normalization reduces unnecessary duplication and update anomalies.

Understand:
- First Normal Form.
- Second Normal Form.
- Third Normal Form.
- Denormalization.

Denormalize only when there is a justified access-pattern or performance benefit.

### 4.4 Understand Index Trade-offs

Indexes improve selected reads but introduce:
- Storage overhead.
- Write overhead.
- Maintenance cost.
- Additional memory usage.

Choose indexes based on actual query patterns and execution plans.

### 4.5 Model NoSQL Around Queries

For databases such as DynamoDB, understand:
- Partition key.
- Sort key.
- Access patterns.
- Secondary indexes.
- Hot partitions.
- Query versus scan.
- Item size.
- Consistency requirements.

Do not blindly transfer relational normalization techniques into NoSQL data models.

### 4.6 Make Consistency Requirements Explicit

Determine whether the application requires:
- Strong consistency.
- Eventual consistency.
- Read-your-writes behavior.
- Atomic updates.
- Cross-record consistency.

Do not promise atomicity across independent databases without an appropriate distributed workflow.

## 5. Database Review Workflow

### Step 1: Understand Data Requirements

Identify entities, relationships, ownership, access patterns, and consistency needs.

### Step 2: Inspect Existing Schema

Review:
- Tables and collections.
- Keys and constraints.
- Indexes.
- Relationships.
- Migrations.
- Existing queries.

### Step 3: Evaluate Data Modeling

Check:
- Normalization.
- Duplication.
- Relationship cardinality.
- Nullability.
- Data types.
- Naming.
- Referential integrity.

### Step 4: Review Queries

Evaluate:
- Filtering.
- Joins.
- Sorting.
- Pagination.
- Aggregations.
- Query complexity.
- Query execution plans.

### Step 5: Review Concurrency

Consider:
- Optimistic locking.
- Pessimistic locking.
- Lost updates.
- Duplicate writes.
- Deadlocks.
- Isolation levels.
- Transaction duration.

### Step 6: Evaluate Performance

Check:
- Index selection.
- Full table scans.
- N+1 queries.
- Connection pool usage.
- Query latency.
- Large result sets.
- Hot partitions.

### Step 7: Review Migrations

Ensure schema changes:
- Are version-controlled.
- Are repeatable in the intended migration workflow.
- Preserve existing data.
- Consider deployment compatibility.
- Include rollback or recovery planning where appropriate.

### Step 8: Validate

Run relevant tests and inspect query plans or database metrics where possible.

## 6. Engineering Standards

- Use appropriate data types.
- Define primary keys.
- Add constraints for important invariants.
- Avoid unnecessary nullable fields.
- Avoid unbounded queries.
- Use pagination for large result sets.
- Avoid unnecessary indexes.
- Keep transactions as short as practical.
- Version schema migrations.
- Protect sensitive data.
- Use parameterized queries.
- Avoid destructive schema changes without a migration plan.

## 7. Transaction and Concurrency Considerations

Understand ACID:

- Atomicity: a transaction succeeds or fails as a unit.
- Consistency: defined invariants remain valid.
- Isolation: concurrent transactions follow the configured isolation guarantees.
- Durability: committed changes survive supported failures.

Evaluate isolation levels based on actual correctness requirements.

For concurrent business operations, consider:
- Version-based optimistic locking.
- Pessimistic row locking.
- Unique constraints.
- Atomic conditional updates.
- Idempotency keys.

Never assume that checking a value and updating it in separate unprotected operations is safe under concurrency.

## 8. Database Selection

Evaluate database choices based on:
- Data structure.
- Query patterns.
- Transaction requirements.
- Consistency.
- Scalability.
- Operational expertise.
- Cost.
- Backup and recovery needs.

Do not recommend NoSQL simply because the system is expected to scale.

Do not recommend a relational database without considering the access pattern and data model.

## 9. Anti-Patterns

Avoid:
- Missing indexes on critical queries.
- Indexing every column.
- Full table scans for routine lookups.
- N+1 query problems.
- Unbounded result sets.
- Storing everything as text.
- Application-only enforcement of critical uniqueness.
- Long-running transactions.
- Shared database tables across independently owned microservices.
- Uncontrolled schema changes.
- Using `SELECT *` unnecessarily in performance-sensitive queries.
- Using scans where efficient key-based queries are available.
- Assuming database transactions cover external API calls.

## 10. Review Checklist

- [ ] Data access patterns are understood.
- [ ] Schema represents business concepts correctly.
- [ ] Primary and foreign keys are appropriate.
- [ ] Constraints protect important invariants.
- [ ] Data types and nullability are appropriate.
- [ ] Queries are efficient.
- [ ] Indexes match query patterns.
- [ ] Pagination is implemented where necessary.
- [ ] Transactions are correctly scoped.
- [ ] Concurrency risks are addressed.
- [ ] Migrations preserve existing data.
- [ ] Sensitive information is protected.
- [ ] Backup and recovery requirements are considered.

## 11. Expected Output

Provide:
1. Existing schema assessment.
2. Data-model issues.
3. Query and index analysis.
4. Transaction and concurrency risks.
5. Performance bottlenecks.
6. Recommended schema or query changes.
7. Migration considerations.
8. Validation and test results.

Include SQL examples or schema diagrams when useful.

## 12. Related Skills

- `architecture-review`
- `java-spring-review`
- `api-design-review`
- `performance-review`
- `security-review`
- `test-review`
