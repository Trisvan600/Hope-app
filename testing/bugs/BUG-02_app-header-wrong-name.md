# BUG-02: App header shows "Midterm App"

| Field | Details |
|-------|---------|
| GitHub Issue | #63 |
| Related task | S1-DEV-08 (Issue #16, PR #6) |
| Found by | Ariah (Tester) |
| Date found | 11/09/2026 |
| Branch tested (bug found) | s1-dev-08-main-page |
| Account used (bug found) | Admin test account (role only) |
| Responsible developer | Prince (Developer) |
| Severity | Low |
| Date retested | 11/11/2026 |
| Branch tested (retest) | main |
| Account used (retest) | Super Admin test account (role only) |
| Status | Fixed and verified (11/11/2026) |

## Steps to reproduce
1. Run `npm run dev` on branch `s1-dev-08-main-page`.
2. Log in with the Admin test account.
3. Look at the header at the top left.

## Expected
The header shows the HOPE App name.

## Actual
The header at the top left says "Midterm App" instead of the HOPE App name.

## Before the fix
The screenshot is attached in Issue #63. It shows "Midterm App" in the header above the welcome message.

## Retest
1. Start the app on branch `main` and open the login page. Look at the header.
2. Log in with the Super Admin test account and look at the sidebar header.

Result: The login page header shows "Hope" and the sidebar header shows "HopeApp". "Midterm App" no longer appears. The bug is fixed.

## After the fix
Top: sidebar header "HopeApp". Bottom: login page header "Hope" (name and email covered):

![Sidebar header and login page header after the fix](BUG-02_hope-login-retest.png)
