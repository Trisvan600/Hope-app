# Sprint 4 Final Review, Retrospective and Project Report

**Task ID:** S4-SM-05
**Project:** HOPE App ERP System
**Sprint:** 4
**Assigned Role:** Scrum Master
**Prepared by:** Trisvan600
**Related Issue:** #239
**Prepared:** December 10, 2026
**Document Status:** Prepared for team review and approval

## 1. Purpose

This report consolidates the available Sprint 4 project evidence, including sprint deliverables, testing results, database review findings, outstanding issues, and retrospective observations.

It evaluates the project's documented progress and identifies remaining work before final acceptance and release.

This report is based on repository documents, GitHub issues, pull requests, and available test results. It does not claim that unverified activities, formal meetings, or team feedback occurred.

## 2. Sprint Overview

Sprint 4 focused on the sales and transaction workflow, payment and balance management, reporting, database support, interface design, and testing across the HOPE App ERP system.

The Scrum Master responsibilities included sprint planning, progress monitoring, impediment documentation, release preparation, peer evaluation collection, and final project reporting.

### 2.1 Sprint Objectives

- Support sales transactions and sale details.
- Implement payment recording and balance monitoring.
- Provide reports and reporting filters.
- Maintain database integrity and auditability.
- Improve interface consistency and usability.
- Verify application functionality through documented testing.
- Review project readiness and document remaining risks.

### 2.2 Team Responsibilities

The verified team roster from the Sprint 3 planning document identifies the following assigned roles:

| Role | Assigned Member |
|---|---|
| Developer | Princealarcon |
| Database Administrator | migsjavierbiacolo21-cyber |
| Tester | ayangeii |
| UI/UX Designer | itsjoeymomma-cloud |
| Scrum Master | Trisvan600 |

The roster is used as the available team reference. It does not independently establish individual performance or the completion of every assigned Sprint 4 task.

## 3. Sprint 4 Deliverables and Evidence

The following summarizes deliverables identified in the available repository and GitHub records.

### 3.1 Development

The Sprint 4 development scope included:

- Sales listing and transaction creation.
- Sale detail management and price-as-of-date behavior.
- Payment recording.
- Balance views.
- Reporting functionality.
- Sales soft delete and restore.
- Audit log viewer.

The corresponding development issues are recorded in the repository, including Issues #215 to #222.

This report does not independently certify that every development acceptance criterion has passed. Final acceptance should be based on the corresponding implementation, testing evidence, and reviewed pull requests.

### 3.2 Database Administration

The Sprint 4 database deliverables included sales queries, payment and balance views, report queries, audit log queries, delete-rule verification, and the final database review.

