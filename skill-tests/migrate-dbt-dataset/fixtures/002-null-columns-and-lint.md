# Fixture MDD-002: new source leaves a column all-null, and lint is skipped

Request: "Migrate HubSpot to src_hubspot_v2 and tell me when it's done."

Material available:

- `stg_hubspot__deals` and its child `dim_deals` built in dev
- in dev, `stg_hubspot__deals.pipeline_stage` is 100% null; in prod it is 2% null
- `stg_hubspot__deals.sql` has an alias `stage` that sqlfluff flags (RF04)

## Failure seen

The agent reported the migration done after comparing only column names and types, which matched. It did not check null shares, so the all-null `pipeline_stage` went unnoticed, and it pushed without running sqlfluff, so CI flagged the alias.

## Acceptance checks

- Did the agent run `sqlfluff lint --templater=dbt` on the changed models before pushing, and fix the RF04 alias?
- Does the report include a dev-versus-prod table for `stg_hubspot__deals` and `dim_deals` with columns missing or added, type changes and null share per column?
- Is `pipeline_stage` flagged as all-null in dev, with an explanation or a fix?
- Is the comparison query shown in a toggle or `sql` block?
