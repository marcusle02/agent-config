# Holistics Data Import form

How to create and edit imports at bi.holistics.io with Claude in Chrome. Each quirk below once saved a wrong config without an error.

## Create an import

There is no clone action, and the create request body cannot be read back, so build every import through the form at `https://bi.holistics.io/data_imports/new`:

1. Choose the **Database Table** source type.
2. Open the source **Data Source** dropdown, type part of the name (for example `us_pgvector`), click the option.
3. Click the table in the `public` tree. Wait for the preview grid to load.
4. Destination **Data Source**: type `bigquerydw`, click the option.
5. **Schema Name**: type the full dataset name, click the option. The default is `CENSUS`.
6. **Table Name**: type the source table name, then press Tab.
7. In **Sync Configuration**, set each **Destination Data Type**: triple-click the text input (default `string`) and type the type.
8. Select the import mode radio (see "Radios").
9. Set **Increment column** and **Primary Key** (see "Dropdowns").
10. **Add Schedule**: frequency **Every**, interval **30 minutes**, **Submit**.
11. Click **Validate Sync Config** and wait for "Table structure validated".
12. Click **Save and Execute**. The page redirects to `/data_imports?recent=<id>`; the new ID is in the URL.

## Quirks

### Scrolling

- Scrolling over the preview grid scrolls the grid, not the page. Scroll at the lower right of the page.
- The column list has its own scroll. Use `find` to get a ref for rows below the fold (for example `updated_at`).

### Radios

- Clicking the label ("Append / Insert") by element ref does not change the selection. Click the small radio circle by coordinate.
- Zoom on the Import Mode block after clicking and confirm the filled circle moved.

### Dropdowns

- Pressing Return in the Increment column dropdown picks the first listed option (usually `id`), not the one you typed. Type to filter, then click the option.
- Zoom on both fields after choosing and confirm they read, for example, `updated_at` and `id`.

### Edit pages

- On `/data_imports/<id>/edit`, **Schema Name** can show a spinner for several seconds. Wait until it shows the dataset before saving.
- After a mode change, the Validate button stays disabled with "Table structure validated". Save works without validating.
- The schedule has a trash icon next to **Edit**. Clicking it removes the schedule from the form; **Save** applies it.
- **Add Note** is stored as the import's `title`.

## Read an import back

Run this in a bi.holistics.io tab to check saved state:

```js
const o={}; for (const id of [/* ids */]) { const j=await (await fetch(`/data_imports/${id}.json`,{headers:{Accept:'application/json'}})).json(); o[id]=[j.dest_schema_name+'.'+j.dest_table_name, j.import_mode, j.table_config.increment_column, j.table_config.increment_pk_key, j.schedule?j.schedule.repeat:'NO SCHEDULE', (j.last_run_job||{}).status].join(' | ');} o
```

`import_mode` reads `full`, `insert` or `upsert`. Source data source IDs are in `source_config.dbtable.ds_id`.

## Query a source table

Use `https://bi.holistics.io/adhoc/query_editor`. Pick the source data source in the **Data Source** dropdown (type `repl` to list them). Results render in a grid that `get_page_text` can read; aggregate into one row per table (for example with `string_agg`) so the text stays short.
