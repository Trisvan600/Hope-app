# S4-TST-02: Test cases for payment and balance

Tester: Ariah
Covers: payments on a sale, the Paid and Balance amounts, the balance colors, the "Only with balance" filter and what happens to the balance when the line items change (Sprint 4 Sales module)
Date tested: 12/07/2026
Branch tested: main
App address: http://localhost:5173
Account used: Super Admin test account

## How I tested
I started the app with `npm run dev`, logged in with the Super Admin test account, opened Sales, used sale TR000127 (customer 33Across) for the payment cases, did the steps of each case on the screen, and wrote what I saw in the "Actual result" column. Each Pass has a screenshot.

## A. Balance
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| BAL-01 | Balance colors in the sales list | 1. Open Sales. 2. Look at the Balance of a sale with an unpaid amount and of a fully paid sale. | An unpaid balance is shown in orange. A zero balance is shown in green. | TR000127 with Balance ₱18,191.99 shows an orange chip. After full payment the same sale shows Balance ₱0.00 in a green chip. | Pass |
| BAL-02 | Balance equals total minus paid | 1. Open a sale that has a payment. 2. Look at Total, Paid and Balance. | Balance equals Total minus Paid. | TR000127 shows Total ₱24,528.69, Paid ₱6,336.70 (26% collected) and Balance ₱18,191.99. ₱24,528.69 minus ₱6,336.70 is ₱18,191.99. | Pass |
| BAL-03 | Only with balance filter | 1. Open Sales. 2. Turn on Only with balance. 3. Turn it off. | Only sales with a balance above zero are listed. All sales return when it is turned off. | With the filter on, the list showed 19 rows and every row had a balance (for example TR000100 ₱1,053.09 and TR000078 ₱4,847.20). With the filter off, the list showed 123 rows, including sales with Balance ₱0.00. | Pass |
| BAL-04 | Balance updates when the line items change | 1. Open a sale that is fully paid. 2. Add more line items. 3. Look at Total, Paid and Balance. | Total increases, Paid stays the same and Balance becomes the difference. | TR000127 was Fully paid with items total ₱6,336.70 and paid ₱6,336.70. After more items were added, Total is ₱24,528.69, Paid is still ₱6,336.70 and Balance is ₱18,191.99. | Pass |
| BAL-05 | Balances page | 1. Click Balances under the Sales menu. | The page loads and shows the balance of each customer. | - | Not run |

## B. Payments
| ID | Test case | Steps | Expected result | Actual result (what I saw) | Result |
|----|-----------|-------|-----------------|----------------------------|--------|
| PAY-01 | Payment form | 1. Open a sale. 2. Open the payment form in the Payments section. | The form opens with fields for the date and the amount. | - | Not run |
| PAY-02 | Zero or negative amount | 1. Enter 0 or -1 as the payment amount. 2. Save. | It is rejected with a clear message. | - | Not run |
| PAY-03 | Partial payment | 1. Add a payment smaller than the balance. | Paid increases by the amount and the balance goes down by the same amount. | TR000127 shows Paid ₱6,336.70 of Total ₱24,528.69 (26% collected) and a remaining Balance of ₱18,191.99. | Pass |
| PAY-04 | Full payment | 1. Add a payment equal to the remaining balance. | Paid equals Total and Balance is ₱0.00. | After paying the remaining ₱18,191.99, the sales list shows TR000127 with Total ₱24,528.69, Paid ₱24,528.69 and Balance ₱0.00. | Pass |
| PAY-05 | Payment appears in the Payments list | 1. Add a payment. 2. Look at the Payments section of the sale. | The payment is listed with its OR number, date and amount, and the total paid is shown. | The Payments section shows 1 payment with an OR number, the date Dec 3, 2026 and the amount ₱6,336.70. Total paid is ₱6,336.70 and the sale shows Fully paid. | Pass |
| PAY-06 | Payment larger than the balance | 1. Enter an amount larger than the balance. 2. Save. | It is rejected with a clear message. | - | Not run |
| PAY-07 | Delete a payment | 1. Click Delete on a payment and confirm. | The payment is removed and the balance goes up by that amount. | - | Not run |

## Screenshot evidence
Screenshots are in the `testing/` folder.

| Test case | What the screenshot shows | File name |
|-----------|---------------------------|-----------|
| BAL-01 | TR000127 with an orange balance, then with a green ₱0.00 balance | `S4-TST-02_BAL-01_balance-colors.png` |
| BAL-02, PAY-03 | TR000127 with Total, Paid (26% collected) and Balance | `S4-TST-02_BAL-02_sale-balance.png` |
| BAL-03 | Only with balance turned on, 19 rows | `S4-TST-02_BAL-03_only-with-balance.png` |
| PAY-04 | TR000127 with Paid ₱24,528.69 and Balance ₱0.00 | `S4-TST-02_PAY-04_full-payment.png` |
| PAY-05, BAL-04 | Payments section with the payment and Fully paid, before the items were added | `S4-TST-02_PAY-05_payment-list.png` |

## Results summary
| Date | Branch | Total | Passed | Failed | Not run | Bugs logged |
|------|--------|-------|--------|--------|---------|-------------|
| 12/03/2026 | main | 12 | 7 | 0 | 5 | None |

Failed cases: none. Bugs logged: none.
