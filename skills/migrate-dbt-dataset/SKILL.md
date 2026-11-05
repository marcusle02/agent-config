---
name: migrate-dbt-dataset
description: "Moves dbt sources and their staging models from one BigQuery dataset to another, including Airbyte Destinations V2 upgrades from raw `_airbyte_raw_*` tables to typed tables. Use when asked to migrate src_x to src_x_v2, point dbt sources at a new dataset, or run an Airbyte destinations v2 migration."
---

# Migrate a dbt source to a new dataset

Moves a dbt source from an old BigQuery dataset to a new one, proves what changes downstream, and ends with a draft PR whose CI failures are sorted into new and pre-existing.

This works for any loader. The Airbyte raw-to-typed upgrade (for example `src_hubspot._airbyte_raw_*` to `src_hubspot_v2.*`) is the built-in case, and the bundled SQL targets it.

## Loader-only differences

Keep two kinds of difference apart in every step and every table you show:

- source-level differences: streams, columns or nested keys added, removed or retyped. These can break downstream models.
- loader-only differences: the loader's packaging, which the migration is expected to change. Leave these out of diff tables.

For Airbyte, these are the loader-only differences:

| Difference | Old (Airbyte v1 raw) | New (Destinations V2 typed) | Why it is loader-only |
| --- | --- | --- | --- |
| Metadata columns | `_airbyte_ab_id`, `_airbyte_emitted_at`, `_airbyte_data` | `_airbyte_raw_id`, `_airbyte_extracted_at`, `_airbyte_meta`, `_airbyte_generation_id` | Airbyte adds them for sync bookkeeping; the source system never had them |
| Temporary tables | `_airbyte_tmp_*` | None | Airbyte uses them during a sync; they hold no source data |
| Table names | `_airbyte_raw_<stream>` | `<stream>` | The same stream under a new naming scheme |
| JSON string to typed column | JSON string | STRING, TIMESTAMP, DATE, DATETIME or TIME | Airbyte types the value it used to store as JSON text |
| JSON number to typed column | JSON number | INT64, NUMERIC, BIGNUMERIC or FLOAT64 | Airbyte types the value it used to store as JSON text |
| JSON boolean to typed column | JSON boolean | BOOL | Airbyte types the value it used to store as JSON text |
| JSON object or array to typed column | JSON object or array | JSON | Airbyte types the value it used to store as JSON text |

Treat any difference not in this table as source-level.

## Steps

### 1. Verify the environment and source project

1. Find a working dbt. Try the repo's `uv run dbt` first. If `uv` is older than `[tool.uv] required-version` in `pyproject.toml`, or the global `dbt` is a dbt-fusion preview, borrow a dbt-core venv from a sibling clone (`<sibling>/.venv/bin/dbt`).
2. If the gitignored credential (for example `dbt_profiles/cred.json`) is missing, copy it from a sibling clone. Never print its contents.
3. Resolve the old and new physical relations with `dbt parse --target prod` and the manifest's `relation_name`, as the `bigquery-query` skill describes.
4. Confirm both datasets exist and list their tables from `<project>.<dataset>.INFORMATION_SCHEMA.TABLES`.
5. Run `dbt compile` (or `dbt parse`) to confirm the project builds before you change anything.

Done when: you can name the dbt binary and credential you used, both datasets' table lists, and a clean compile.

### 2. Compare the source and destination schemas

1. Compare top-level columns per table. For each JSON blob that a staging model reads (for example HubSpot `properties` or deal pipeline `stages`), also compare its keys and their JSON types. Do not recurse into other blobs.
2. Use [reference/schema-diff.sql](reference/schema-diff.sql). Fill in the placeholders, dry-run it, then run it through stdin.
3. For each removed column or key, check whether the old dataset still holds values, with [reference/removed-fields-check.sql](reference/removed-fields-check.sql):
   - filter on the partition column over about one month
   - an old full-refresh raw table may hold one partition with every row, so the filter may not cut the scan
   - if the old connection stopped syncing, end the window at its last sync, not today
