# BUG-01: Main page has no sidebar or module tiles

| Field | Details |
|-------|---------|
| GitHub Issue | #62 |
| Related task | S1-DEV-08 (Issue #16, PR #6) |
| Found by | Ariah (Tester) |
| Date found | 11/09/2026 |
| Branch tested (bug found) | s1-dev-08-main-page |
| Account used (bug found) | Admin test account (role only) |
| Responsible developer | Prince (Developer) |
| Severity | High |
| Date retested | 11/11/2026 |
| Branch tested (retest) | main |
| Account used (retest) | Super Admin test account (role only) |
| Status | Fixed and verified (11/11/2026) |

## Steps to reproduce
1. Run `npm run dev` on branch `s1-dev-08-main-page` and open the login page.
2. Log in with the Admin test account.
3. Look at the main page after login.

## Expected
The main page shows a role-sensitive sidebar and module tiles, as described in Issue #16.

## Actual
The page only shows a welcome message, an account card and a Log out button. The automated smoke test SMOKE-03 fails because no navigation element is found.

## Before the fix
The screenshot is attached in Issue #62. It shows the "Midterm App" header with only the welcome message and the account card.

## Retest
1. Start the app on branch `main`.
2. Log in with the Super Admin test account.
3. Look at the main page.

Result: The Overview page shows a sidebar (Overview, Products, Customers, Users, Pending Approvals), summary tiles (Total users, Pending approvals, Customers, Products) and shortcut buttons (Review approvals, Manage users, Customers, Products). The bug is fixed.

## After the fix
Overview page with the sidebar and tiles (name and email covered):

![Overview page with sidebar and module tiles](BUG-01_sidebar-tiles-retest.png)
