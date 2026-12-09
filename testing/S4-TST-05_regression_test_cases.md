# S4-TST-05: Regression test cases across all modules

Tester: Ariah
Covers: checks that every older module still works after the Sprint 4 Sales, Payments and Reports changes: login, dashboard, users, customers, products, price history, show deleted, human resources, sales, payments, reports and balances
Date tested: 12/07/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account

## How I tested
I started the app with `npm run dev`, logged in with the Super Admin test account, opened each module from the side menu one by one, did the steps of each case on the screen, and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## A. Login and main pages
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-01 | Login page | 1. Open the login page. | The login form shows with the HOPE name. | The page shows the Hope header with Log In and Sign Up, the title "Welcome Back", Email address, Password with a show icon, Forgot password?, Remember me on this device, the Log In button and the link "Create an account". | Pass |
| REG-02 | Dashboard | 1. Log in as Super Admin. | The dashboard opens with the totals and the role. | The dashboard shows "Good evening", Your Role: Superadmin, Total Users 7, Pending Approvals 0 (Nothing to review) and System Health: Online (Database connected). | Pass |
| REG-03 | Overview | 1. Click Overview in the side menu. | The overview opens with the shortcut buttons and totals. | The page at localhost:5173/console shows "Superadmin - all systems running", Thursday, December 3, 2026, the buttons Review approvals, Manage users, Sales, Customers, Products and Refresh, Total users 7, Pending approvals 0 and Customers 81. | Pass |

## B. Users, customers and products
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-04 | Users list | 1. Click Users in the side menu. | The users list loads with the action buttons. | The Users page shows the tabs All users and Pending approvals, the search box, the status filter and + Add User. Each user shows Role Admin, Status Approved and the buttons Edit, Block, Rights and Remove admin. | Pass |
| REG-05 | Customer list | 1. Click Customers in the side menu. | The customer list loads. | The page shows Customers 81, Pay terms 3 (30D, 45D, COD) and Deleted 5 (Can be restored anytime), with Total: 81. The table has Name, Address, Pay term, Status, Last change and Actions with Edit and Delete. | Pass |
| REG-06 | Product list | 1. Click Products in the side menu. | The product list loads. | The page shows Products 55, Unit types 2 and Missing current price 0, with Total: 55. Each row has Edit, Price history and Delete, for example 99999 at ₱1,000.00, AD0001 Toshiba Canvio 1 TB at ₱10,000.00 and AD0002 WD Ultra 1TB at ₱11,000.00. | Pass |
| REG-07 | Price history | 1. Click Price history on product 99999. | The prices are listed with their effective dates. | The dialog "Price history: 99999" lists 2026-12-05 with price 100.00 and 2026-12-03 with price 1000.00. Only 2026-12-03 is marked Current. | Pass |
| REG-08 | Show deleted products | 1. On Products, turn on Show deleted. | Deleted products are listed with a Restore button. | The page shows Deleted products 5 and Total: 5. Every row has the status Deleted and a Restore button: 0001 lenovo1 ₱100.00, 123456 hp laptop ₱555.00, AD0003 Seagate Bracuda 1TB ₱54.44, AD0004 Transcend 1 TB ₱71.99 and AM0001 MS Wireless Mouse ₱38.27. | Pass |

## C. Human Resources
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-09 | Employees | 1. Click Employees under Human Resources. | The employee list loads with the totals. | The page shows Active employees 29, Separated 6 and Departments 9 (10 job titles). The filters are All departments, All jobs and Active, and "29 employees" is shown. Each row has Profile, Edit and Separate. | Pass |
| REG-10 | Departments | 1. Click Departments under Human Resources. | The department list loads. | The page shows Add department, the search box and Show deleted. The table has Code, Department name and Status with Edit and Delete: 12000 SECURITY, ACT Accounting, BR1 Sales Branch 1, BR2 Sales Branch 2 and EXC Executive, all Active. | Pass |
| REG-11 | Jobs | 1. Click Jobs under Human Resources. | The job list loads. | The page shows Add job, the search box and Show deleted. The table has Code, Job title and Status with Edit and Delete: HRS HR Specialist, MGR Manager, PR1 Programmer 1, PR2 Programmer 2, PRES President and SA1 Sales Agent 1, all Active. | Pass |

