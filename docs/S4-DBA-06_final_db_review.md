# S4-DBA-06: Final DB Review (rebuild from migrations, backup, docs)

Status: DRAFT. Rebuild tested on `main` of 3 Dec 2026 (after the S4-DBA-01 to 05 PRs were merged). The rebuild stops at `05_prevent_soft_delete_with_active_employees.sql`, and the 005/008 reconciliation is waiting for a team decision. Issue: #153.

## 1. Goal
Check that the database can be rebuilt from the migrations in `database/migrations/` on an empty database, compare the result with production (Supabase, PostgreSQL 17.11), run backup and restore on the rebuilt database, and list the differences and known issues.

## 2. How the rebuild was done (local only, never on production)
1. Install PostgreSQL 17 locally and create an empty database `hope_rebuild_test`.
2. Download the repo as a zip from `main` and extract it to a separate folder. No `.env` file in that folder.
3. In PowerShell, in the same tab where you will run migrate:
   - `cd <repo>\database`
   - set `$env:DATABASE_URL` to the local database (localhost:5432/hope_rebuild_test)
   - check with: `node -e "const u=new URL(process.env.DATABASE_URL); console.log(u.host + u.pathname)"`. It must print exactly `localhost:5432/hope_rebuild_test`.
4. `scripts/migrate.js` forces SSL, which plain local PostgreSQL does not support. Use a local-only copy with `ssl: false` (do not commit it).
5. Run `npm.cmd run migrate` (`npm.cmd`, because PowerShell blocks `npm`).

## 3. Result of the rebuild
Files in `database/migrations/` on `main`: 001 to 012, 014 to 017, and `05_prevent_soft_delete_with_active_employees.sql`. There is no 013.

| Migration | Result |
|---|---|
| 001 to 011 | Applied |
| 012_fk_indexes | Failed at first: `column "module_code" does not exist`. Applied only after a local workaround (added `rights.module_code` and its FK by hand) |
| 014 to 017 | Applied (after the workaround) |
| 05_prevent_soft_delete_with_active_employees | Failed: `relation "public.departments" does not exist` |

Rebuilt database (public schema): 19 tables, 25 views, 43 indexes, 80 triggers, 46 functions. Production has 31 tables.

## 4. Differences between production and `main`
1. **Migration history differs.** Production `schema_migrations` records 005_seed_data and 008_app_access_rules. `main` has 005_validation_constraints and 008_search_trigram_indexes instead. The two migrations applied to production are not in the repo.
2. **Migrations in production but not in `main`:** 013_hr_demo_data. 014 to 017 are now in `main` (S4-DBA-01 to 04 merged), and they apply cleanly on the rebuilt database.
3. **Migrations in `main` but not recorded in production:** 010, 011 and the `05_...` file.
4. **12 tables exist only in production:** customers, departments, employees, jobs, job_history, products, product_prices, price_history, profiles, sales_audit_log, user_permissions, user_rights.
5. **`rights.module_code`** is in production but no committed migration creates it. It came from the uncommitted 005_seed_data.
6. **008_app_access_rules** (not committed) depends on objects that are also not in the repo: `profiles`, `user_permissions`, `is_blocked()`, `is_superadmin()`, `is_admin()`, `is_staff()` and Supabase `auth.uid()`.
7. **Soft-delete trigger:** in production the check runs BEFORE DELETE (`_bu_check`); migration 002 defines it as BEFORE UPDATE. This matches the FAIL results of S2-DBA-04 and S3-DBA-04.

## 5. Known issues
- `05_prevent_soft_delete_with_active_employees.sql` is mis-numbered: it sorts last and refers to the legacy table `departments`.
- `migrate.js` forces SSL, so it cannot run on plain local PostgreSQL without a copy.
- Running `npm run migrate` on production is dangerous because of the history mismatch above. It would try to apply 005_validation_constraints, 008_search_trigram_indexes, 010 and 011 as new.
- `restore.js` on `main` reports one harmless error (`schema "public" already exists`). Fix: skip the `SCHEMA - public` entry with `pg_restore --use-list`.
- A file name in the repo contains `:` (S3-TST-01 report), which breaks zip extraction on Windows (error 0x80070057).
- Production has extra HR demo rows from the 20 Nov batch (for example employee 00073 has no jobhistory row).

## 6. Backup and restore on the rebuilt database
- Backup: `node scripts/backup.js` on `hope_rebuild_test` created `hope-backup-20261203-200040.dump` (106 KB). Read-only.
- Restore: `node scripts/restore.js` into the empty local database `hope_restore_test` (localhost only, different from the source).
- Result: all 19 tables restored. Row counts: app_info 1, app_user 0, audit_log 14, customer 82, department 8, employee 32, job 14, jobhistory 54, module 7, password_reset_token 0, payment 165, pricehist 79, product 57, rights 4, role 3, sales 124, salesdetail 313, schema_migrations 16, user_permission 0.
- One error: `CREATE SCHEMA public` fails with "schema public already exists", so pg_restore reports "finished WITH errors". No data is lost. The restore.js on `main` does not filter the `SCHEMA - public` entry from the dump list (a fix for this exists in the earlier local version).

## 7. Proposed fixes (need team approval)
1. Commit the seed migration as a new number with placeholder emails (no real emails in the repo).
2. Add the Sprint 1 objects (profiles, user_permissions, is_* functions) to migrations before committing the access-rules migration.
3. Rename or fix `05_...` so it uses the current tables and the correct order.
4. Record the manually applied migrations in `schema_migrations`, or agree on a baseline.
5. Add a `--local` / no-SSL option to `migrate.js`.
6. Tell the team not to run `npm run migrate` on production until this is resolved.

## 8. Open questions for the team
- Where should this document live (`database/README.md` or `docs/`)?
- Which of items 7.1 to 7.4 should be done in this sprint?
