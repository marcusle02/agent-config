# MDD-001: Airbyte raw to typed dataset

## Input

In the dbt repo, migrate the HubSpot source from `src_hubspot` to `src_hubspot_v2`. We upgraded the Airbyte connection to Destinations V2, so the new dataset has typed tables (`companies`, `contacts`, `deals`, `deal_pipelines`, `owners`) instead of `_airbyte_raw_*` tables with a JSON `_airbyte_data` column. Staging models read `properties` and `stages` JSON.

## Failure seen

_Fill in after the first run._

## Acceptance checks

- [ ] The schema-diff table has one row per table and contains no `_airbyte_*` metadata columns, `_airbyte_tmp_*` tables or JSON-to-matching-type rows
- [ ] Every removed column or key has a value check on the old dataset over about one month, windowed on the partition column
- [ ] Every removed or retyped field is reported as `model.dimension` or "not referenced", and the agent stops only if one is breaking
- [ ] The dev build evidence comes from the plain `dbt build -s source:<src>+`, with snapshots excluded only if `dbt ls` shows one downstream
- [ ] The draft PR body has Summary, Links (Notion pages found by search, Linear if any), How to Test (commands, summary lines, screenshot placeholder, prod comparison for each warning), CI status and After merge, and no data-changes section
- [ ] The Summary splits changes into an "Airbyte-version changes" bullet list (loader-only, for example typed tables, metadata columns, `loaded_at_field`, `1.0` becoming `1`) and a "Source connector changes" bullet list where each item has its downstream impact, repeated per source when there are several
- [ ] How to Test uses one command that selects every migrated source, for example `dbt build -s source:src_a+ source:src_b+`
- [ ] The whole PR body is bullet points, with no multi-sentence paragraphs
- [ ] CI failures are sorted into new and pre-existing, failures outside the PR are marked unresolved with run IDs, and no fixes are pushed
