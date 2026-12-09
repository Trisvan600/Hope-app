# Sprint 4 Planning Notes and Board

## 1. Task Information

- Task ID: S4-SM-01
- Scrum Master: Trisvan600
- Related issue: #235
- Original due: Sprint 4 Day 1
- Audit date: December 9, 2026
- Documentation status: Retrospective

## 2. Sprint Goal

Deliver the Sales and Reports modules,
integrate functionality from previous sprints,
and prepare the HOPE ERP system for final
testing, demonstration and project submission.

## 3. Sprint Scope

Sprint 4 focuses on:

- Sales transaction management.
- Sale headers and detail lines.
- Effective-date product pricing.
- Payment recording and outstanding balances.
- Report generation and filtering.
- Print and PDF export functionality.
- Role-based access and authorization.
- End-to-end and regression testing.
- Database review and release readiness.
- Final project documentation and evaluation.

Reference: Hope, Inc. ERP Student Guide,
Sections 2.5, 3.6, 3.7, 3.8 and 4.

## 4. Team Responsibilities and Task Allocation

| Role | Assigned Member | Planned Tasks |
|---|---|---:|
| Developer | Princealarcon | 8 |
| Database Administrator | migsjavierbiacolo21-cyber | 6 |
| Tester | ayangeii | 6 |
| UI/UX Designer | itsjoeymomma-cloud | 5 |
| Scrum Master | Trisvan600 | 5 |
| Total | | 30 |

Task allocation follows the revised
HOPE Sprint Task Plan.

## 5. Proposed Planning Priorities

| Priority | Work Item | Responsible Roles |
|---|---|---|
| Critical | Verify dependencies from previous sprints | DEV/DBA |
| Critical | Verify sales headers and detail lines | DEV/DBA |
| Critical | Validate historical prices and sales totals | DEV/DBA/TST |
| Critical | Verify payments and outstanding balances | DEV/DBA/TST |
| High | Verify report accuracy and consistency | DEV/DBA/TST |
| High | Verify server-side authorization | DEV/TST |
| High | Complete regression and end-to-end testing | TST |
| High | Review database migration readiness | DBA |
| High | Verify interface usability and consistency | UIX |
| High | Prepare release checklist and demo script | SM/Team |
| High | Collect actual peer evaluations | SM/Team |
| High | Complete final project report | SM |

These priorities are proposed retrospective
planning recommendations.

## 6. Functional Acceptance Targets

### Sales

- Transaction numbers are automatically generated.
- Customer and employee references are valid.
- Sale detail lines reference valid products.
- Unit prices reflect the effective sale date.
- Line totals equal quantity multiplied by price.
- Sale totals agree with applicable detail lines.
- Payments and outstanding balances are accurate.
- Status, Stamp and soft-delete rules are respected.

### Reports

The following seven reports require verification:

1. Top Customers.
2. Product Master List.
3. Top Products.
4. Active Employees.
5. All Employees.
6. Employee Job History.
7. Top Sales.

Applicable date filters, Top N selections,
employee selections, printing and PDF export
must be verified.

Report totals should reconcile with the
underlying sales and product records.

### Access Control

- Superadmin, Admin and User roles are tested.
- Users access only granted modules and actions.
- Unauthorized requests are rejected server-side.
- Inactive records and audit information follow
  the visibility rules in the ERP Student Guide.

These are acceptance targets, not verified
functional test results.

## 7. Dependencies from Previous Sprints

| Sprint | Dependency |
|---|---|
| Sprint 1 | Authentication, roles, rights and database foundation |
| Sprint 2 | Customer records, product records and price history |
| Sprint 3 | Employees, jobs, departments and job history |

Outstanding development tasks and regression
concerns must be investigated before release.

## 8. Sprint Board Assessment

Project:
https://github.com/users/Trisvan600/projects/1

December 9 repository and board snapshot:

| Metric | Count |
|---|---:|
| Repository issues | 124 |
| Repository pull requests | 122 |
| Total project board cards | 128 |
| Sprint 4 cards | 30 |

### Sprint 4 Board Status

| Status | Count |
|---|---:|
| Todo | 23 |
| In Progress | 1 |
| Done | 6 |
| Total | 30 |

All 30 planned Sprint 4 task cards are
represented in the sprint category.

The earlier repository audit identified
25 Sprint 4 tasks with matching merged PRs.

The difference between merged task coverage
and board status requires reconciliation.

The total project card count also requires
review to identify additional PR cards or
other non-task entries.

No task should be marked Done solely because
a matching PR exists.

## 9. Board Maintenance Plan

- Verify task IDs and sprint categories.
- Verify assigned members.
- Identify duplicate or unnecessary cards.
- Compare issue status with associated PRs.
- Verify teammate approval and issue linkage.
- Confirm relevant acceptance evidence.
- Update statuses only when supported by evidence.
- Retain unresolved tasks in appropriate statuses.

