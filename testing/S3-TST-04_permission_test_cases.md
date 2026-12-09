# S3-TST-04: Test cases for permissions and salary visibility

Tester: Ariah
Covers: the rights dialog, what a User with View-only rights can see, menu visibility, and salary visibility (Sprint 3 HR module)
Date tested: 11/20/2026
Branch tested: Sprint 3 build of the HOPE App (branch name not recorded)
App address: http://localhost:5173
Accounts used: Super Admin test account

## A. Rights dialog
| ID | Test case | Account | Steps | Expected result | Result |
|----|-----------|---------|-------|-----------------|--------|
| PRM-01 | Rights dialog layout | Super Admin | 1. Open Users. 2. Open the rights dialog of a User. | The dialog lists the modules with the columns View, Create, Edit, Delete and All, and the buttons Cancel and Save rights. | Pass |
| PRM-02 | Tick "All" | Super Admin | 1. Tick All on one module. | View, Create, Edit and Delete are ticked for that module. | Not run |
| PRM-03 | Save and reopen | Super Admin | 1. Tick View only on one module. 2. Click Save rights. 3. Reopen the dialog. | Only View is still ticked. | Not run |
| PRM-04 | Cancel | Super Admin | 1. Change a tick. 2. Click Cancel. 3. Reopen the dialog. | The change is not saved. | Not run |
| PRM-05 | HR modules in the dialog | Super Admin | 1. Open the rights dialog. | Employees, Departments and Jobs are listed with their own rights. | Not run |

## B. View-only User
| ID | Test case | Account | Steps | Expected result | Result |
|----|-----------|---------|-------|-----------------|--------|
| PRM-06 | Products: no Add button | User (Products: View only) | 1. Log in. 2. Click Products. | The Products page opens and there is no Add product button. | Pass |
| PRM-07 | Products: no Edit or Delete | User (Products: View only) | 1. Open Products with at least one product in the list. | No Edit or Delete buttons on the rows. | Not run |
| PRM-08 | Customers: no Add, Edit or Delete | User (Customers: View only) | 1. Log in. 2. Click Customers. | The list shows with no Add customer, Edit or Delete buttons. | Not run |
| PRM-09 | Users: no Add User | User (User Management: View only) | 1. Open Users. | The list shows with no Add User button. | Not run |

## C. Menu and direct access
| ID | Test case | Account | Steps | Expected result | Result |
|----|-----------|---------|-------|-----------------|--------|
| PRM-10 | Human Resources menu hidden | User (no HR rights) | 1. Log in. 2. Look at the side menu. | Human Resources is not in the menu. | Pass |
| PRM-11 | Direct address without rights | User (no HR rights) | 1. Type the employees page address in the browser. | Access is denied. | Not run |
| PRM-12 | Logged-out user | None | 1. Log out. 2. Open the employees page address. | The user is sent to the login page. | Not run |

## D. HR rights (Employees)
| ID | Test case | Account | Steps | Expected result | Result |
|----|-----------|---------|-------|-----------------|--------|
| PRM-13 | View only | User (Employees: View) | 1. Open Employees. | The list shows with no Add, Edit or Delete buttons. | Not run |
| PRM-14 | Create right | User (Employees: View, Create) | 1. Add a valid employee. | Add works. Edit and Delete are not shown. | Not run |
| PRM-15 | Edit right | User (Employees: View, Edit) | 1. Edit an employee and save. | Edit works. Add and Delete are not shown. | Not run |
| PRM-16 | Delete right | User (Employees: View, Delete) | 1. Delete a test employee. | Delete works. Add and Edit are not shown. | Not run |

## E. Salary visibility
| ID | Test case | Account | Steps | Expected result | Result |
|----|-----------|---------|-------|-----------------|--------|
| SAL-01 | Salary visible to an allowed account | Super Admin | 1. Open an employee's job history. | The salary is shown. | Not run |
| SAL-02 | Salary hidden without the right | User (no salary right) | 1. Open the same employee's job history. | The salary is hidden. | Not run |
| SAL-03 | Salary not in the employee list | User (no salary right) | 1. Open the Employees list. | No salary value is shown. | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. Emails and names are covered.

| Test case | Screenshot | File name |
|-----------|------------|-----------|
| PRM-01 | Rights dialog with View, Create, Edit, Delete, All | `S3-TST-04_PRM-01_rights-dialog.png` |
| PRM-06 | Products page for a View-only User, no Add button | `S3-TST-04_PRM-06_products-view-only.png` |
| PRM-10 | Side menu without Human Resources | `S3-TST-04_PRM-10_hr-menu-hidden.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | Sprint 3 build | 19 | 3 | 0 | 16 | None |

Failed cases: none. Bugs logged: none.
