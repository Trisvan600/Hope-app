-- 015_payment_balance_view.sql
-- S4-DBA-02: Payment balance view.
--
-- v_payment_balance shows, for every sale: the total amount, how much was
-- paid so far, the balance that is still to pay, and a status.
--
--   balance = total_amount - total_paid
--   status  = UNPAID   nothing paid yet
--             PARTIAL  paid something, balance is still more than 0
--             PAID     balance is exactly 0
--             OVERPAID paid more than the total (balance is below 0)
--
-- Needs 014_sales_totals_views.sql (it uses v_sales_total).
-- Deleted payments (is_deleted = true) are not counted.
-- Sales that are deleted, or that have no lines, are not in v_sales_total,
-- so they are not shown here either.
-- security_invoker = true: the view follows the rules (RLS) of the user who reads it.
-- Safe to run again (CREATE OR REPLACE).

CREATE OR REPLACE VIEW v_payment_balance
WITH (security_invoker = true) AS
SELECT
    t.transno,
    t.salesdate,
    t.custno,
    t.custname,
    t.empno,
    t.total_amount,
    COALESCE(p.total_paid, 0)                         AS total_paid,
    ROUND(t.total_amount - COALESCE(p.total_paid, 0), 2) AS balance,
    COALESCE(p.payment_count, 0)                      AS payment_count,
    p.last_paydate,
    CASE
        WHEN COALESCE(p.total_paid, 0) = 0           THEN 'UNPAID'
        WHEN COALESCE(p.total_paid, 0) < t.total_amount THEN 'PARTIAL'
        WHEN COALESCE(p.total_paid, 0) = t.total_amount THEN 'PAID'
        ELSE 'OVERPAID'
    END                                               AS status
FROM v_sales_total t
LEFT JOIN (
    SELECT transno,
           SUM(amount)    AS total_paid,
           COUNT(*)::int  AS payment_count,
           MAX(paydate)   AS last_paydate
      FROM payment
     WHERE NOT is_deleted
     GROUP BY transno
) p ON p.transno = t.transno;

-- ---------------------------------------------------------------------
-- Checks (run after the view exists):
--
--   SELECT * FROM v_payment_balance
--    WHERE transno IN ('TR000001', 'TR000004', 'TR000008') ORDER BY transno;
--     TR000001  total 3284.70  paid 3284.70  balance    0.00  PAID
--     TR000004  total 5700.04  paid 3700.40  balance 2000.04  PARTIAL
--     TR000008  total 1492.42  paid 1000.00  balance  492.42  PARTIAL
--
--   SELECT status, count(*) FROM v_payment_balance GROUP BY status ORDER BY status;
--
--   SELECT count(*) FROM v_payment_balance WHERE balance < 0;   -- overpaid sales
-- ---------------------------------------------------------------------
