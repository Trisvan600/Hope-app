# S4-TST-01: Test cases for sales transaction and price-as-of-date

Tester: Ariah
Covers: the Sales screen: sales list, create sale, line items, totals and the price used for a product on the sales date (Sprint 4 Sales module)
Date tested: 12/07/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account

## How I tested
I started the app with `npm run dev`, logged in with the Super Admin test account, opened Sales under the Sales menu, did the steps of each case on the screen, and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## A. Sales list
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| SAL-01 | Sales list loads | 1. Log in. 2. Click Sales under the Sales menu. | The sales list is shown with its columns and the Open and Delete buttons. No error. | The Sales page loaded with Sales 122, Total billed ₱644,461.74 and Outstanding balance ₱23,609.60. The table shows TRANS NO., DATE, CUSTOMER, TOTAL, PAID, BALANCE, STATUS, STAMP and ACTIONS (Open, Delete), "122 sales", the search box, the Show deleted switch and the + New Sale button. | Pass |
| SAL-02 | Search by transaction number or customer | 1. Type a transaction number or part of a customer name in the search box. | Only matching sales are shown. | - | Not run |
| SAL-03 | Show deleted | 1. Turn on Show deleted. | Deleted sales are listed. The active list returns when it is turned off. | - | Not run |
| SAL-04 | Balance column | 1. Look at the Total, Paid and Balance of a sale. | Balance equals Total minus Paid. | TR000126 shows Total ₱1,509.71, Paid ₱1,509.00 and Balance ₱0.71 (shown in orange). Fully paid sales show Balance ₱0.00. | Pass |

## B. Create sale and line items
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| SAL-05 | Create a new sale | 1. Click + New Sale. 2. Choose a customer and a sales date. | A new sales transaction opens with a new transaction number, status Active and totals of ₱0.00. | Transaction TR000127 opened with status Active, Customer 33Across, Sales date Dec 3, 2026, Total ₱0.00, Paid ₱0.00 and Balance ₱0.00. Line items shows "No items yet." and Payments shows 0 payments. | Pass |
| SAL-06 | Empty required fields | 1. Click + New Sale. 2. Leave the customer or date empty. 3. Save. | Not saved. The required field is marked with a message. | - | Not run |
| SAL-07 | Add products as line items | 1. Choose a product. 2. Enter a quantity. 3. Click + Add Item. Repeat for more products. | Each product is added as a line with its description, quantity, unit price and amount. | Three items were added: AM0005 Logitech M500 USB, NB0005 Apple Mac Pro Laptop and NT0002 Apple iPad 2 MC769LL. The Line items header shows "3 items". Each line has Edit and Delete buttons. | Pass |
| SAL-08 | Line amount equals quantity times unit price | 1. Add a product with a quantity of 2. | Amount equals quantity times unit price. | PR0002 Canon PIXMA MX922 with QTY 2 and unit price ₱99.99 shows amount ₱199.98. | Pass |
| SAL-09 | Items total equals the sum of the line amounts | 1. Add several line items. 2. Look at the Items total. | Items total equals the sum of all amounts. | ₱51.73 + ₱1,184.72 + ₱324.99 gives Items total ₱1,561.44. ₱136.72 + ₱199.98 + ₱6,000.00 gives Items total ₱6,336.70. Both match the screen. | Pass |
| SAL-10 | Edit and delete a line item | 1. Click Edit on a line and save a change. 2. Click Delete on a line. | The change is saved and the totals update. A deleted line is removed and the totals update. | - | Not run |
| SAL-11 | Zero or negative quantity | 1. Enter 0 or -1 as the quantity. 2. Click + Add Item. | It is rejected with a clear message. | - | Not run |
| SAL-12 | Delete a sale | 1. Click Delete on a test sale and confirm. 2. Turn on Show deleted. | The sale leaves the active list and appears under Show deleted. | - | Not run |

## C. Price as of date
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| PAD-01 | Product with two prices | 1. Open Products. 2. Click Price history on a product. 3. Add a second price with a later effective date. | Both prices are listed with their effective dates. Only the price in effect today is marked Current. | Price history of product 99999 lists 2026-12-05 with price 100.00 and 2026-12-03 with price 1000.00. Only 2026-12-03 is marked Current. | Pass |
| PAD-02 | Sale before the newer price date | 1. Create a sale with a sales date before the newer price date. 2. Add product 99999. | The unit price is the older price (1000.00). | - | Not run |
| PAD-03 | Sale on or after the newer price date | 1. Create a sale with a sales date on or after the newer price date. 2. Add product 99999. | The unit price is the newer price (100.00). | - | Not run |
| PAD-04 | Sales date before the first price | 1. Create a sale with a sales date before the first price of a product. 2. Add that product. | A clear message that the product has no price on that date, and it is not added. | - | Not run |
| PAD-05 | Product with no price | 1. Open the product list in the sale. 2. Choose a product that has no price. | The product is marked as having no price and cannot be added. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder. The email in the header is covered.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| SAL-01, SAL-04 | Sales list with Total, Paid and Balance | `S4-TST-01_SAL-01_sales-list.png` |
| SAL-05 | New sale TR000127 with no items | `S4-TST-01_SAL-05_new-sale.png` |
| SAL-07, SAL-09 | Three line items with Items total ₱1,561.44 | `S4-TST-01_SAL-07_line-items.png` |
| SAL-08, SAL-09 | Line items with QTY 2 and Items total ₱6,336.70 | `S4-TST-01_SAL-08_line-amount.png` |
| PAD-01 | Price history of product 99999 with two prices | `S4-TST-01_PAD-01_price-history.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 17 | 7 | 0 | 10 | None |

Failed cases: none. Bugs logged: none.
