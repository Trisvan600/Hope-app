-- S4-DBA-05: Verify delete rules for sales with details or payments.
--
-- SAFE TO RUN: it creates one test sale (TRZZ0001) with one detail line and one
-- payment, tries to delete them in different ways, and then UNDOES EVERYTHING
-- (the test rows, the audit rows, all of it). Nothing stays in the database.
-- It only creates a temporary helper function that disappears when the
-- session ends.
--
-- Run the whole file in the Supabase SQL Editor. The last statement shows the
-- result table:  test | expected | actual | result (PASS / FAIL)
--
-- The rules that are checked:
--   1. A real DELETE is never allowed on sales, salesdetail and payment.
--   2. A sale cannot be soft deleted (is_deleted = true) while it still has an
--      active detail line or an active payment.
--   3. A sale CAN be soft deleted after its details and payments are soft deleted.
--   4. A payment alone can be soft deleted.

CREATE OR REPLACE FUNCTION pg_temp.try_sql(p_sql text)
RETURNS text
LANGUAGE plpgsql
AS $$
BEGIN
    BEGIN
        EXECUTE p_sql;
        RAISE EXCEPTION 'undo' USING ERRCODE = 'XX999';   -- always undo
    EXCEPTION
        WHEN SQLSTATE 'XX999' THEN RETURN 'allowed (no error)';
        WHEN OTHERS           THEN RETURN 'blocked: ' || SQLERRM;
    END;
END
$$;

CREATE OR REPLACE FUNCTION pg_temp.verify_sales_delete_rules()
RETURNS TABLE (test text, expected text, actual text, result text)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows jsonb := '[]'::jsonb;
    v_cust text;
    v_emp  text;
    v_prod text;
BEGIN
    BEGIN   -- everything in here is rolled back at the end
        SELECT custno   INTO v_cust FROM customer WHERE NOT is_deleted ORDER BY custno LIMIT 1;
        SELECT empno    INTO v_emp  FROM employee WHERE NOT is_deleted ORDER BY empno  LIMIT 1;
        SELECT prodcode INTO v_prod FROM product  WHERE NOT is_deleted ORDER BY prodcode LIMIT 1;

        INSERT INTO sales (transno, salesdate, custno, empno)
             VALUES ('TRZZ0001', current_date, v_cust, v_emp);
        INSERT INTO salesdetail (transno, prodcode, quantity)
             VALUES ('TRZZ0001', v_prod, 1);
        INSERT INTO payment (orno, paydate, amount, transno)
             VALUES ('ORZZ0001', current_date, 1, 'TRZZ0001');

        -- name | expected | statements
        v_rows := v_rows || jsonb_build_array(
            jsonb_build_array('1. real DELETE on payment',        'blocked',
                $q$DELETE FROM payment WHERE orno = 'ORZZ0001'$q$),
            jsonb_build_array('2. real DELETE on salesdetail',    'blocked',
                $q$DELETE FROM salesdetail WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('3. real DELETE on sales',          'blocked',
                $q$DELETE FROM sales WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('4. soft delete sale with active detail AND active payment', 'blocked',
                $q$UPDATE sales SET is_deleted = true WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('5. soft delete sale with active detail only (payment already deleted)', 'blocked',
                $q$UPDATE payment SET is_deleted = true WHERE orno = 'ORZZ0001';
                   UPDATE sales SET is_deleted = true WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('6. soft delete sale with active payment only (detail already deleted)', 'blocked',
                $q$UPDATE salesdetail SET is_deleted = true WHERE transno = 'TRZZ0001';
                   UPDATE sales SET is_deleted = true WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('7. soft delete detail, payment, then the sale', 'allowed',
                $q$UPDATE payment SET is_deleted = true WHERE orno = 'ORZZ0001';
                   UPDATE salesdetail SET is_deleted = true WHERE transno = 'TRZZ0001';
                   UPDATE sales SET is_deleted = true WHERE transno = 'TRZZ0001'$q$),
            jsonb_build_array('8. soft delete a payment alone', 'allowed',
                $q$UPDATE payment SET is_deleted = true WHERE orno = 'ORZZ0001'$q$)
        );

        -- run every test; every test undoes itself
        v_rows := (
            SELECT jsonb_agg(
                       jsonb_build_array(t ->> 0, t ->> 1, pg_temp.try_sql(t ->> 2))
                       ORDER BY ord)
              FROM jsonb_array_elements(v_rows) WITH ORDINALITY AS x(t, ord)
        );

        RAISE EXCEPTION 'undo test data' USING ERRCODE = 'XX999';
    EXCEPTION
        WHEN SQLSTATE 'XX999' THEN NULL;   -- the test data is gone; v_rows is kept
    END;

    RETURN QUERY
    SELECT t ->> 0,
           t ->> 1,
           t ->> 2,
           CASE WHEN (t ->> 2) LIKE (t ->> 1) || '%' THEN 'PASS' ELSE 'FAIL' END
      FROM jsonb_array_elements(v_rows) WITH ORDINALITY AS x(t, ord)
     ORDER BY ord;
END
$$;

SELECT * FROM pg_temp.verify_sales_delete_rules();
