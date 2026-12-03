-- =====================================================================
-- S4-DBA-01  Query: sales totals and line amounts
--
-- DRAFT: compare with the exact wording of the task before merging.
--
-- Depends on 002 (sales, salesdetail, customer, product, pricehist) and the
-- soft delete columns (is_deleted).
--
-- v_sales_line_amount : one row per sales detail line, with the unit price
--                       that was in effect on the sales date (latest pricehist
--                       row with effdate <= salesdate) and
--                       line_amount = quantity * unitprice.
-- v_sales_total       : one row per sale with the number of lines and the
--                       total amount (sum of the line amounts).
--
-- A sale with no active detail lines does not appear in either view.
-- Soft-deleted sales, detail lines and price rows are ignored. A line whose
-- product has no price on the sales date has unitprice and line_amount NULL;
-- lines_without_price counts them so a wrong total can be noticed.
--
-- Both views use the caller's permissions (security_invoker), so they follow
-- the row level security of the tables below them.
-- =====================================================================

CREATE OR REPLACE VIEW v_sales_line_amount
WITH (security_invoker = true) AS
SELECT s.transno,
       s.salesdate,
       s.custno,
       c.custname,
       s.empno,
       d.prodcode,
       p.description,
       p.unit,
       d.quantity,
       pr.unitprice,
       pr.effdate                           AS price_effdate,
       ROUND(d.quantity * pr.unitprice, 2)  AS line_amount
FROM   sales s
JOIN   salesdetail d ON d.transno = s.transno AND NOT d.is_deleted
JOIN   customer    c ON c.custno  = s.custno
JOIN   product     p ON p.prodcode = d.prodcode
LEFT JOIN LATERAL (
         SELECT h.unitprice, h.effdate
           FROM pricehist h
          WHERE h.prodcode = d.prodcode
            AND NOT h.is_deleted
            AND h.effdate <= s.salesdate
          ORDER BY h.effdate DESC
          LIMIT 1
       ) pr ON TRUE
WHERE  NOT s.is_deleted;

CREATE OR REPLACE VIEW v_sales_total
WITH (security_invoker = true) AS
SELECT transno,
       salesdate,
       custno,
       custname,
       empno,
       count(*)                                          AS line_count,
       count(*) FILTER (WHERE unitprice IS NULL)         AS lines_without_price,
       sum(line_amount)                                  AS total_amount
FROM   v_sales_line_amount
GROUP BY transno, salesdate, custno, custname, empno;

-- ---------------------------------------------------------------------
-- Checks to run in the Supabase SQL Editor after the migration:
--
--   SELECT transno, line_count, lines_without_price, total_amount
--   FROM v_sales_total
--   WHERE transno IN ('TR000001', 'TR000002', 'TR000003')
--   ORDER BY transno;
--     TR000001  4 lines  0  3284.70
--     TR000002  2 lines  0  1581.72
--     TR000003  1 line   0  7.50
--   (these totals match payments OR000001, OR000002 and OR000003)
--
--   SELECT * FROM v_sales_line_amount WHERE transno = 'TR000001' ORDER BY prodcode;
--     AK0002  10 x  8.37 =   83.70
--     AM0003  10 x 20.43 =  204.30
--     MD0001  10 x 119.68 = 1196.80
--     PC0002  10 x 179.99 = 1799.90
--
--   SELECT count(*) FROM v_sales_total WHERE lines_without_price > 0;   -- 0
-- ---------------------------------------------------------------------
