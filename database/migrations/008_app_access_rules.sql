-- =====================================================================
-- Migration 008: access rules for the app (RLS) on the HopeDB tables
--
-- Why: the app (Supabase Auth + profiles + user_permissions, Sprint 1) will
-- read and write customer, product and pricehist directly through the
-- Supabase API. Without these rules every table of 002 was open to anyone
-- holding the public key.
--
-- Contract with the Sprint 2 developer guide (Part 3, Step 2):
--   has_right(module, action)   module : 'customers' | 'products'
--                               action : 'view' | 'add' | 'edit' | 'delete'
--   Rights are rows of user_permissions(user_id, module, action).
--   'view' means the module is switched on for that user.
--   Superadmin has every right. A blocked user has none.
--   Prices follow the 'products' rights.
--
-- Depends on: 002 (HopeDB tables + audit helpers) and the Sprint 1 objects
-- that already exist in the database (profiles, user_permissions,
-- is_blocked(), is_superadmin(), is_admin()). Those Sprint 1 objects are not
-- in database/migrations yet; see the notes at the end.
--
-- NOTE: the migration runner already wraps this file in a transaction.
-- =====================================================================

-- 1. Audit stamp shows the logged-in user ---------------------------------
-- Before: postgres / authenticator. Now: the part of the e-mail before "@"
-- (cut to 20 characters, so the stamp still fits in varchar(60)).
-- app.username, if the app sets it, still wins. SQL Editor and migrations
-- still show the database user.
CREATE OR REPLACE FUNCTION audit_user() RETURNS TEXT
LANGUAGE sql STABLE AS $$
    SELECT COALESCE(
        NULLIF(current_setting('app.username', true), ''),
        NULLIF(left(split_part(
            COALESCE(NULLIF(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email', ''),
            '@', 1), 20), ''),
        session_user::text);
$$;

-- 2. has_right(module, action) ----------------------------------------------
CREATE OR REPLACE FUNCTION has_right(p_module TEXT, p_action TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql STABLE SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    RETURN NOT public.is_blocked() AND (
        public.is_superadmin()
        OR EXISTS (SELECT 1
                     FROM public.user_permissions up
                    WHERE up.user_id = auth.uid()
                      AND up.module  = p_module
                      AND up.action  = p_action));
END;
$$;

REVOKE EXECUTE ON FUNCTION has_right(TEXT, TEXT) FROM PUBLIC, anon;
GRANT  EXECUTE ON FUNCTION has_right(TEXT, TEXT) TO authenticated;

-- 3. Trigger functions must see every row, whoever is logged in -------------
-- With RLS on, a normal user cannot read audit_log or other users' rows, so
-- the audit insert and the "does this row still have active children?" check
-- must run with the owner's permissions.
ALTER FUNCTION trg_audit_log()      SECURITY DEFINER SET search_path = public, pg_temp;
ALTER FUNCTION trg_check_children() SECURITY DEFINER SET search_path = public, pg_temp;

-- 4. The *_active views must follow the rules of the tables ------------------
-- A view runs with its owner's permissions by default and would skip RLS.
DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN SELECT viewname FROM pg_views
              WHERE schemaname = 'public' AND viewname LIKE '%\_active'
    LOOP
        EXECUTE format('ALTER VIEW public.%I SET (security_invoker = true)', r.viewname);
    END LOOP;
END;
$$;

-- 5. RLS on for every HopeDB table (no policy = nobody through the API) -------
-- The database owner (SQL Editor, npm run migrate) is not affected.
DO $$
DECLARE
    t TEXT;
BEGIN
    FOREACH t IN ARRAY ARRAY[
        'employee', 'department', 'job', 'jobhistory', 'customer', 'sales',
        'salesdetail', 'product', 'payment', 'pricehist', 'audit_log',
        'app_info', 'schema_migrations',
        'role', 'module', 'rights', 'app_user', 'user_permission',
        'password_reset_token']
    LOOP
        EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', t);
    END LOOP;
END;
$$;

-- 6. Policies for the tables Sprint 2 uses -----------------------------------
-- SELECT : needs 'view'. Deleted rows are visible only to Admin / Superadmin
--          and to users who may delete (Postgres needs the row to be visible
--          after the update, so a user can soft delete it).
--          The screen must still filter deleted rows for the User role.
-- INSERT : needs 'add'.
-- UPDATE : needs 'edit' or 'delete' (soft delete / restore is an update).
-- DELETE : no policy. Hard delete is not allowed (trigger blocks it too).

-- Customers
DROP POLICY IF EXISTS customer_select ON customer;
DROP POLICY IF EXISTS customer_insert ON customer;
DROP POLICY IF EXISTS customer_update ON customer;

CREATE POLICY customer_select ON customer FOR SELECT TO authenticated
    USING (has_right('customers', 'view')
           AND (NOT is_deleted OR is_admin() OR has_right('customers', 'delete')));
CREATE POLICY customer_insert ON customer FOR INSERT TO authenticated
    WITH CHECK (has_right('customers', 'add'));
CREATE POLICY customer_update ON customer FOR UPDATE TO authenticated
    USING      (has_right('customers', 'edit') OR has_right('customers', 'delete'))
    WITH CHECK (has_right('customers', 'edit') OR has_right('customers', 'delete'));

-- Products
DROP POLICY IF EXISTS product_select ON product;
DROP POLICY IF EXISTS product_insert ON product;
DROP POLICY IF EXISTS product_update ON product;

CREATE POLICY product_select ON product FOR SELECT TO authenticated
    USING (has_right('products', 'view')
           AND (NOT is_deleted OR is_admin() OR has_right('products', 'delete')));
CREATE POLICY product_insert ON product FOR INSERT TO authenticated
    WITH CHECK (has_right('products', 'add'));
CREATE POLICY product_update ON product FOR UPDATE TO authenticated
    USING      (has_right('products', 'edit') OR has_right('products', 'delete'))
    WITH CHECK (has_right('products', 'edit') OR has_right('products', 'delete'));

-- Prices (follow the 'products' rights)
DROP POLICY IF EXISTS pricehist_select ON pricehist;
DROP POLICY IF EXISTS pricehist_insert ON pricehist;
DROP POLICY IF EXISTS pricehist_update ON pricehist;

CREATE POLICY pricehist_select ON pricehist FOR SELECT TO authenticated
    USING (has_right('products', 'view')
           AND (NOT is_deleted OR is_admin() OR has_right('products', 'delete')));
CREATE POLICY pricehist_insert ON pricehist FOR INSERT TO authenticated
    WITH CHECK (has_right('products', 'add'));
CREATE POLICY pricehist_update ON pricehist FOR UPDATE TO authenticated
    USING      (has_right('products', 'edit') OR has_right('products', 'delete'))
    WITH CHECK (has_right('products', 'edit') OR has_right('products', 'delete'));

-- =====================================================================
-- Notes
--  * The HR, Sales and Payment tables have RLS on but no policy yet, so the
--    API returns nothing for them until their module is built.
--  * The app must read through the tables / v_*_active views, not through
--    the unused guide tables (customers, products, product_prices).
--  * profiles, user_permissions, is_blocked(), is_superadmin(), is_admin()
--    and is_staff() exist in the database but are not in database/migrations.
--    They should be added to the repo so the database can be rebuilt.
--  * A user with only the 'delete' right can also edit (one UPDATE policy,
--    as in the guide). A stricter check needs a trigger.
--
-- Emergency undo (if the app is locked out), run in the SQL Editor:
--   ALTER TABLE customer  DISABLE ROW LEVEL SECURITY;
--   ALTER TABLE product   DISABLE ROW LEVEL SECURITY;
--   ALTER TABLE pricehist DISABLE ROW LEVEL SECURITY;
-- =====================================================================
