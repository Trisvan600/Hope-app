# Sprint 4 Final Test Sign-Off Report (S4-TST-06)

Tester: Ariah | Date: 12/07/2026
Testing done: 12/03/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account and a new test user with the Admin role (roles only)
This report covers the Sprint 4 testing (S4-TST-01 to S4-TST-05).

## 1. Test summary
| Task | Area | Total | Passed | Failed | Not run | Results file |
|------|------|-------|--------|--------|---------|--------------|
| S4-TST-01 | Sales transaction and price-as-of-date | 17 | 7 | 0 | 10 | `S4-TST-01_sales_test_cases.md` |
| S4-TST-02 | Payment and balance | 12 | 7 | 0 | 5 | `S4-TST-02_payment_balance_test_cases.md` |
| S4-TST-03 | Reports | 21 | 11 | 0 | 10 | `S4-TST-03_report_test_cases.md` |
| S4-TST-04 | End-to-end flow | 11 | 6 | 0 | 5 | `S4-TST-04_end_to_end_test_cases.md` |
| S4-TST-05 | Regression across all modules | 20 | 15 | 0 | 5 | `S4-TST-05_regression_test_cases.md` |
| Total | | 81 | 46 | 0 | 35 | |

46 of the 46 cases that were run passed. 35 cases are not run.

## 2. Bug list
| Bug | Sprint found | Severity | Reported to | Issue | Fix submitted | Retest | Result |
|-----|--------------|----------|-------------|-------|---------------|--------|--------|
| BUG-01 | 1 | High | Prince (Developer) | #62 | Yes | 2026-11-11 | Fixed and verified |
| BUG-02 | 1 | Low | Prince (Developer) | #63 | Yes | 2026-11-11 | Fixed and verified |
| BUG-03 | 3 | Medium | Prince (Developer) | GitHub Issue: "Customers page shows Add, Edit and Delete buttons to a User with View-only rights" | No | Not run (S4-TST-05, REG-18) | Open |

No new bugs were found in the Sprint 4 cases that were run.

## 3. Fix verification
- BUG-01 and BUG-02 were retested in Sprint 2 and are fixed and verified (see S2-TST-06).
- BUG-03 is open. The retest case REG-18 in S4-TST-05 is not run. The expected result is no + Add customer button and no Edit or Delete buttons for a user with only View ticked for Customers.

## 4. Cases not run
| Task | Case IDs |
|------|----------|
| S4-TST-01 | SAL-02, SAL-03, SAL-06, SAL-10, SAL-11, SAL-12, PAD-02, PAD-03, PAD-04, PAD-05 |
| S4-TST-02 | BAL-05, PAY-01, PAY-02, PAY-06, PAY-07 |
| S4-TST-03 | RPT-02, RPT-06, RPT-07, RPT-08, RPT-11, RPT-13, RPT-14, RPT-17, RPT-18, RPT-21 |
| S4-TST-04 | E2E-01, E2E-06, E2E-07, E2E-10, E2E-11 |
| S4-TST-05 | REG-16, REG-17, REG-18, REG-19, REG-20 |

## 5. Remaining issues
- BUG-03 is open until the fix is submitted and retested.
- The 35 cases listed above are not tested yet. If a bug is found in them, it will be written as a GitHub Issue (Tester Guide, section 7) and added to this report.

## 6. Sign-off
Sprint 4 testing covered sales, payments, reports, the end-to-end flow and regression across all modules. All 46 cases that were run passed. Sign-off status: conditional, with BUG-03 open and 35 cases not run.