4. For fields that held values, give the user the exact source-system API endpoints and fields to check (for example `GET /crm/v3/objects/contacts?properties=hubspotscore`). Call the API yourself only if the user says so. If you do, never print secrets, and redact config files with a parser or a multi-line-aware filter: a line-based `sed` leaks the tail of a value that wraps lines.

Done when: you have shown one row per table with streams added or removed, columns added, removed or retyped, and nested keys added, removed or retyped, with no loader-only rows, plus a value check for every removed field.

### 3. Validate downstream and decide on breaking changes

Find every dbt model that reads each removed or retyped field:

1. List the models that call `source('<src>', ...)`. Grep models, macros, snapshots, analysis and tests for hard-coded old dataset names.
2. In each staging model, list the JSON paths it extracts and match them against the diff.
3. Confirm no staging model passes a whole JSON blob downstream. If one does, trace that blob into its consumers.
4. Check lineage, not names. A same-name column may come from somewhere else: `dom_hubspot__companies.url` was built from `id`, and its `type` came from `properties.type`, not `owners.type`.
5. Note that Holistics AML models and dashboards outside the dbt repo are not covered.

Show a findings table with one row per field and its impact as `model.dimension`, or "not referenced".

Stop for the user's decision only on a breaking change: a field that downstream reads is removed or retyped, or a value changes meaning. Otherwise state "no breaking change" and continue.

Done when: every removed or retyped field has a row, and the user has decided on every breaking change.

### 4. Update the dbt models and run a dev build

1. Update the source YAML: schema, table names and `loaded_at_field` (for example `_airbyte_extracted_at`). Replace the old source and dataset everywhere, including lists of source tables; never keep old and new side by side.
2. Update the staging models to read the typed columns. Keep each staging model's output columns and types unchanged. Add primary-key tests on staging models only, and no other constraining tests such as `accepted_values`, unless the user asks.
3. Add a dbt-repo CHANGELOG entry if the repo requires one.
4. Lint the changed models as the dbt lint rule in `global/AGENTS.md` says. Rename unnest aliases that shadow a source column, and aliases that are reserved words (`stage` trips RF04).
5. Run `dbt ls -s source:<src>+ --resource-type snapshot`. If it lists any snapshot, add `--exclude resource_type:snapshot` to the build commands below. Add no other `--exclude` or flag unless `dbt ls` shows it is needed.
6. Build in dev with the plain command a teammate can rerun: `dbt build -s source:<src>+` on the default dev target, with one `source:<src>+` selector for each migrated source in the same command, and no `--defer`, state directory or temporary worktree. Save its terminal output: it is the How to Test evidence in step 5.
7. If a warning or failure may come from a stale parent, confirm it with a deferred build. Without defer, parents outside the selection come from `dev_*` copies, which may be stale: in our run, stale dev Zoho tables caused 2 dev-only warnings. To defer:
   - create a temporary git worktree at HEAD and run `dbt parse --target prod --target-path <state_dir>` there
   - run `dbt build -s source:<src>+ --exclude resource_type:snapshot --defer --favor-state --state <state_dir>`. Snapshots are always excluded here, because comparing a dev parse with a prod parse marks them modified for no reason.
8. For each built model, compare dev with prod on row count, plus the column, type and null check in `global/AGENTS.md`. Compare rows only if the user asks.
9. For each test warning or failure, check whether prod has it too, through Elementary `elementary_test_results` or by running the compiled test SQL against the prod relation.
10. Before you blame the migration for a schema diff, check the prod table's `last_modified_time`. A stale prod table causes false diffs.
11. Remove any temporary worktree and state directory.
12. Report value changes (see the gotchas) to the user in the thread. They stay out of the PR.

Done when: the plain build's output is saved, every model shows matching columns, types and null shares (or an explained difference), every warning and failure is classed as also in prod or new, and no temporary worktree remains.

### 5. Open a draft PR and triage CI

