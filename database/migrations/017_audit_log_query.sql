-- 017_audit_log_query.sql
-- S4-DBA-04: Audit log query with filters.
--
-- fn_audit_log(...) reads the table audit_log (filled by the audit triggers)
-- and lets you filter it. Every filter is optional: leave it NULL to skip it.
--
--   p_table       table name, e.g. 'customer'          (not case sensitive)
--   p_action      ADD, EDIT, DELETE or RESTORE         (not case sensitive)
--   p_user        who did it (action_by)               (not case sensitive)
--   p_record_key  the key of the record, e.g. 'TR000042'. It also finds the
--                 child rows of that key, e.g. 'TR000042|AP0003' (salesdetail).
--   p_from, p_to  date range on action_at, both days included (Asia/Manila time)
--   p_limit       how many rows to return (default 100, at most 1000)
--   p_offset      rows to skip, for the next page (default 0)
--
-- The newest entries come first. Besides the old and new values, the result has
-- changed_fields: the names of the fields that are different between the old
-- and the new values (the "stamp" field is left out, it changes every time).
--
-- Examples:
--   SELECT * FROM fn_audit_log();                                  -- latest 100
--   SELECT * FROM fn_audit_log('customer', 'DELETE');
--   SELECT * FROM fn_audit_log(p_record_key => 'TR000042');
--   SELECT * FROM fn_audit_log(p_user => 'princealarcon77', p_from => '2026-11-30', p_to => '2026-11-30');
--
-- It is a SECURITY INVOKER function: it follows the rules (RLS) of the user who runs it.
-- Two indexes make the common filters fast when the log gets big.
-- Safe to run again.

CREATE INDEX IF NOT EXISTS idx_audit_log_action_at
    ON audit_log (action_at DESC);

CREATE INDEX IF NOT EXISTS idx_audit_log_table_record
    ON audit_log (table_name, record_key);

CREATE OR REPLACE FUNCTION fn_audit_log(
    p_table      text    DEFAULT NULL,
    p_action     text    DEFAULT NULL,
    p_user       text    DEFAULT NULL,
    p_record_key text    DEFAULT NULL,
    p_from       date    DEFAULT NULL,
    p_to         date    DEFAULT NULL,
    p_limit      integer DEFAULT 100,
    p_offset     integer DEFAULT 0
)
RETURNS TABLE (
    audit_id       bigint,
    table_name     text,
    action         text,
    record_key     text,
    action_by      text,
    action_at      timestamptz,
    changed_fields text[],
    old_values     jsonb,
    new_values     jsonb
)
LANGUAGE sql STABLE
SECURITY INVOKER
AS $$
    SELECT a.audit_id,
           a.table_name::text,
           a.action::text,
           a.record_key::text,
           a.action_by::text,
           a.action_at,
           ARRAY(
               SELECT k
                 FROM (SELECT jsonb_object_keys(COALESCE(a.old_values, '{}'::jsonb)) AS k
                       UNION
                       SELECT jsonb_object_keys(COALESCE(a.new_values, '{}'::jsonb))) s
                WHERE k <> 'stamp'
                  AND (a.old_values -> k) IS DISTINCT FROM (a.new_values -> k)
                ORDER BY k
           ),
           a.old_values,
           a.new_values
      FROM audit_log a
     WHERE (p_table  IS NULL OR lower(a.table_name) = lower(p_table))
       AND (p_action IS NULL OR upper(a.action)     = upper(p_action))
       AND (p_user   IS NULL OR lower(a.action_by)  = lower(p_user))
       AND (p_record_key IS NULL
            OR a.record_key = p_record_key
            OR starts_with(a.record_key, p_record_key || '|'))
       AND (p_from IS NULL OR a.action_at >= (p_from::timestamp AT TIME ZONE 'Asia/Manila'))
       AND (p_to   IS NULL OR a.action_at <  ((p_to + 1)::timestamp AT TIME ZONE 'Asia/Manila'))
     ORDER BY a.action_at DESC, a.audit_id DESC
     LIMIT  LEAST(GREATEST(COALESCE(p_limit, 100), 0), 1000)
     OFFSET GREATEST(COALESCE(p_offset, 0), 0);
$$;
