# S4-DBA-06: Final DB Review (rebuild from migrations, backup, docs)

Issue: #153. Tested on 4 Dec 2026 on `main` (S4-DBA-01 to 05 already merged) plus the four migration changes listed in section 3.

## 1. Result in short
- The database can now be rebuilt from scratch from `database/migrations/` on an empty local PostgreSQL 17 database: **"Done. Applied 20 migration(s)."** No manual workaround.
- Before the changes in section 3 the rebuild failed at 012, at 008 and at `05_...`.
- Backup and restore work on the rebuilt database (one harmless message, see section 6).
- Nothing was run on Supabase except read-only SELECTs. These changes must NOT be applied to production (see section 7).

## 2. How the rebuild was done (local only)
1. Install PostgreSQL 17 locally and create an empty database `hope_rebuild_test`.
2. Download the repo as a zip from `main`, extract it to its own folder, and put the changed files of section 3 in `database/migrations/`. No `.env` file.
3. In PowerShell, in the same tab where you run migrate:
   - `cd <repo>\database`
   - set `$env:DATABASE_URL` to `postgresql://...@localhost:5432/hope_rebuild_test`
   - check with: `node -e "const u=new URL(process.env.DATABASE_URL); console.log(u.host + u.pathname)"`. It must print exactly `localhost:5432/hope_rebuild_test`.
4. `scripts/migrate.js` forces SSL, which plain local PostgreSQL does not support. Use a local-only copy with `ssl: false`, made with:
   `(Get-Content scripts\migrate.js -Raw).Replace('ssl: { rejectUnauthorized: false },', 'ssl: false,') | Set-Content scripts\migrate-local.js` (do not commit it).
5. `npm.cmd install` (PowerShell blocks `npm`), then `node scripts\migrate-local.js`.

## 3. What failed and what was changed
| Problem found on `main` | Cause | Change |
|---|---|---|
| 012_fk_indexes: `column "module_code" does not exist` | `rights.module_code` is created by `005_seed_data`, which was run on production but never committed | Commit `005_seed_data.sql`. It runs before 012, so 012 is NOT changed |
| 008 file missing from repo | `008_app_access_rules` was run on production but never committed | Commit `008_app_access_rules.sql` (unchanged from production) |
| 008: `role "anon" does not exist` | 008 needs Sprint 1 objects that exist only in Supabase: roles `anon`/`authenticated`, `auth.uid()`, tables `profiles` and `user_permissions`, functions `is_admin()`, `is_blocked()`, `is_staff()`, `is_superadmin()` | New `007_sprint1_supabase_objects.sql` (sorts before 008). On Supabase every step is skipped or identical; on plain PostgreSQL it creates minimal stand-ins |
| `05_prevent_soft_delete_with_active_employees`: `public.departments` does not exist | The file targets the old guide tables `departments`/`jobs`/`employees`, which exist only in production | The two parts now run only if those tables exist. In production nothing changes |

Notes:
- `005_seed_data.sql` in the repo uses placeholder e-mails (`admin1@example.com` to `admin5@example.com`) instead of the real team e-mails. After a rebuild, an admin must add the real accounts separately (not in the repo).
- Everything else in the original files is unchanged.

## 4. Rebuild result (from scratch, empty database)
Order that ran: 001, 002, 003, 004, 005_seed_data, 005_validation_constraints, 006, 007_price_as_of, 007_sprint1_supabase_objects, 008_app_access_rules, 008_search_trigram_indexes, 009, 010, 011, 012, 014, 015, 016, 017, 05_prevent_soft_delete... (20 files; there is no 013).

Rebuilt database (public schema): **21 tables, 25 views, 45 indexes, 80 triggers, 51 functions.**

## 5. Differences between production and the rebuild
1. **Migration history differs.** Production `schema_migrations` records `005_seed_data`, `008_app_access_rules` and `013_hr_demo_data`; `013_hr_demo_data` is still not in `main`. Production does NOT record `005_validation_constraints`, `007_sprint1_supabase_objects`, `008_search_trigram_indexes`, `010`, `011` and `05_...`.
2. **Tables only in production (10):** customers, departments, employees, jobs, job_history, products, product_prices, price_history, sales_audit_log, user_rights. They are old guide tables and are not used by the app (see the notes in 008).
3. **Constraints, indexes and triggers of `profiles` / `user_permissions`** in Supabase were not compared. In the repo, `profiles` has only a primary key on `id` and `user_permissions` only a primary key on `(user_id, module, action)`; these keys are assumptions. `profiles` has no link to `auth.users` in the repo.
4. **Soft-delete trigger:** in production the child check runs BEFORE DELETE (`_bu_check`); migration 002 defines it as BEFORE UPDATE. This matches the FAIL results of S2-DBA-04 and S3-DBA-04 and is still open.
5. **Not compared:** counts of indexes, triggers and functions in production were not collected, so only the table list is compared.
6. Production has extra HR rows from the 20 Nov batch (for example employee 00073 has no jobhistory row).

## 6. Backup and restore on the rebuilt database
- Backup: `node scripts/backup.js` on `hope_rebuild_test` created `hope-backup-20261204-113601.dump`. Read-only.
- Restore: `node scripts/restore.js` into the empty local database `hope_restore_test` (localhost only, different from the source).
- All 21 tables restored. Row counts: app_info 1, app_user 5, audit_log 74, customer 82, department 8, employee 32, job 14, jobhistory 54, module 10, password_reset_token 0, payment 165, pricehist 79, product 57, profiles 0, rights 40, role 5, sales 124, salesdetail 313, schema_migrations 20, user_permission 0, user_permissions 0.
- One message: `CREATE SCHEMA public` fails with "schema public already exists", so pg_restore says "finished WITH errors". No data is lost. The `restore.js` on `main` does not skip the `SCHEMA - public` entry of the dump (`pg_restore --use-list`). A fixed version exists.

## 7. Known issues and warnings
- **Do not run `npm run migrate` on production.** Production does not record `005_validation_constraints`, `007_sprint1_supabase_objects`, `008_search_trigram_indexes`, `010`, `011` and `05_...`, so migrate would try to apply them. Nothing in this PR has been applied to production.
- Numbers are duplicated: two files each for 005, 007 and 008. They run in file-name order and it works, but it is confusing. `05_...` is also mis-numbered (it runs last).
- The local stand-ins for `auth.uid()` and the roles exist only for rebuilding on plain PostgreSQL.
- `migrate.js` forces SSL, so it needs a copy with `ssl: false` for a local database.
- `restore.js` message described in section 6.
- A file name in the repo contains `:` (S3-TST-01 report), which breaks zip extraction on Windows (error 0x80070057).
- `013_hr_demo_data` is in production but not in `main`.

## 8. Proposed next steps (need team decision)
1. Review and merge the migration changes of section 3 (separate PR).
2. Record the manually applied migrations in `schema_migrations` of production, or agree on a baseline, before anyone runs migrate there.
3. Renumber the duplicate files in a later task.
4. Confirm the primary keys and links of `profiles` / `user_permissions` in Supabase and update `007_sprint1_supabase_objects.sql`.
5. Fix `restore.js` and add a no-SSL option to `migrate.js`.
6. Where should this document live (`docs/` is used now)?
