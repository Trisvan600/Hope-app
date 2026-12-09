# S4-TST-04: End-to-end test cases

Tester: Ariah
Covers: the full flow of a new user: register, approve, assign rights, login, sell, pay and run reports (Sprint 4)
Date tested: 12/07/2026
Branch tested: main
App address: http://localhost:5173
Accounts used: Super Admin test account and a new test user with the Admin role

## How I tested
I started the app with `npm run dev`. I used the Super Admin test account for the approval and the rights, and the new test user for login, sales, balances and reports. I did the steps of each case on the screen and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## End-to-end flow
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| E2E-01 | Register | 1. Open the register page. 2. Fill in the form and submit. | The sign-up is saved and appears in Pending approvals. | - | Not run |
| E2E-02 | Approve | 1. Log in as Super Admin. 2. Approve the new sign-up. 3. Look at Pending approvals. | The approved user is no longer in Pending approvals. | The Pending approvals box on the Super Admin dashboard shows "All caught up. New sign-ups that need review will appear here." | Pass |
| E2E-03 | Assign rights | 1. Open Users. 2. Click Rights on the new user. 3. Tick the rights. 4. Click Save rights. | The rights dialog shows the ticked rights. | The dialog shows View, Create, Edit, Delete and All ticked for User Management, Customers, Products, Employees, Departments, Jobs and Sales. Reports shows View and All ticked, and its Create, Edit and Delete boxes are greyed out. | Pass |
| E2E-04 | Login with the new user | 1. Log out. 2. Log in with the new user. | Login works and the dashboard opens with the role of the user. | The dashboard opened with "Good evening". It shows Your Role: Admin, Total Users 7, Pending Approvals 0 and System Health: Online. | Pass |
| E2E-05 | Open a sale | 1. Click Sales. 2. Click Open on a sale. | The sale opens with its totals and line items. | Sale TR000127 (customer 33Across, Sales date Dec 3, 2026) opened with Total ₱24,528.69, Paid ₱24,528.69 (100% collected), Balance ₱0.00 (Settled) and Line items 4 items. | Pass |
| E2E-06 | Sell | 1. Click + New Sale. 2. Choose a customer and a date. 3. Add products. | The sale is saved with the correct total. | - | Not run |
| E2E-07 | Pay | 1. Open the new sale. 2. Add a payment. | The payment is listed and the balance goes down. | - | Not run |
| E2E-08 | Balances | 1. Click Balances. | The balances page shows the totals and the sales with a balance. | The Balances page shows Per transaction and Per customer tabs, Total sales ₱85,561.26, Total paid ₱60,559.40 (71% of sales collected) and Outstanding balance ₱25,001.86. With Only with balance on, it lists 19 rows, for example TR000126 (₱1,561.44 total, ₱1,509.00 paid). ₱85,561.26 minus ₱60,559.40 is ₱25,001.86. | Pass |
| E2E-09 | Run a report | 1. Click Reports. 2. Click the Active Employees tab. | The report opens with its rows. | The Active Employees report shows Rows in this report 24, Columns 4 and Showing 24. The table has Emp No, Last Name, First Name and Hire Date. The text says "Employees who have not been separated. 24 rows." | Pass |
| E2E-10 | Report includes the new sale | 1. Open Reports. 2. Open Top Sales with a date range that includes the new sale. | The new sale is in the report. | - | Not run |
| E2E-11 | Logout | 1. Click the logout button. | The user returns to the login page. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. Names, emails and the employee names are covered.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| E2E-02 | Pending approvals: All caught up | `S4-TST-04_E2E-02_pending-approvals.png` |
| E2E-03 | Rights dialog of the new user | `S4-TST-04_E2E-03_assign-rights.png` |
| E2E-04 | Dashboard after login, role Admin | `S4-TST-04_E2E-04_login.png` |
| E2E-05 | Sale TR000127 opened by the new user | `S4-TST-04_E2E-05_open-sale.png` |
| E2E-08 | Balances page | `S4-TST-04_E2E-08_balances.png` |
| E2E-09 | Active Employees report | `S4-TST-04_E2E-09_active-employees.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 11 | 6 | 0 | 5 | None |

Failed cases: none. Bugs logged: none.
