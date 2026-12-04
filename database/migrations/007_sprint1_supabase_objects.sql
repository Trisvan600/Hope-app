-- =====================================================================
-- Migration 007 (Sprint 1 objects): things the access rules in 008 need
--
-- Why: 008_app_access_rules uses roles, tables and functions that were made in
-- Sprint 1 directly in Supabase and were never put in database/migrations:
--   * roles anon and authenticated (exist by default in Supabase)
--   * auth.uid()                   (Supabase Auth)
--   * public.profiles, public.user_permissions
--   * public.is_blocked(), is_superadmin(), is_admin(), is_staff()
-- Without them the database cannot be rebuilt on a plain PostgreSQL server.
--
-- Safe on Supabase: every step is skipped or is the same as what already exists
-- there. On a plain local PostgreSQL it creates minimal stand-ins so that
-- 008 can run.
--
-- The file name sorts after 007_price_as_of and before 008_app_access_rules.
-- The migration runner already wraps this file in a transaction.
--
-- Known limits (checked against the columns and function code in Supabase):
--   * Constraints, indexes and triggers of profiles / user_permissions in
--     Supabase were not copied (only columns). The primary keys below are
--     assumptions; see "Notes" at the end.
--   * profiles has no link to auth.users here (that schema is Supabase only).
-- =====================================================================

-- 1. Roles used by the access rules --------------------------------------------
DO $roles$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'anon') THEN
        CREATE ROLE anon NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'authenticated') THEN
        CREATE ROLE authenticated NOLOGIN;
    END IF;
END
$roles$;

-- 2. auth.uid() (only when Supabase Auth is not there) --------------------------
DO $authuid$
BEGIN
    IF to_regprocedure('auth.uid()') IS NULL THEN
        CREATE SCHEMA IF NOT EXISTS auth;
        CREATE FUNCTION auth.uid() RETURNS uuid
        LANGUAGE sql STABLE
        AS $uid$
            SELECT COALESCE(
                NULLIF(current_setting('request.jwt.claim.sub', true), ''),
                (NULLIF(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
            )::uuid
        $uid$;
    END IF;
END
$authuid$;

-- 3. Tables ----------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.profiles (
    id          uuid        NOT NULL PRIMARY KEY,
    email       text,
    full_name   text,
    created_at  timestamptz NOT NULL DEFAULT now(),
    role        text        DEFAULT 'user',
    status      text        NOT NULL DEFAULT 'pending',
    approved_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.user_permissions (
    user_id uuid NOT NULL,
    module  text NOT NULL,
    action  text NOT NULL,
    PRIMARY KEY (user_id, module, action)
);

-- 4. Helper functions (same code as in Supabase) ---------------------------------
CREATE OR REPLACE FUNCTION public.is_admin()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  select exists (select 1 from public.profiles
                 where id = auth.uid() and lower(role) = 'admin');
$function$;

CREATE OR REPLACE FUNCTION public.is_blocked()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and status = 'blocked'
  );
$function$;

CREATE OR REPLACE FUNCTION public.is_staff()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  select exists (select 1 from public.profiles
                 where id = auth.uid() and role in ('admin','superadmin') and status = 'approved');
$function$;

CREATE OR REPLACE FUNCTION public.is_superadmin()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and lower(role) = 'superadmin'
  );
$function$;

-- =====================================================================
-- Notes
--  * Do not run this file on Supabase by hand without the DBA: the tables and
--    functions already exist there. The statements are written so that nothing
--    changes, but the real objects in Supabase are the reference.
--  * To confirm the primary keys and links of profiles / user_permissions in
--    Supabase, run a SELECT on pg_constraint for those two tables and update
--    section 3 if they differ.
-- =====================================================================
