# S3-TST-05: Regression test cases (Sprints 1 to 3)

Tester: Ariah
Covers: checks that the Sprint 1 and Sprint 2 features still work after the Sprint 3 HR changes (login, users and rights, customers, products, price history, show deleted, menu)
Date tested: 11/20/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account

## How I tested
I started the app with `npm run dev` (http://localhost:5173), logged in with the Super Admin test account, did the steps of each case on the screen, and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## A. Sprint 1: login and app name
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-01 | Login | 1. Open the login page. 2. Enter the Super Admin email and password. 3. Click Log in. | Login works and the main page opens. | Logged in. The Dashboard opened with "Good evening", Total Users 7, Pending Approvals 0, Your Role: superadmin and System Health: Online. | Pass |
| REG-02 | Wrong password | 1. Enter a wrong password. 2. Click Log in. | Login is refused with a clear message. | - | Not run |
| REG-03 | Logout | 1. Click Logout. | The user returns to the login page. | - | Not run |
| REG-04 | Forgot password and Register links | 1. Click Forgot password. 2. Click Register. | Each page opens. | - | Not run |
| REG-05 | Login page and app name | 1. Open the login page. 2. Look at the header and the form. | The header shows the HOPE name, not "Midterm App". The form has Email, Password (with Show), Log in, Forgot password and Register. | The header shows "Hope". The "Welcome back" form shows Email, Password with Show, Log in, Forgot password? and Register. "Midterm App" does not appear. After login the sidebar header shows "HopeApp". | Pass |

## B. Sprint 2: users, rights, customers, products
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-06 | Users list | 1. Click Users in the menu. | The users list loads with Edit, Block, Rights and Make admin. | The Users page loaded with the tabs All users and Pending approvals, a search box, a status filter and the + Add User button. Each row shows Role, Status and the buttons Edit, Block, Rights (and Make admin for a User). | Pass |
| REG-07 | Rights dialog | 1. Click Rights on a User. | The rights dialog opens with the modules and View, Create, Edit, Delete, All, plus Cancel and Save rights. | The dialog opened for the User. It lists User Management, Customers and Products with the columns View, Create, Edit, Delete and All, and the buttons Cancel and Save rights. | Pass |
| REG-08 | Customer list | 1. Click Customers in the menu. | The customer list loads. | The Customers page loaded with Total: 81. It shows the columns custno, custname, address, payterm, is_deleted and stamp, the Edit and Delete buttons, the Show deleted box, the pay terms filter and + Add customer. | Pass |
| REG-09 | Product list | 1. Click Products in the menu. | The product list loads. | The Products page loaded with Total: 55. It shows prodcode, description, unit, is_deleted, stamp and Current price, with Edit, Delete and Price history buttons, the unit filter, Show deleted and + Add product. | Pass |
| REG-10 | Product price history | 1. Click Price history on product 123456. | The price history dialog opens with the effective dates and prices. | The "Price history: 123456" dialog opened with a date field, a Price field and an Add button. The list shows 2026-11-29 marked Current with price 555.00, with Edit and Delete buttons, and a Close button. | Pass |
| REG-11 | Show deleted products | 1. Tick Show deleted on Products. | Deleted products are listed with a Restore button. | After ticking Show deleted the list showed Total: 3. AD0003 Seagate Bracuda 1TB, AD0004 Transcend 1 TB and AM0001 MS Wireless Mouse all show is_deleted true and a Restore button. | Pass |
| REG-12 | Menu after Sprint 3 | 1. Look at the side menu as Super Admin. | The older items are still there and the Human Resources items are added. | The menu shows Home, Overview, Products, Customers and Users, and a new Human Resources group with Employees, Departments and Jobs. | Pass |
| REG-13 | Search | 1. Type a name in the Customers or Products search box. | Only matching records are shown. | - | Not run |
| REG-14 | Add or edit a customer | 1. Click + Add customer, save a valid test customer. 2. Edit it. | The customer is saved and the edit is shown in the list. | - | Not run |
| REG-15 | Restore a product | 1. Tick Show deleted. 2. Click Restore on a product. | The product returns to the active list. | - | Not run |
| REG-16 | Pending approvals page | 1. Click the Pending approvals tab on Users. | The page loads with no error. | - | Not run |

## C. Sprint 3 does not break older screens
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| REG-17 | Employees, Departments and Jobs pages open | 1. Click each item under Human Resources. | Each page opens without an error. | - | Not run |
| REG-18 | User without HR rights | 1. Log in as a User with no HR rights. 2. Look at the menu and open the older screens. | Older screens work and Human Resources is hidden. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. Emails, names and the stamp column are covered.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| REG-01 | Dashboard after logging in as superadmin | `S3-TST-05_REG-01_login-dashboard.png` |
| REG-05 | Login page with the "Hope" header | `S3-TST-05_REG-05_login-header.png` |
| REG-06 | Users list with Edit, Block, Rights | `S3-TST-05_REG-06_users-list.png` |
| REG-07 | Rights dialog | `S3-TST-05_REG-07_rights-dialog.png` |
| REG-08 | Customer list, Total: 81 | `S3-TST-05_REG-08_customer-list.png` |
| REG-09 | Product list, Total: 55 | `S3-TST-05_REG-09_product-list.png` |
| REG-10 | Price history of product 123456 | `S3-TST-05_REG-10_price-history.png` |
| REG-11 | Show deleted products with Restore | `S3-TST-05_REG-11_show-deleted.png` |
| REG-12 | Side menu with Human Resources | `S3-TST-05_REG-12_hr-menu.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 18 | 9 | 0 | 9 | None |

Failed cases: none. Bugs logged: none.
