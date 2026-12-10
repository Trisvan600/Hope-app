# Sprint 4 Release Checklist and Demo Script (S4-SM-03)

**Role:** Scrum Master  
**Sprint:** Sprint 4  
**Related Issue:** #237  
**Prepared:** December 10, 2026  
**Application:** HOPE App ERP

---

## 1. Purpose

This document provides the Sprint 4 release-readiness checklist and a demonstration guide for the HOPE App ERP. It summarizes the available testing evidence, identifies unresolved issues, and provides an organized sequence for presenting the Sprint 4 modules.

The release decision is based on the final test sign-off report, S4-TST-06.

## 2. Testing Summary

Testing was completed on December 3, 2026. The final sign-off report was prepared by Ariah on December 7, 2026.

| Test Area | Total Cases | Passed | Failed | Not Run |
|---|---:|---:|---:|---:|
| Sales transaction and price-as-of-date | 17 | 7 | 0 | 10 |
| Payment and balance | 12 | 7 | 0 | 5 |
| Reports | 21 | 11 | 0 | 10 |
| End-to-end flow | 11 | 6 | 0 | 5 |
| Regression across modules | 20 | 15 | 0 | 5 |
| **Total** | **81** | **46** | **0** | **35** |

**Testing result:** All 46 executed test cases passed. No failures were recorded among the executed cases. However, 35 cases remain untested.

**Current sign-off:** CONDITIONAL.

## 3. Release Readiness Checklist

### A. Testing and Quality Assurance

- [x] Final Sprint 4 test sign-off report is available.
- [x] Sales transaction and price-as-of-date testing was conducted.
- [x] Payment and balance testing was conducted.
- [x] Report testing was conducted.
- [x] End-to-end testing was conducted.
- [x] Regression testing was conducted.
- [ ] Complete the 35 test cases that were not run.
- [ ] Review and document the results of the remaining test cases.
- [ ] Confirm that unresolved defects have been addressed or formally accepted.

### B. Bug and Regression Verification

- [x] BUG-01 was previously fixed and verified.
- [x] BUG-02 was previously fixed and verified.
- [ ] Resolve BUG-03.
- [ ] Execute S4-TST-05 regression case REG-18.
- [ ] Verify that a Customers user with View-only permission cannot see Add, Edit, or Delete controls.
- [ ] Update the bug report and testing sign-off after verification.

**Outstanding defect:** BUG-03 remains open. Its fix has not been submitted, and REG-18 has not been run.

### C. Application and Demonstration Preparation

- [ ] Confirm the application starts successfully in the demonstration environment.
- [ ] Prepare the Super Admin test account.
- [ ] Prepare the test user with the Admin role.
- [ ] Prepare appropriate demonstration records and data.
- [ ] Confirm that the relevant Sprint 4 screens are accessible.
- [ ] Prepare screenshots or other supporting evidence.
- [ ] Ensure that no real passwords or sensitive account information appear in the presentation.

### D. Documentation and Release Approval

- [x] Sprint 4 testing results are documented.
- [x] Outstanding test cases are identified.
- [x] Outstanding BUG-03 issue is documented.
- [ ] Complete outstanding testing and regression verification.
- [ ] Obtain final tester confirmation.
- [ ] Obtain team approval for the release decision.
- [ ] Record the final release decision.

## 4. Outstanding Test Cases

The following test cases remain unrun according to S4-TST-06:

| Test Area | Unrun Case IDs |
|---|---|
| Sales | SAL-02, SAL-03, SAL-06, SAL-10, SAL-11, SAL-12, PAD-02, PAD-03, PAD-04, PAD-05 |
| Payment and Balance | BAL-05, PAY-01, PAY-02, PAY-06, PAY-07 |
| Reports | RPT-02, RPT-06, RPT-07, RPT-08, RPT-11, RPT-13, RPT-14, RPT-17, RPT-18, RPT-21 |
| End-to-End | E2E-01, E2E-06, E2E-07, E2E-10, E2E-11 |
| Regression | REG-16, REG-17, REG-18, REG-19, REG-20 |

These cases must not be treated as passed until they have actually been executed and their results recorded.

## 5. Release Decision

**Current status: CONDITIONAL — NOT YET CLEARED FOR FINAL RELEASE.**

