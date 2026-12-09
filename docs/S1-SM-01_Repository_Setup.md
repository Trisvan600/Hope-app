
# S1-SM-01 — Repository Setup and Verification

## Task Information

- Task ID: S1-SM-01
- Sprint: 1
- Role: Scrum Master
- Responsible member: Trisvan600
- Related issue: #32
- Repository: HOPE ERP (Hope-app)

## Objective

Establish and maintain a structured repository workflow
for team collaboration, task tracking, pull requests,
and code reviews.

## Branch Protection

The main branch is protected through active GitHub
rulesets.

The current effective configuration includes:

- Pull requests required before merging.
- At least one approving review required.
- Stale approvals dismissed when new commits are pushed.
- Review conversations resolved before merging.
- Force pushes blocked.
- Branch deletion restricted.

## Repository Templates

### Task Issue Template

Location: `.github/ISSUE_TEMPLATE/task.md`

Includes task identification, description, acceptance
criteria, assigned role, sprint deadline, expected
deliverables, evidence, and Definition of Done.

### Bug Report Template

Location: `.github/ISSUE_TEMPLATE/bug_report.md`

Includes bug description, reproduction steps, expected
behavior, screenshots, and related task identification.

The existing template was inspected and retained.

### Pull Request Template

Location: `.github/pull_request_template.md`

Includes task identification, issue linkage, summary
of changes, self-check results, supporting evidence,
and Definition of Done.

## Valid Pull Request Requirements

Based on the project grading criteria, a valid PR must:

1. Be merged.
2. Be linked to a corresponding issue.
3. Be approved by a teammate.
4. Contain meaningful, non-trivial contributions.

## Team Workflow

1. Create or locate the corresponding task issue.
2. Assign the responsible team member.
3. Create a task-specific branch.
4. Implement the assigned deliverable.
5. Perform a self-check and collect evidence.
6. Open a pull request linked to the issue.
7. Request teammate review and approval.
8. Resolve outstanding review conversations.
9. Merge the approved pull request into main.
10. Verify the issue and project board status.

## Verification Results

- [x] Active branch protection inspected.
- [x] One approving review requirement verified.
- [x] Stale approval dismissal enabled and verified.
- [x] Conversation resolution enabled and verified.
- [x] Task issue template inspected and improved.
- [x] Bug report template inspected.
- [x] Pull request template improved.
- [ ] Repository improvements reviewed by a teammate.
- [ ] Repository improvements merged into main.

## Supporting References

- Original task issue:
  https://github.com/Trisvan600/Hope-app/issues/32

- Repository rulesets:
  https://github.com/Trisvan600/Hope-app/rules

## Completion Note

The original repository setup was completed during
Sprint 1, and Issue #32 was closed.

This follow-up documents the current configuration
and subsequent improvements to repository protection
and template consistency. It does not change the
original Sprint 1 submission history.