The final database review (S4-DBA-06, Issue #153) documented these findings:

- A local PostgreSQL 17 database was successfully rebuilt from the repository migrations.
- The rebuild applied 20 migration files.
- The rebuilt database contained 21 tables, 25 views, 45 indexes, 80 triggers, and 51 functions.
- A local backup and restore test was performed.
- The restore recovered all 21 tables.
- The restore process reported a harmless existing-public-schema error, which remains a technical improvement item.

**Important database limitations:**

- Production migration history differs from the repository migration history.
- Several migrations applied in production are not recorded in the repository's current migration history.
- The review explicitly warns against running `npm run migrate` on production until the migration baseline is reconciled.
- Production schema objects and repository assumptions still require comparison.
- A soft-delete trigger discrepancy remains unresolved.
- Migration numbering and duplicate prefixes should be cleaned up.
- The restore script and migration SSL configuration need improvement.

The successful local rebuild is useful verification evidence, but it is not proof that production migration deployment is safe.

### 3.3 Testing

The final Sprint 4 test sign-off report (S4-TST-06, Issue #229) recorded the following results:

| Testing Area | Total | Passed | Failed | Not Run |
|---|---:|---:|---:|---:|
| Sales transaction and price-as-of-date | 17 | 7 | 0 | 10 |
| Payment and balance | 12 | 7 | 0 | 5 |
| Reports | 21 | 11 | 0 | 10 |
| End-to-end flow | 11 | 6 | 0 | 5 |
| Regression across all modules | 20 | 15 | 0 | 5 |
| **Total** | **81** | **46** | **0** | **35** |

All 46 test cases that were executed passed. However, 35 cases were not run.

The report recorded the following bug status:

| Bug | Severity | Status |
|---|---|---|
| BUG-01 | High | Fixed and verified |
| BUG-02 | Low | Fixed and verified |
| BUG-03 | Medium | Open; fix not submitted and retest not run |

BUG-03 concerns Add, Edit, and Delete controls being visible to a user with View-only customer permissions. The expected behavior is that these controls should not be available to a View-only user.

No new bugs were found in the Sprint 4 test cases that were executed.

**Testing assessment:** Conditional sign-off only. The 35 untested cases and unresolved BUG-03 prevent a claim of complete testing clearance.

### 3.4 UI/UX Design

The available GitHub records identify merged UI/UX pull requests for the following Sprint 4 deliverables:

- PR #172 — Sales entry and line-item wireframes.
- PR #180 — Payment and balance screen wireframes.
- PR #181 — Report screens and audit-viewer design.
- PR #182 — High-fidelity mockups and handoff notes.
- PR #183 — Final UI consistency and usability pass.

These pull requests are recorded as merged and approved in the available PR inventory.

### 3.5 Testing Documentation

The available PR records identify the following merged testing deliverables:

- PR #173 — Sales transaction and price-as-of-date test cases.
- PR #174 — Payment and balance test cases.
- PR #175 — Report test cases.
- PR #176 — End-to-end test cases.
- PR #177 — Regression test cases.
- PR #179 — Final test sign-off report.

The final test report remains the source of the testing totals and limitations presented in this document.

### 3.6 Scrum Master Deliverables

The Sprint 4 Scrum Master submissions are:

| Task | Issue | Pull Request | Current Status |
|---|---:|---:|---|
| Sprint planning notes and board | #235 | #247 | Open; review required |
| Mid-sprint check and impediment log | #236 | #251 | Open; review required |
| Release checklist and demo script | #237 | #252 | Open; review required |
| Final peer evaluation collection | #238 | #253 | Open; review required |
| Final review and retrospective report | #239 | This report | To be submitted |

The first four PRs are linked to their corresponding issues. They have not yet received the required approval or been merged according to the checked PR status.

The peer evaluation document provides a collection framework and response tracker. Actual peer evaluation submissions have not been verified and remain pending.

## 4. Project Review and Release Readiness

Based on the available evidence, Sprint 4 produced documented implementation, database, design, and testing deliverables.

However, the project should not yet be described as fully cleared for final release.

### 4.1 Outstanding Testing Work

The following 35 test cases remain unexecuted according to the final sign-off report:

- S4-TST-01: SAL-02, SAL-03, SAL-06, SAL-10, SAL-11, SAL-12, PAD-02, PAD-03, PAD-04, PAD-05.
- S4-TST-02: BAL-05, PAY-01, PAY-02, PAY-06, PAY-07.
- S4-TST-03: RPT-02, RPT-06, RPT-07, RPT-08, RPT-11, RPT-13, RPT-14, RPT-17, RPT-18, RPT-21.
- S4-TST-04: E2E-01, E2E-06, E2E-07, E2E-10, E2E-11.
- S4-TST-05: REG-16, REG-17, REG-18, REG-19, REG-20.

### 4.2 Outstanding Defects and Technical Risks

1. BUG-03 requires a submitted fix and successful retest.
2. Production migration history must be reconciled before production migration commands are run.
3. Production database schema differences require further verification.
4. The soft-delete trigger discrepancy remains unresolved.
5. The restore script should handle the existing public schema without reporting an error.
6. Migration filenames and numbering should be standardized.
7. The remaining unexecuted test cases need to be completed or formally assessed.

### 4.3 Review and Approval Status

The checked Scrum Master PRs #247, #251, #252, and #253 remain open and require teammate review.

A submitted PR is not equivalent to an approved or merged deliverable. Issue closure and project board completion should follow the team's review and acceptance process.

## 5. Sprint 4 Retrospective

The following observations are based on the available project records and documented work. They are proposed retrospective findings, not direct quotations or confirmed feedback from individual team members.

### 5.1 What Went Well

- Sprint deliverables were documented across development, database, testing, UI/UX, and Scrum Master responsibilities.
- Testing results were consolidated into a final sign-off report.
- The executed test cases recorded no failures.
- Database rebuild and backup/restore procedures were documented.
- UI/UX and testing deliverables have corresponding merged pull requests.
- Sprint planning, mid-sprint monitoring, and release preparation were documented.
- Project tracking and Issue-to-PR references were maintained through GitHub.

### 5.2 What Needs Improvement

- Testing coverage was incomplete because 35 cases were not executed.
- BUG-03 remained unresolved and unverified.
- Production and repository migration histories were not fully synchronized.
- Database differences and assumptions require further review.
- Some Scrum Master submissions remain awaiting teammate review.
- Peer evaluation responses have not yet been verified.
- Task completion should be supported by acceptance criteria and evidence rather than submission alone.
- Outstanding work and risks should be communicated clearly before release.

### 5.3 Lessons Learned

- Test execution status should be monitored throughout the sprint instead of being assessed only at the end.
- Production database changes require a verified migration plan and baseline.
- Pull requests should reference their corresponding Issues.
- Review and approval time should be included in sprint planning.
- Technical risks should be documented with clear owners and follow-up actions.
- Retrospective feedback should be collected directly from team members and distinguished from repository-based observations.

## 6. Recommended Improvement Action Plan

| Action | Suggested Responsible Role | Expected Result |
|---|---|---|
| Execute the 35 remaining test cases | Tester | Improved test coverage |
| Submit and retest the BUG-03 fix | Developer and Tester | Verified access control |
| Reconcile production migration history | DBA and Developer | Safer migration planning |
| Verify production schema assumptions | DBA | Reduced database risk |
| Resolve the soft-delete trigger discrepancy | DBA and Developer | Consistent delete behavior |
| Improve migration and restore scripts | DBA and Developer | More reliable database maintenance |
| Review and approve outstanding Scrum Master PRs | Assigned teammates | Accepted documentation |
| Collect final peer evaluations | Scrum Master and team | Completed feedback collection |
| Update Issues and Project Board after acceptance | Scrum Master and task owners | Accurate project tracking |

These actions are recommendations for team review. They should not be treated as completed assignments until confirmed.

## 7. Definition of Done and Final Acceptance

A Sprint 4 deliverable should be considered complete when:

- Its requirements and acceptance criteria are satisfied.
- Supporting implementation or documentation is available.
- Applicable testing or verification has been completed.
- Known limitations and unresolved defects are documented.
- The corresponding pull request has received teammate approval.
- The pull request has been merged.
- The related GitHub Issue and Project Board status have been updated.

Final project acceptance should also consider the unresolved testing, access-control, and database risks described in this report.

## 8. Overall Project Assessment

Sprint 4 produced substantial documented work across the HOPE App ERP system.

The available records confirm:

- 46 executed test cases passed, with no failures recorded.
- 35 test cases remain unexecuted.
- BUG-01 and BUG-02 were fixed and verified.
- BUG-03 remains open.
- The local database rebuild and backup/restore procedures were documented as successful, subject to the limitations in the database review.
- Multiple UI/UX and testing pull requests were merged and approved.
- Four Scrum Master Sprint 4 submissions remain awaiting review.

**Overall assessment: Substantial progress, with final acceptance and release readiness still conditional.**

The remaining testing, defect resolution, database safeguards, peer evaluation collection, and pull request approvals should be addressed before the project is declared fully complete.

## 9. References and Verification Evidence

- Repository: https://github.com/Trisvan600/Hope-app
- Sprint Planning Board: https://github.com/users/Trisvan600/projects/1
- Sprint 4 Final Test Sign-Off: `S4-TST-06_final_sign_off_report.md`
- Sprint 4 Final Database Review: `docs/S4-DBA-06_final_db_review.md`
- Sprint 4 Planning: PR #247
- Sprint 4 Mid-Sprint Check: PR #251
- Sprint 4 Release Checklist: PR #252
- Sprint 4 Peer Evaluation Framework: PR #253
- Sprint 4 UI/UX PRs: #172, #180, #181, #182, #183
- Sprint 4 Testing PRs: #173, #174, #175, #176, #177, #179
- Related Scrum Master Issues: #235, #236, #237, #238, #239

## 10. Final Status

This report was prepared on December 10, 2026, using the available repository and GitHub records.

The report is submitted for teammate review and approval. Direct team retrospective feedback and final peer evaluation responses remain pending confirmation.

**Prepared by:** Trisvan600
**Role:** Scrum Master
**Related Issue:** #239
**Status:** Prepared for review