The executed tests recorded 46 passes and zero failures. However, the remaining 35 test cases have not been executed, and BUG-03 is still open.

Before final release approval:

1. Complete the remaining test cases.
2. Resolve BUG-03 and execute REG-18.
3. Review the updated testing evidence.
4. Obtain final confirmation from the tester and project team.

The team should not declare the application fully release-ready until these outstanding items have been reviewed and an authorized release decision has been recorded.

---

## 6. Sprint 4 Demonstration Script

**Suggested duration:** 8–12 minutes  
**Environment recorded in the tester report:** http://localhost:5173  
**Test accounts recorded:** Super Admin test account and a new test user with the Admin role.

The following sequence is a presentation guide based on the Sprint 4 testing scope. Demonstrate only screens and functions available in the current application build.

### Part 1 — Introduction (1 minute)

**What to say:**

"Good day, everyone. Today, I will present the Sprint 4 features of our HOPE App ERP. This sprint focuses on sales transactions, payments and balances, reports, and the integration of these functions into the overall application."

### Part 2 — Sales Transaction (2 minutes)

**What to demonstrate:**

1. Open the Sales section.
2. Show the sales list.
3. Open the sales transaction interface.
4. Demonstrate creating a sale and adding line items, if available in the current build.
5. Show the price-as-of-date functionality, if available.

**What to say:**

"The Sales module handles sales transactions and their corresponding line items. It also includes the price-as-of-date functionality, which is part of the Sprint 4 testing scope."

### Part 3 — Payments and Balances (2 minutes)

**What to demonstrate:**

1. Open the payment and balance screens.
2. Show the available balance information.
3. Open the payment interface.
4. Demonstrate the payment flow using prepared test data, if available.

**What to say:**

"This section focuses on tracking balances and recording payments. These functions help users monitor payment information and the remaining balances associated with transactions."

### Part 4 — Reports (2 minutes)

**What to demonstrate:**

1. Open the Reports section.
2. Show the available report list and results.
3. Demonstrate the date-range filter, if available.
4. Show the Top N and totals functionality, if available.
5. Demonstrate Print or Save as PDF, if available.

**What to say:**

"The Reports module provides access to report results and supports reviewing information using available filters and summary options. It also includes print and PDF output functionality within the tested scope."

### Part 5 — End-to-End Workflow (2 minutes)

**What to demonstrate:**

1. Present the relationship between a sales transaction and its payment information.
2. Show the corresponding balance information.
3. Open the relevant report to demonstrate how transaction information can be reviewed.
4. Explain the overall workflow using prepared test records.

**What to say:**

"This part demonstrates how the Sprint 4 modules relate to one another. Sales, payments, balances, and reports support the overall transaction workflow of the application."

### Part 6 — Regression and Access Control (1 minute)

**What to demonstrate:**

1. Explain that regression testing covered the existing application modules.
2. Show the available user and permission interface, if appropriate.
3. Identify BUG-03 as an outstanding issue.
4. Explain that REG-18 remains untested.

**What to say:**

"Regression testing was also conducted to check existing application functions. One issue remains open involving View-only permissions on the Customers page. This still requires a fix and retesting before final release approval."

### Part 7 — Closing (1 minute)

**What to say:**

"To summarize, Sprint 4 testing recorded 46 passed cases and zero failed cases, while 35 cases remain untested. The current sign-off is conditional because BUG-03 remains open. The remaining tests and issue verification must be completed before final release approval. Thank you."

---

## 7. Supporting Documents

The following documents provide the supporting Sprint 4 evidence:

- `S4-TST-06_final_sign_off_report.md`
- `testing/S4-TST-01_sales_test_cases.md`
- `testing/S4-TST-02_payment_balance_test_cases.md`
- `testing/S4-TST-03_report_test_cases.md`
- `testing/S4-TST-04_end_to_end_test_cases.md`
- `testing/S4-TST-05_regression_test_cases.md`
- `docs/S4-DBA-06_final_db_review.md`
- Sprint 4 UI/UX wireframes and handoff documents under `docs/`

## 8. Final Notes

This checklist records the available release evidence as of December 10, 2026. Items marked pending require actual completion and verification before they can be marked done.

The Scrum Master is responsible for tracking the outstanding actions, communicating the release status, and ensuring that the team records its final approval.