### Workflow

Todo -> In Progress -> Testing / Review -> Done

## 10. Scrum Master Schedule

| Task | Deliverable | Original Due |
|---|---|---|
| S4-SM-01 | Sprint planning notes and board | Day 1 |
| S4-SM-02 | Mid-sprint check and impediment log | Day 5 |
| S4-SM-03 | Release checklist and demo script | Day 8 |
| S4-SM-04 | Collect final peer evaluations | Day 9 |
| S4-SM-05 | Final review, retrospective and project report | Day 10 |

## 11. Definition of Done

A task should satisfy the following:

- Assigned task requirements are addressed.
- Relevant acceptance criteria are verified.
- Meaningful implementation or documentation
  is provided.
- Supporting evidence is included.
- Pull request is linked to the correct issue.
- Teammate approval is obtained.
- Review feedback is addressed where applicable.
- Pull request is merged into main.
- Project board status reflects verified completion.

## 12. Risks and Release Considerations

- Outstanding development functionality.
- Incomplete regression testing.
- Unresolved defects and retest requirements.
- Missing formal issue linkage.
- Missing teammate approval evidence.
- Inconsistent project board statuses.
- Database migration and deployment concerns.
- Outstanding Scrum Master documentation.
- Missing peer evaluation responses.

The Sprint 4 risk register in PR #245
provides supporting mitigation recommendations.

## 13. Supporting Evidence

- https://github.com/users/Trisvan600/projects/1
- https://github.com/Trisvan600/Hope-app/issues/235
- https://github.com/Trisvan600/Hope-app/pull/166
- https://github.com/Trisvan600/Hope-app/pull/179
- https://github.com/Trisvan600/Hope-app/pull/245
- https://github.com/Trisvan600/Hope-app/pull/246

## 14. Project References

- HOPE Sprint Task Plan (Revised).
- Hope, Inc. ERP Student Guide, October 2026.
- HOPE, Inc. ERP PR-Based Grading Sheet.

## 15. Documentation Limitations

This document reconstructs Sprint 4 planning
using the assigned task plan, ERP Student Guide
and available repository and board evidence.

Historical Day 1 meeting attendance,
team agreement and planning decisions
have not been independently verified.

Proposed priorities require team confirmation.

Board reconciliation and functional acceptance
remain subject to further verification.

The recorded board statistics reflect the
December 9 audit, not historical Day 1 status.

## 16. Completed Board Maintenance

Maintenance date: December 9, 2026.

| Metric | Before | After |
|---|---:|---:|
| Total project cards | 128 | 124 |
| Issue cards | 124 | 124 |
| Redundant PR cards | 4 | 0 |

### Removed Redundant Cards

| PR Card | Retained Task Issue |
|---|---|
| #34 | #17 |
| #8 | #29 |
| #242 | #24 |
| #243 | #209 |

### Completed Activities

- Identified and removed four redundant PR cards.
- Preserved all 124 original issue cards.
- Verified PR #243 as merged and approved.
- Added retrospective references between
  PR #243 and Issue #209.
- Moved Issue #209 from Todo to Testing / Review.
- Verified the final project board count.
- Preserved the original repository contribution history.

Issue #209 remains open pending acceptance
and formal linkage verification.

### Supporting Evidence

- https://github.com/Trisvan600/Hope-app/pull/243#issuecomment-7556808349
- https://github.com/Trisvan600/Hope-app/issues/209#issuecomment-7556812379

## 17. Sprint 4 Delivery Assessment

| Role | Planned | Merged | Merged and Approved | Merged, Approved and Linked |
|---|---:|---:|---:|---:|
| DEV | 8 | 8 | 2 | 0 |
| DBA | 6 | 6 | 6 | 5 |
| TST | 6 | 6 | 6 | 2 |
| UIX | 5 | 5 | 5 | 0 |
| SM | 5 | 0 | 0 | 0 |
| Total | 30 | 25 | 19 | 7 |

### Audit Findings

- Merged task coverage: 25/30 (83.3%).
- Merged and approved tasks: 19/30 (63.3%).
- Merged, approved and formally linked tasks:
  7/30 (23.3%).
- Twelve merged and approved tasks lack
  confirmed formal issue linkage.
- Six merged tasks lack confirmed approval.
- Five SM submissions were outstanding
  at the audit snapshot.

### Follow-Up Priorities

- Investigate missing formal issue linkage.
- Investigate missing approval evidence.
- Reconcile remaining task statuses.
- Verify functional acceptance evidence.
- Complete outstanding SM deliverables.

These concerns will be tracked through
S4-SM-02, the Sprint 4 impediment log.

Duplicate-card reconciliation is complete.
Remaining task status discrepancies and
functional acceptance require verification.

Repository checks do not independently
establish non-triviality or grading eligibility.