1. Find the links. Search Notion for the migration ticket or doc, and Linear for a ticket. Use only links you found; if none exist, say so to the user.
2. Render the saved `dbt build` output to a PNG (for example, convert the ANSI log to HTML and capture it with headless Chrome `--screenshot`). Keep it local, show it to the user in the thread as an image, not only as text, and give its path. GitHub has no API for PR image uploads, and the image must never go to a public URL.
3. Commit with a conventional commit, push, and open a draft PR titled `<Linear ID>: <summary>` (for example `DAT-123: migrate HubSpot to src_hubspot_v2`) with the repo's PR template. Write the whole body as bullet points, not paragraphs. Add no "data changes to expect downstream" or "model changes" section. The body has these sections:
   - Summary: one bullet on what moved where, then:
     - **Loader and tooling changes**: one table shared by every source, for loader-only changes from the Airbyte upgrade, such as v1 raw `_airbyte_raw_*` JSON to Destinations V2 typed tables, metadata columns, `loaded_at_field`, table renames, JSON parsing replaced by typed columns, and number normalisation (`1.0` becomes `1`).
     - **<source> connector changes**: one section per source, for changes from the source connector version itself, such as streams added or removed, columns or `properties` keys added, removed or retyped, sync mode and history range. Give each a brief downstream impact as `model.dimension`. Leave out changes nothing downstream reads, such as streams no model selects.
   - Changes: a file-level list of what the PR changes.
   - Links: the Notion page or pages and the Linear ticket.
   - How to Test: the exact commands a teammate runs from the branch with dbt set up. Use one command that covers every migrated source, for example `dbt build -s source:src_a+ source:src_b+ source:src_c+` on the default dev target, and the same selection with `dbt test` to rerun tests. Then the result's summary lines, and the placeholder `<!-- SCREENSHOT: drag dbt-build.png here -->` for the user. For each warning or failure, say whether it also occurs in prod.
   - CI status: filled in at item 6.
   - After merge: actions such as turning off the old connection.
4. Subscribe to CI and PR comments. If the subscription fails, tell the user why (for example, the agent cannot access the repo with the user's GitHub account).
5. When CI finishes, check which models it actually built, then judge it by whether the PR adds new failures, not by whether it is green. Sort each failure into new or pre-existing:
   - find the same failing node in other branches' recent runs: `gh run list --workflow <ci> --limit 10`, then `gh run view <id> --log | grep -E "Database Error in|Failure in test"`
   - check whether the failing node is downstream of the changed source at all
6. Report the sorted failures to the user, and write the CI status section. For a failure outside the PR, say so, mark it unresolved, and list the run IDs and the fix PR if one exists. Push fixes only if the user asks. Merge the base branch after the fix lands. An unrelated open CI-fix branch stays out of the migration branch: merging one in our run fixed one of two failures, conflicted, and doubled the review diff.

Done when: the draft PR is open with its Linear-ID title, all 6 sections and the screenshot placeholder, the user has the PNG path, and every CI failure is reported as new or pre-existing with its evidence.

## Gotchas

- `bq query "<sql>"` fails with a confusing absl recursion error when the SQL starts with a `--` comment. Pipe the SQL through stdin.
- `json_type(blob[key])` with a dynamic key is extremely slow on wide JSON (minutes, or never finishing, on 145k rows by 500 keys). A CTE holding `parse_json(...)` is re-evaluated for each reference. Use `json_keys()` for key sets, and a regex token scan over `to_json_string(...)` for value types. The bundled SQL does both.
- The BigQuery JSON type normalises numbers (`1.0` becomes `1`), so a string extracted from JSON may change text.
- Value changes can be fixes. The old Airbyte raw data had `hs_is_closed_won = true` for every HubSpot deal. Report value differences to the user as data changes, not regressions.
- Typed loaders may de-duplicate arrays. HubSpot deal `contacts` lost duplicate IDs.
- Typed timestamps keep milliseconds that old string parsing may have dropped. Use `timestamp_trunc(<col>, second)` to keep the old output.
