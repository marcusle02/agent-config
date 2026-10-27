---
name: add-holistics-import
description: "Adds Holistics Data Imports that load Holistics production DB or Orca (pgvector) tables into BigQuery `bigquerydw` for the US, EU and SG regions, and adds the imported tables as AML models in the regional tenants (data-sg, data-us, data-eu). Use when asked to import or sync a prod or Orca table into BigQuery, change an import's sync mode, or add an imported table to a regional tenant dataset."
---

# Add a Holistics import

Loads one source table from all 3 regions into BigQuery with Holistics Data Import, proves every region has exactly one row per key, and, when asked, exposes the table in each regional tenant's AML.

You drive bi.holistics.io in Chrome. Read `reference/import-form.md` before the first form step: the form has quirks that silently save the wrong config.

## Environment

| Region | Prod DB source | Orca source | Holistics server for AML | AML repo |
| --- | --- | --- | --- | --- |
| US | `us_prod_repl` | `us_pgvector_repl` | `us` | `holistics/data-us` |
| EU | `eu_prod_repl` | `eu_pgvector_repl` | `eu` | `holistics/data-eu` (stale, use sync-code) |
| SG | `sg_prod_repl` | `sgp_pgvector_repl` | `apac` | `holistics/data-sg` |

- Destination data source: `bigquerydw` (BigQuery project `skilled-fulcrum-90207`).
- Destination datasets: `src_holistics_{us,eu,sg}` for prod DB tables, `src_holistics_pgvector_{us,eu,sg}` for Orca tables. Keep the source table name.
- Imports are created in the Holistics Internal tenant at bi.holistics.io, not in the regional tenants.

## Steps

### 1. Know how the source writes rows

Read the source code before choosing a mode: the Rails app (`holistics`) for prod DB tables, `holistics/ai` (`apps/orca`) for Orca tables, including migrations, triggers and cleanup workers. Confirm with row counts in the bi.holistics.io SQL editor against the regional source.

Done when you can state, for the table:
- whether rows are only inserted, or also updated (and which column changes on update)
- whether rows are deleted or purged (for example Orca purges `conversations` and `chat_messages`; their trigger-filled `archive_*` tables keep everything)
- the primary key, and whether it is unique

If the source purges rows, import its archive table instead and tell Marcus.

### 2. Choose the sync config

| Source behaviour | Mode | Increment column | Primary key |
| --- | --- | --- | --- |
| Tiny reference table | Full | none | none |
| Insert-only | Incremental / Upsert | `created_at` | `id` |
| Rows updated in place, with a reliable `updated_at` | Incremental / Upsert | `updated_at` | `id` |
| Updated without a reliable timestamp | Full | none | none |

- Upsert on `created_at` is append with a `max(created_at)` cursor. Append / Insert re-inserts the whole source table on every run, so every insert-only table uses Upsert. Apply Condition is a static source filter and cannot act as a cursor.
- Types: `bigint` to `int64`, `numeric` to `numeric`, `timestamp` to `timestamp`, `jsonb` and text to `string`.
- Leave out chat content, user text and other PII columns unless Marcus asks for them.
- Schedule: every 30 minutes.

Done when Marcus has seen the per-table config (mode, increment column, primary key, column list with types) and approved it.

### 3. Create the imports

Create one import per region with `reference/import-form.md`, then Save and Execute. Read each import back as JSON (`/data_imports/<id>.json` in the page) and check `import_mode`, `table_config.increment_column`, `table_config.increment_pk_key`, `schedule.repeat` and `last_run_job.status`.

Done when every import's JSON matches the approved config and its first run is `success`.

### 4. Prove the data

For each region, query BigQuery (`bigquery-query` skill; fall back to the bi.holistics.io SQL editor on `bigquerydw` if `bq` auth fails):

```sql
select count(*) n, count(distinct id) ids, min(created_at) mn, max(created_at) mx
from src_holistics_pgvector_us.<table>
```

Done when, for every region:
- `n = ids`
- `ids` matches the source count from step 1, give or take rows created since
- the same check still holds after the next scheduled run

### 5. Add the table to the regional tenants (only when asked)

Follow `reference/regional-tenants.md`.

Done when all 3 tenants have the model and dataset change, and `holistics aml validate` shows no errors in the changed files.

### 6. Record the work

- Update the project's Notion DE page with the `notion` skill: source facts, import config table and the import IDs.
- Create Linear sub-issues for downstream work you did not do, such as dbt snapshots that still read an old table.

Done when the Notion page and Linear issues name every new import ID.

## Recovery and retirement

To fix a table with duplicate rows or to retire an import, follow `reference/recovery.md`.

## Rules

- Destructive BigQuery SQL (`drop`, `create or replace`, dedupe rewrites) is Marcus's step: give him the exact SQL with a backup statement per table.
- Commits to Marcus's repos carry no AI attribution. If your commit or push is blocked, give Marcus the exact `! git commit ... && git push ... && gh pr create ...` command.
