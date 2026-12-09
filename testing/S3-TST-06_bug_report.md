# Sprint 3 Bug Report and Fix Verification (S3-TST-06)

Tester: Ariah 
Date: 11/20/2026
Branch tested: main
Account used: User test account with View-only rights (role only)

## 1. Summary
- Bugs found in Sprint 3 testing: 1 (BUG-03, severity Medium, status Open).
- BUG-03 was found while running S3-TST-04 (case PRM-08).
- No other bugs were found in the test cases that were run in S3-TST-01 to S3-TST-05.
- Cases marked "Not run" are not tested yet, so this does not mean the rest of the app is free of bugs.

## 2. Bug list
| Bug | Severity | Reported to | Issue | Fix submitted | Retest | Result |
|-----|----------|-------------|-------|---------------|--------|--------|
| BUG-03 | Medium | Prince (Developer) | GitHub Issue: "Customers page shows Add, Edit and Delete buttons to a User with View-only rights" | No | After the fix | Open |

## 3. BUG-03: Customers page shows Add, Edit and Delete buttons to a User with View-only rights
- **Related test case:** S3-TST-04, PRM-08
- **Responsible developer:** Prince (Developer)
- **Severity:** Medium
- **Reported:** Sprint 3, tagged to Prince in the Issue
- **Steps to reproduce:**
  1. Log in as Super Admin and click Users.
  2. Click Rights on the User test account and check that only View is ticked for Customers. Click Save rights.
  3. Log out and log in as that User.
  4. Click Customers in the menu.
- **Expected:** The customer list is shown with no + Add customer button and no Edit or Delete buttons.
- **Actual:** The customer list shows the + Add customer button and an Edit and a Delete button on every row.
- **Evidence:** `S3-TST-06_BUG-03_customers-buttons.png` (Customers page as the User) and `S3-TST-06_BUG-03_rights-view-only.png` (rights dialog with only View ticked)
- **Status:** Open

## 4. Fix verification
| Bug | Severity | Reported to | Fix submitted | Retest date | Result |
|-----|----------|-------------|---------------|-------------|--------|
| BUG-03 | Medium | Prince | No | After the fix | Open, to be retested |

Earlier bugs: the two Sprint 1 bugs (Issues #62 and #63) were retested in Sprint 2 and are fixed and verified (see S2-TST-06).

## 5. Remaining issues
- BUG-03 is open until the fix is submitted and retested.
- Untested cases remain in S3-TST-01 to S3-TST-05 (marked "Not run").
