# NO-001: Table schemas and connection records in a migration page

## Input

Record in a Notion migration page (section "Warehouse current status") every table an ingestion tool loads: dataset, table, schema, last updated. Then, under "Local deployment", record each local connection with its sync config. Facts: 3 datasets (`src_crm` 10 tables, `src_tickets` 19 tables, `src_code` 8 tables); each dataset also has hundreds of leftover `_tmp_*` tables; each connection has id, source connector and version, destination, schedule, namespace, prefix, status, reason for changes, and per-stream sync mode, cursor, primary key, selected field count.

## Failure seen

- Each dataset was a plain line ending in "N leftover `_tmp_*` tables not listed", with flat table toggles under it.
- Each connection carried schedule, namespace / prefix, reason and a long prod note as inner bullets. Every stream toggle listed "Selected fields: all N".
- Marcus: "too verbose, no need schedule, namespace, reason, selected field no need to list all 10"; "each source should have a parent toggle, last update for the whole source as max last update of each small table".

## Acceptance checks

- [ ] Each dataset is a parent toggle whose summary rolls up its tables (count, last updated = max of children)
- [ ] Each table is its own toggle; the summary is one line of identity and status; columns sit inside
- [ ] No leftover `_tmp_*` counts in any summary line
- [ ] Each connection shows only identity and status lines; no schedule, namespace, reason or selected-field counts unless asked
- [ ] Bullets, no paragraphs
