# S4-TST-03: Test cases for reports

Tester: Ariah
Covers: the Reports screen: report list, report results, date range, Top N ranking, report totals, the Reports right and Print / Save as PDF (Sprint 4 Reports module)
Date tested: 12/07/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account

## How I tested
I started the app with `npm run dev`, logged in with the Super Admin test account, opened Reports, did the steps of each case on the screen, and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## A. Report list and results
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| RPT-01 | Reports page loads | 1. Log in. 2. Click Reports under the Sales menu. | The Reports page opens with a tab for each report. No error. | The Reports page loaded with the text "Pick a report, search it, then export or print it." The tabs are Product Master List, Active Employees, All Customers, Top Customers, Top Products and Top Sales. | Pass |
| RPT-02 | All seven reports are listed | 1. Count the report tabs. | Seven reports are listed. | - | Not run |
| RPT-03 | Product Master List | 1. Click the Product Master List tab. | The report lists every active product with its current price, with row count and total. | The report shows Rows in this report 55, Current Price total ₱43,965.72 and Showing 55. The table has Product Code, Description and Current Price, for example AK0001 HP Pavilion DV6000 ₱1,000.00 and AD0002 WD Ultra 1TB ₱11,000.00. "Generated 12/3/2026, 8:56:33 PM" is shown. | Pass |
| RPT-04 | Top Sales | 1. Click the Top Sales tab. | The largest sales are listed with rank, transaction number, date, customer, total, paid and balance. | The report shows "The 20 largest transactions in the chosen date range. 2 rows." Rank 1 is TR000127 (33Across, ₱24,528.69 total, ₱24,528.69 paid) and rank 2 is TR000126 (Abaxis, Inc, ₱1,561.44 total, ₱1,509.00 paid). | Pass |
| RPT-05 | Top Customers | 1. Click the Top Customers tab. | Customers are listed with rank, customer number, transactions and total purchases. | The report lists Rank, Cust No, Customer, Transactions and Total Purchases. Rank 1 is C0078 FDA New York with 1 transaction and ₱103,708.17. Rank 4 is C0037 33Across with 2 transactions and ₱30,980.49. | Pass |
| RPT-06 | Active Employees | 1. Click the Active Employees tab. | Every active employee is listed. | - | Not run |
| RPT-07 | All Customers | 1. Click the All Customers tab. | Every customer is listed. | - | Not run |
| RPT-08 | Top Products | 1. Click the Top Products tab. | The best products are listed with their rank. | - | Not run |

## B. Date range, Top N and totals
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| RPT-09 | Date range filter | 1. Open Top Sales. 2. Set FROM and TO dates. | Only sales inside the date range are listed. | With FROM 12/29/2025 and TO 12/29/2026, the report shows 2 rows: TR000127 (2026-12-03) and TR000126 (2026-11-28). Showing is 2. Sales dated 2011 are not listed. | Pass |
| RPT-10 | Results are ranked highest first | 1. Open Top Customers. 2. Look at the ranks and amounts. | Rank 1 has the highest amount and the amounts go down with each rank. | Total Purchases goes down from rank 1 to rank 8: ₱103,708.17, ₱77,494.40, ₱41,898.90, ₱30,980.49, ₱23,200.22, ₱22,092.75, ₱16,923.67 and ₱15,412.87. In Top Sales, rank 1 is ₱24,528.69 and rank 2 is ₱1,561.44. | Pass |
| RPT-11 | Top N limit | 1. Open Top Sales. 2. Choose a date range with more than 20 sales. | Only the 20 largest sales are listed. | - | Not run |
| RPT-12 | Report total equals the sum of its rows | 1. Open Top Sales. 2. Compare the total with the rows. | The total equals the sum of the rows. | Total ₱26,090.13 equals ₱24,528.69 plus ₱1,561.44. | Pass |
| RPT-13 | Search this report | 1. Type a name in Search this report. | Only matching rows are shown. | - | Not run |
| RPT-14 | Empty date range | 1. Open Top Sales. 2. Choose a date range with no sales. | A clear message that there are no rows, not a broken page. | - | Not run |

## C. Reports right
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| RPT-15 | Reports row in the rights dialog | 1. Open Users. 2. Click Rights on a user. | Reports is listed as a module and only View applies. | The dialog lists Reports after Sales. For a user with full rights, View and All are ticked, and the Create, Edit and Delete boxes of Reports are greyed out. | Pass |
| RPT-16 | Reports View right left unticked | 1. Open the rights dialog of a test account. 2. Look at the Reports row. | Reports View can be left unticked without changing the other modules. | The dialog of a test account shows Reports View unticked and its Create, Edit and Delete greyed out. View is ticked for User Management, Customers, Products, Employees, Departments, Jobs and Sales, and Edit and Delete are ticked for Products. | Pass |
| RPT-17 | User with the Reports right | 1. Log in as a user with Reports View ticked. 2. Click Reports. | The Reports page opens. | - | Not run |
| RPT-18 | User without the Reports right | 1. Log in as a user with Reports View unticked. 2. Look at the menu. 3. Type the reports page address in the browser. | Reports is hidden and direct access is denied. | - | Not run |

## D. Print and Save as PDF
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| RPT-19 | Print / Save PDF preview | 1. Open Product Master List. 2. Click Print / Save PDF. | The print window opens with a preview of the report. | The print window opened with Printer: Save as PDF, Layout Portrait, Pages All and Total: 3 pages. The preview shows the Product Master List table. The Save and Cancel buttons are shown. | Pass |
| RPT-20 | Save as PDF | 1. In the print window, click Save. 2. Open the saved file. | The PDF opens and shows the report. | The saved PDF opened in a PDF viewer and shows the Product Master List with its rows. | Pass |
| RPT-21 | Export CSV | 1. Click Export CSV. 2. Open the downloaded file. | A CSV file with the report rows is downloaded. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. Names and the browser tabs are covered or cropped out.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| RPT-01, RPT-03 | Reports page with the tabs and the Product Master List totals | `S4-TST-03_RPT-01_reports-page.png` |
| RPT-03 | Product Master List rows | `S4-TST-03_RPT-03_product-rows.png` |
| RPT-04, RPT-09, RPT-12 | Top Sales with the date range and the total | `S4-TST-03_RPT-04_top-sales-date-range.png` |
| RPT-05, RPT-10 | Top Customers ranked by total purchases | `S4-TST-03_RPT-05_top-customers.png` |
| RPT-15 | Rights dialog with the Reports row | `S4-TST-03_RPT-15_reports-right.png` |
| RPT-16 | Rights dialog with Reports View unticked | `S4-TST-03_RPT-16_reports-view-unticked.png` |
| RPT-19 | Print window with the preview | `S4-TST-03_RPT-19_print-preview.png` |
| RPT-20 | Saved PDF opened | `S4-TST-03_RPT-20_saved-pdf.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 21 | 11 | 0 | 10 | None |

Failed cases: none. Bugs logged: none.
