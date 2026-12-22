
# Engineering Review Report

> Use this template to document the findings of an engineering review.
> Remove sections that are not relevant to the review.

---

## 1. Review Information

| Field | Details |
|---|---|
| Review Title | [REVIEW_TITLE] |
| Project | [PROJECT_NAME] |
| Review Type | [Code / Architecture / Security / Performance / Database / API / UI / Full Engineering] |
| Reviewer | [REVIEWER_NAME / AI AGENT] |
| Review Date | [YYYY-MM-DD] |
| Branch / PR | [BRANCH_NAME / PR_LINK] |
| Commit / Version | [COMMIT_HASH / VERSION] |
| Overall Status | [APPROVED / APPROVED WITH CHANGES / CHANGES REQUIRED / BLOCKED] |

### Review Objective

[Describe what was reviewed and why.]

### Review Scope

**Included:**
- [Module, feature, service, or component]
- [Files or packages]
- [Specific functionality]

**Excluded:**
- [Areas not covered]
- [External systems not verified]

---

## 2. Executive Summary

### Overall Assessment

[Summarize the overall engineering quality, major risks, and review outcome.]

### Finding Summary

| Severity | Count |
|---|---:|
| Critical | 0 |
| High | 0 |
| Medium | 0 |
| Low | 0 |
| Informational | 0 |

### Key Observations

1. [Most important observation]
2. [Second important observation]
3. [Third important observation]

### Final Recommendation

[Explain whether the implementation should be approved, revised, or blocked.]

---

## 3. Review Coverage

Mark each area according to its review status.

| Review Area | Status | Notes |
|---|---|---|
| Architecture and design | [PASS / FAIL / N/A] | [Notes] |
| Code quality and readability | [PASS / FAIL / N/A] | [Notes] |
| SOLID and design principles | [PASS / FAIL / N/A] | [Notes] |
| API design and contracts | [PASS / FAIL / N/A] | [Notes] |
| Database and data integrity | [PASS / FAIL / N/A] | [Notes] |
| Security | [PASS / FAIL / N/A] | [Notes] |
| Performance and scalability | [PASS / FAIL / N/A] | [Notes] |
| Error handling and reliability | [PASS / FAIL / N/A] | [Notes] |
| Concurrency and thread safety | [PASS / FAIL / N/A] | [Notes] |
| Unit and integration testing | [PASS / FAIL / N/A] | [Notes] |
| UI/UX and accessibility | [PASS / FAIL / N/A] | [Notes] |
| Logging and observability | [PASS / FAIL / N/A] | [Notes] |
| Documentation | [PASS / FAIL / N/A] | [Notes] |

---

## 4. Detailed Findings

Create one entry for every actionable finding.

### Finding [F-001]: [SHORT_TITLE]

| Field | Details |
|---|---|
| Severity | [CRITICAL / HIGH / MEDIUM / LOW / INFORMATIONAL] |
| Category | [Architecture / Security / Performance / Code Quality / Database / API / UI / Testing] |
| Location | `[file-path:line-number]` |
| Component | [CLASS / METHOD / MODULE / COMPONENT] |
| Status | [OPEN / IN PROGRESS / RESOLVED / ACCEPTED RISK] |
| Confidence | [HIGH / MEDIUM / LOW] |

**Problem**

[Clearly explain what is wrong. Describe the actual behavior rather than making assumptions.]

**Evidence**

```java
// Add the smallest relevant code snippet here.
```

**Why This Is a Problem**

[Explain the technical reason this implementation is problematic.]

**Impact**

- Business impact: [Impact on users or business]
- Technical impact: [Impact on system behavior]
- Operational impact: [Impact on production, maintenance, or support]

**Recommended Solution**

[Describe the recommended change.]

**Suggested Implementation**

```java
// Add an example of the recommended implementation when useful.
```

**Validation Criteria**

- [ ] The issue is fixed.
- [ ] Relevant tests are added or updated.
- [ ] Existing behavior is not broken.
- [ ] Regression testing is completed.

**Related References**

- [Related file, documentation, PR, or architectural decision]

---

## 5. Additional Findings

Repeat the Finding section for each additional issue.

### Finding [F-002]: [SHORT_TITLE]

