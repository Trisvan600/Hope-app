# BUG-03: Customers page shows Add, Edit and Delete buttons to a User with View-only rights

| Field | Details |
|-------|---------|
| GitHub Issue | #178 (open). An earlier Issue for the same bug, #164, was closed when PR #162 was merged. The bug is not fixed, so #178 is the one to follow. |
| Related task | S3-TST-04, test case PRM-08 (PR #162) |
| Found by | Ariah (Tester) |
| Date found | 12/03/2026 |
| Branch tested | main |
| Account used | User test account with View-only rights (role only) |
| Responsible developer | Prince (Developer) |
| Severity | Medium |
| Status | Open |

## Steps to reproduce
1. Log in as Super Admin and click Users.
2. Click Rights on the User test account. Only View is ticked for Customers. Click Save rights.
3. Log out and log in as that User.
4. Click Customers in the menu.

## Expected
The customer list is shown with no + Add customer button and no Edit or Delete buttons.

## Actual
The customer list shows the + Add customer button and an Edit and a Delete button on every row.

## Evidence
Customers page as the User (names and emails covered):

![Customers page as the User with View-only rights](BUG-03_customers-buttons.png)

Rights dialog with only View ticked (name covered):

![Rights dialog with only View ticked](BUG-03_rights-view-only.png)

## Retest
- Retest case: S4-TST-05, REG-18 (Not run, waiting for the fix).
- After Prince submits the fix, repeat the steps above on the fixed build. If the + Add customer, Edit and Delete buttons are gone, mark this bug "Fixed and verified" and close Issue #178. If they still show, reopen it and tell Prince.