## D. Sales, payments, reports and balances
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-12 | Sales list | 1. Click Sales in the side menu. | The sales list loads with the totals. | The page shows Sales 123, Total billed ₱669,382.69 and Outstanding balance ₱24,001.86, with "123 sales". TR000127 shows Total ₱24,528.69, Paid ₱24,528.69 and Balance ₱0.00. TR000126 shows Total ₱1,561.44, Paid ₱1,509.00 and Balance ₱52.44. | Pass |
| REG-13 | Sale and payments | 1. Click Open on sale TR000127. 2. Look at Line items and Payments. | The line items and payments are listed with the totals. | Items total is ₱24,528.69. Payments shows 2 payments, ₱6,336.70 and ₱18,191.99, on Dec 3, 2026. Total paid is ₱24,528.69 and the sale shows Fully paid. | Pass |
| REG-14 | Reports | 1. Click Reports in the side menu. | The Reports page opens with the first report. | The page shows the tabs Product Master List, Active Employees, All Customers, Top Customers, Top Products and Top Sales. Product Master List shows Rows in this report 56, Current Price total ₱44,065.72 and Showing 56, with Export CSV and Print / Save PDF. | Pass |
| REG-15 | Balances | 1. Click Balances in the side menu. | The balances page loads with the totals. | The page shows the tabs Per transaction and Per customer, Total sales ₱85,561.26, Total paid ₱60,559.40 (71% of sales collected) and Outstanding balance ₱25,001.86. With Only with balance on, it lists 19 rows. | Pass |
| REG-16 | Audit Log | 1. Click Audit Log in the side menu. | The audit log opens with its records. | - | Not run |

## E. Smoke test, rights and logout
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-17 | Smoke test | 1. Open the terminal in the smoke folder. 2. Run `npm test`. | All the smoke tests pass. | - | Not run |
| REG-18 | View-only user (retest of BUG-03) | 1. Log in as a user with only View ticked for Customers. 2. Click Customers. | There is no + Add customer button and no Edit or Delete buttons. | - | Not run |
| REG-19 | User without rights | 1. Log in as a user with no rights. 2. Look at the side menu. 3. Type the users page address in the browser. | Only Home is shown and direct access is denied. | - | Not run |
| REG-20 | Logout | 1. Click the logout button. | The user returns to the login page. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. Names, emails and the employee names are covered.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| REG-01 | Login page | `S4-TST-05_REG-01_login-page.png` |
| REG-02 | Dashboard | `S4-TST-05_REG-02_dashboard.png` |
| REG-03 | Overview | `S4-TST-05_REG-03_overview.png` |
| REG-04 | Users list | `S4-TST-05_REG-04_users-list.png` |
| REG-05 | Customer list | `S4-TST-05_REG-05_customers.png` |
| REG-06 | Product list | `S4-TST-05_REG-06_products.png` |
| REG-07 | Price history of product 99999 | `S4-TST-05_REG-07_price-history.png` |
| REG-08 | Show deleted products | `S4-TST-05_REG-08_show-deleted.png` |
| REG-09 | Employees | `S4-TST-05_REG-09_employees.png` |
| REG-10 | Departments | `S4-TST-05_REG-10_departments.png` |
| REG-11 | Jobs | `S4-TST-05_REG-11_jobs.png` |
| REG-12 | Sales list | `S4-TST-05_REG-12_sales.png` |
| REG-13 | Sale TR000127 payments | `S4-TST-05_REG-13_sale-payments.png` |
| REG-14 | Reports | `S4-TST-05_REG-14_reports.png` |
| REG-15 | Balances | `S4-TST-05_REG-15_balances.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 20 | 15 | 0 | 5 | None |

Failed cases: none. Bugs logged: none.