[Repeat the finding structure above.]

---

## 6. Positive Observations

Document good engineering decisions worth preserving.

| Area | Positive Observation | Why It Is Good |
|---|---|---|
| Architecture | [Observation] | [Reason] |
| Code quality | [Observation] | [Reason] |
| Performance | [Observation] | [Reason] |
| Security | [Observation] | [Reason] |
| Testing | [Observation] | [Reason] |

---

## 7. Risk Assessment

| Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|
| [Risk description] | [Low / Medium / High] | [Low / Medium / High] | [P0 / P1 / P2 / P3] | [Action] |

### Unresolved Risks

[List risks that remain after the review.]

### Accepted Risks

| Risk | Reason for Acceptance | Approved By |
|---|---|---|
| [Risk] | [Reason] | [Owner] |

---

## 8. Recommended Action Plan

| Priority | Action | Finding ID | Owner | Target Date | Status |
|---|---|---|---|---|---|
| P0 | [Action] | F-001 | [Owner] | [Date] | [Open] |
| P1 | [Action] | F-002 | [Owner] | [Date] | [Open] |
| P2 | [Action] | F-003 | [Owner] | [Date] | [Open] |

### Priority Definitions

- **P0:** Must be resolved before release. Critical security, data integrity, or system availability risk.
- **P1:** High-impact issue requiring resolution before or immediately after release, according to release policy.
- **P2:** Important improvement that should be addressed in the next planned iteration.
- **P3:** Low-priority improvement or technical debt.

---

## 9. Testing and Verification

### Tests Reviewed

| Test Type | Reviewed | Result | Notes |
|---|---|---|---|
| Unit tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |
| Integration tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |
| API tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |
| UI tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |
| Security tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |
| Performance tests | [YES / NO / N/A] | [PASS / FAIL / NOT RUN] | [Notes] |

### Commands Executed

| Command | Result | Notes |
|---|---|---|
| `[command]` | [PASS / FAIL / NOT RUN] | [Output or reason] |

### Verification Limitations

[Document anything that could not be verified, such as unavailable environments, missing credentials, external dependencies, or unexecuted tests.]

---

## 10. Review Conclusion

### Approval Decision

[APPROVED / APPROVED WITH CHANGES / CHANGES REQUIRED / BLOCKED]

### Conditions for Approval

1. [Condition, if applicable]
2. [Condition, if applicable]

### Remaining Work

- [ ] Critical findings resolved.
- [ ] High-severity findings resolved or explicitly accepted.
- [ ] Required tests passing.
- [ ] Security concerns addressed.
- [ ] Documentation updated where necessary.
- [ ] Follow-up review completed if required.

### Final Reviewer Comments

[Final engineering assessment and recommendation.]

---

## 11. AI Reviewer Instructions

When generating this report, the AI reviewer must follow these rules:

1. Inspect the actual source code and project structure before making findings.
2. Read the applicable project instructions and `PROJECT-PROFILE.md`.
3. Select and read relevant skills from `.agents/skills/` before reviewing.
4. Never invent bugs, vulnerabilities, performance issues, test results, or file references.
5. Every actionable finding must include evidence and a clear explanation.
6. Distinguish confirmed defects from potential risks and improvement suggestions.
7. Do not report personal style preferences as engineering defects.
8. Consider existing architecture and project conventions before recommending changes.
9. Recommend the smallest safe solution that addresses the root cause.
10. Consider backward compatibility, existing consumers, and regression risks.
11. Never claim tests passed unless they were actually executed and verified.
12. If a check could not be performed, explicitly mark it as NOT RUN or NOT VERIFIED.
13. Avoid duplicate findings. Combine related issues when appropriate.
14. Prioritize findings by actual risk, not by the number of issues.
15. Keep findings actionable, specific, and understandable to another engineer.

### Finding Quality Checklist

Before adding a finding, verify:

- [ ] Is the issue supported by actual code or reproducible evidence?
- [ ] Is the location accurate?
- [ ] Is the severity justified?
- [ ] Is the impact explained?
- [ ] Is the recommendation practical?
- [ ] Is the finding distinct from existing findings?
- [ ] Is uncertainty clearly stated?

---

_End of Engineering Review Report_
