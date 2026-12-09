# Sprint 3 Velocity Update and Sprint 4 Risk Register

## Task Information
- Task ID: S3-SM-04
- Scrum Master: Trisvan600
- Related issue: #213
- Original due: Sprint 3 Day 8
- Audit date: December 9, 2026
- Documentation status: Retrospective

## Objective

Assess sprint delivery progress, identify
completion gaps, and document risks affecting
Sprint 4 delivery and final release readiness.

## Sprint Delivery Metrics

| Sprint | Planned | Merged | Approved and Merged | Formally Linked and Approved and Merged |
|---|---:|---:|---:|---:|
| Sprint 1 | 30 | 28 | 25 | 11 |
| Sprint 2 | 30 | 29 | 29 | 9 |
| Sprint 3 | 30 | 24 | 20 | 2 |
| Sprint 4 | 30 | 25 | 19 | 7 |
| Total | 120 | 106 | 93 | 29 |

## Completion Rates

| Sprint | Merged Task Completion |
|---|---:|
| Sprint 1 | 93.3% |
| Sprint 2 | 96.7% |
| Sprint 3 | 80.0% |
| Sprint 4 | 83.3% |
| Overall | 88.3% |

## Velocity Assessment

The first three sprints have a combined total
of 81 tasks with merged PRs.

Average retrospective throughput:
81 / 3 = 27 tasks per sprint.

This is a task-count throughput indicator,
not historical story-point velocity.

Sprint 3 has six tasks without matching merged
PRs at the audit snapshot. Three belong to the
Developer and three to the Scrum Master.

The figures reflect current repository records,
including retrospective submissions. Historical
Day 8 velocity and sprint-end completion dates
have not been reconstructed.

## Sprint 4 Risk Register

| ID | Risk | Likelihood | Impact | Owner | Proposed Mitigation |
|---|---|---|---|---|---|
| R01 | Unresolved DEV carryover | High | High | DEV | Verify functionality and replacement PRs |
| R02 | Incomplete regression testing | High | High | TST | Execute remaining cases and record results |
| R03 | BUG-03 unresolved | Medium | High | DEV/TST | Investigate and retest REG-18 |
| R04 | Missing formal PR linkage | High | High | SM/Team | Audit task references and preserve evidence |
| R05 | Missing approval evidence | High | High | Team | Verify review records |
| R06 | Production migration inconsistency | Medium | High | DBA | Validate migration history before deployment |
| R07 | Outstanding SM deliverables | High | High | SM | Complete task-linked documentation |
| R08 | Release readiness not fully verified | High | High | Team | Complete release checklist and demo validation |
| R09 | Missing peer evaluation evidence | Medium | Medium | SM/Team | Collect actual teammate evaluations |

## Testing Risk Evidence

The final tester sign-off in PR #179 reports:

- Total test cases: 81
- Passed: 46
- Failed: 0
- Not run: 35

Reported execution coverage:
46 / 81 = 56.8%.

Zero failures among executed cases does not
establish that all required functionality passed.

The remaining cases and BUG-03 regression
retest require verification.

## Database Risk Evidence

PR #166 documents migration consistency concerns
and warns against running the migration command
on production without reconciliation.

The DBA reported successful local migration
testing. Production readiness requires separate
verification and authorization.

## Monitoring Plan

- Review unresolved risks with assigned members.
- Prioritize functional and deployment blockers.
- Track remaining testing and approval evidence.
- Maintain task and PR traceability.
- Update risk status when evidence is available.
- Escalate unresolved release blockers.

## Supporting Evidence

- Repository audit dated December 9, 2026
- https://github.com/users/Trisvan600/projects/1
- https://github.com/Trisvan600/Hope-app/pull/166
- https://github.com/Trisvan600/Hope-app/pull/179
- https://github.com/Trisvan600/Hope-app/pull/244

## Documentation Note

The metrics are based on a repository audit
matching task IDs, merge states, review decisions,
and formal issue references.

They do not independently establish code quality,
historical sprint velocity, or grading eligibility.

Risk ratings and mitigation actions are proposed
retrospectively. Testing and database findings
are attributed to teammate reports rather than
independent Scrum Master verification.
