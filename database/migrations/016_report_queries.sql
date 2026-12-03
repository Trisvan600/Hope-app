-- 016_report_queries.sql
-- S4-DBA-03: Report queries.
--
--   v_employee_master     master list: every employee (also the ones who left),
--                         with current job, department and status
--   v_employee_active     the same list, only the employees who still work here
--   v_employee_job_history  every job history row of every employee, with the
--                         end date of each job (the start of the next one)
--   fn_top_customers(from, to, n)   Top N customers by total amount
--   fn_top_products(from, to, n)    Top N products by total amount
--   fn_top_sales(from, to, n)       Top N sales (transactions) by total amount
--
-- Needs: 009_employee_current_job.sql (v_employee_current_job) and
--        014_sales_totals_views.sql (v_sales_line_amount, v_sales_total).
--
-- Rules:
--   * Deleted rows (is_deleted = true) are never counted.
--   * "Active" = no separation date (sepdate), or the separation date is still
--     in the future (today = Asia/Manila).
--   * The date range is on the SALES DATE and includes both days.
--     A NULL date means "no limit" on that side. n defaults to 10.
--     Ties are broken by the code (custno, prodcode, transno), so the order is
--     always the same.
--   * Amounts use the price in effect on the sales date (see 014).
--
-- Examples:
--   SELECT * FROM fn_top_customers('2010-07-01', '2010-12-31', 5);
--   SELECT * FROM fn_top_products(NULL, NULL, 10);
--   SELECT * FROM fn_top_sales('2011-01-01', '2011-03-31', 3);
--
-- security_invoker views / SQL functions: they follow the rules (RLS) of the
-- user who runs them. Safe to run again (CREATE OR REPLACE).

-- ---------------------------------------------------------------------
-- 1. Employee master list (all employees)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_employee_master
WITH (security_invoker = true) AS
SELECT
    e.empno,
    e.lastname,
    e.firstname,
    e.gender,
    e.hiredate,
    e.sepdate,
    CASE
        WHEN e.sepdate IS NULL
          OR e.sepdate > ((now() AT TIME ZONE 'Asia/Manila'))::date
        THEN 'ACTIVE'
        ELSE 'SEPARATED'
    END                AS status,
    c.jobcode,
    c.jobdesc,
    c.deptcode,
    c.deptname,
    c.job_effdate
FROM employee e
LEFT JOIN v_employee_current_job c ON c.empno = e.empno
WHERE NOT e.is_deleted;

-- ---------------------------------------------------------------------
-- 2. Active employees only
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_employee_active
WITH (security_invoker = true) AS
SELECT * FROM v_employee_master
WHERE status = 'ACTIVE';

-- ---------------------------------------------------------------------
-- 3. Employee job history
--    end_date = the start of the next job (NULL for the last one).
--    is_current = this is the job in effect today.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_employee_job_history
WITH (security_invoker = true) AS
SELECT
    h.empno,
    e.lastname,
    e.firstname,
    h.effdate                                          AS start_date,
    h.next_effdate                                     AS end_date,
    h.jobcode,
    j.jobdesc,
    h.deptcode,
    d.deptname,
    h.salary,
    (h.effdate <= ((now() AT TIME ZONE 'Asia/Manila'))::date
     AND (h.next_effdate IS NULL
          OR h.next_effdate > ((now() AT TIME ZONE 'Asia/Manila'))::date)) AS is_current
FROM (
    SELECT x.*,
           lead(x.effdate) OVER (PARTITION BY x.empno ORDER BY x.effdate) AS next_effdate
      FROM jobhistory x
     WHERE NOT x.is_deleted
) h
JOIN employee e        ON e.empno = h.empno AND NOT e.is_deleted
LEFT JOIN job j        ON j.jobcode = h.jobcode
LEFT JOIN department d ON d.deptcode = h.deptcode;

-- ---------------------------------------------------------------------
-- 4. Top N customers (date range, Top N)
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_top_customers(
    p_from date DEFAULT NULL,
    p_to   date DEFAULT NULL,
    p_n    integer DEFAULT 10
)
RETURNS TABLE (
    custno       text,
    custname     text,
    transactions integer,
    total_amount numeric
)
LANGUAGE sql STABLE
SECURITY INVOKER
AS $$
    SELECT v.custno::text,
           v.custname::text,
           count(DISTINCT v.transno)::integer,
           sum(v.line_amount)::numeric
      FROM v_sales_line_amount v
     WHERE (p_from IS NULL OR v.salesdate >= p_from)
       AND (p_to   IS NULL OR v.salesdate <= p_to)
     GROUP BY v.custno, v.custname
     ORDER BY sum(v.line_amount) DESC NULLS LAST, v.custno
     LIMIT GREATEST(COALESCE(p_n, 10), 0);
$$;

-- ---------------------------------------------------------------------
-- 5. Top N products
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_top_products(
    p_from date DEFAULT NULL,
    p_to   date DEFAULT NULL,
    p_n    integer DEFAULT 10
)
RETURNS TABLE (
    prodcode     text,
    description  text,
    total_qty    numeric,
    total_amount numeric
)
LANGUAGE sql STABLE
SECURITY INVOKER
AS $$
    SELECT v.prodcode::text,
           v.description::text,
           sum(v.quantity)::numeric,
           sum(v.line_amount)::numeric
      FROM v_sales_line_amount v
     WHERE (p_from IS NULL OR v.salesdate >= p_from)
       AND (p_to   IS NULL OR v.salesdate <= p_to)
     GROUP BY v.prodcode, v.description
     ORDER BY sum(v.line_amount) DESC NULLS LAST, v.prodcode
     LIMIT GREATEST(COALESCE(p_n, 10), 0);
$$;

-- ---------------------------------------------------------------------
-- 6. Top N sales (transactions)
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_top_sales(
    p_from date DEFAULT NULL,
    p_to   date DEFAULT NULL,
    p_n    integer DEFAULT 10
)
RETURNS TABLE (
    transno      text,
    salesdate    date,
    custno       text,
    custname     text,
    empno        text,
    line_count   integer,
    total_amount numeric
)
LANGUAGE sql STABLE
SECURITY INVOKER
AS $$
    SELECT t.transno::text,
           t.salesdate::date,
           t.custno::text,
           t.custname::text,
           t.empno::text,
           t.line_count::integer,
           t.total_amount::numeric
      FROM v_sales_total t
     WHERE (p_from IS NULL OR t.salesdate >= p_from)
       AND (p_to   IS NULL OR t.salesdate <= p_to)
     ORDER BY t.total_amount DESC NULLS LAST, t.transno
     LIMIT GREATEST(COALESCE(p_n, 10), 0);
$$;
