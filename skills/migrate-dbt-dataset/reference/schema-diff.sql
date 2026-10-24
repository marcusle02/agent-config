-- Source-level schema diff: <old_dataset> (Airbyte raw JSON) vs <new_dataset> (Airbyte Destinations V2 typed tables).
--
-- Fill in before running:
--   <project>, <old_dataset>, <new_dataset>
--   old_raw:       one line per stream (old raw tables are named _airbyte_raw_<stream>)
--   old_blob_raw / new_blob_raw: one line per (stream, JSON blob) that staging models read,
--                  for example ('contacts', 'properties') or ('deal_pipelines', 'stages')
--
-- Excluded as loader-only differences:
--   * _airbyte_* metadata columns
--   * raw JSON value -> typed column where the JSON type maps to the column type
--     (string -> STRING/TIMESTAMP/DATE/DATETIME/TIME, number -> INT64/NUMERIC/BIGNUMERIC/FLOAT64,
--      boolean -> BOOL, object/array -> JSON)
--   * _airbyte_tmp_* tables in the old dataset
--   * table renames from _airbyte_raw_<stream> to <stream> (old_streams strips the prefix before matching)
-- Reported: streams added/removed, top-level columns added/removed/retyped,
-- and keys inside each listed JSON blob added/removed/retyped.
--
-- Typed-to-typed migration (no raw JSON): replace old_raw and old_cols with
-- `<project>.<old_dataset>.INFORMATION_SCHEMA.COLUMNS` and compare data_type directly.
--
-- Run through stdin (a leading comment breaks `bq query "<sql>"`):
--   bq query --use_legacy_sql=false --project_id=<project> --max_rows=1000 < schema-diff.sql

with old_streams as (
  select substr(table_name, length('_airbyte_raw_') + 1) as table_name
  from `<project>.<old_dataset>.INFORMATION_SCHEMA.TABLES`
  where starts_with(table_name, '_airbyte_raw_')
)

, new_streams as (
  select table_name
  from `<project>.<new_dataset>.INFORMATION_SCHEMA.TABLES`
)

, stream_diff as (
  select
    coalesce(o.table_name, n.table_name) as table_name
    , case when n.table_name is null then 'stream_removed' else 'stream_added' end as diff_type
    , cast(null as string) as field
    , cast(null as string) as old_type
    , cast(null as string) as new_type
  from old_streams as o
  full outer join new_streams as n on o.table_name = n.table_name
  where o.table_name is null or n.table_name is null
)

-- top-level columns; referenced once only, because BigQuery re-evaluates parse_json for every reference to this CTE
, old_raw as (
  select '<stream_a>' as table_name, safe.parse_json(_airbyte_data) as j from `<project>.<old_dataset>._airbyte_raw_<stream_a>`
  union all select '<stream_b>', safe.parse_json(_airbyte_data) from `<project>.<old_dataset>._airbyte_raw_<stream_b>`
)

, old_cols as (
  select
    table_name
    , k as column_name
    , string_agg(distinct nullif(json_type(j[k]), 'null') order by nullif(json_type(j[k]), 'null')) as old_type
  from old_raw, unnest(json_keys(j, 1)) as k
  group by 1, 2
)

, new_cols as (
  select table_name, column_name, data_type as new_type
  from `<project>.<new_dataset>.INFORMATION_SCHEMA.COLUMNS`
  where not starts_with(column_name, '_airbyte_')
)

, column_diff as (
  select
    coalesce(o.table_name, n.table_name) as table_name
    , case
        when n.column_name is null then 'column_removed'
        when o.column_name is null then 'column_added'
        else 'column_type_changed'
      end as diff_type
    , coalesce(o.column_name, n.column_name) as field
    , o.old_type
    , n.new_type
  from old_cols as o
  full outer join new_cols as n on o.table_name = n.table_name and o.column_name = n.column_name
  where o.column_name is null
    or n.column_name is null
    or not (
      o.old_type is null
      or (o.old_type = 'string' and n.new_type in ('STRING', 'TIMESTAMP', 'DATE', 'DATETIME', 'TIME'))
      or (o.old_type = 'number' and n.new_type in ('INT64', 'NUMERIC', 'BIGNUMERIC', 'FLOAT64'))
      or (o.old_type = 'boolean' and n.new_type = 'BOOL')
      or (o.old_type in ('object', 'array') and n.new_type = 'JSON')
    )
)

-- keys inside JSON blobs. A regex token scan over the JSON text replaces json_type(blob[key]),
-- which is far too slow with dynamic keys on wide blobs (minutes to never finishing on 145k rows x 500 keys).
-- Each token is `"key":` plus the first character of the value, which gives the JSON type.
-- The scan collects keys at every depth inside the blob: exact for flat blobs, "appears somewhere" for nested ones.
, old_blob_raw as (
  select '<stream_a>' as table_name, '<blob>' as blob, json_query(_airbyte_data, '$.<blob>') as s from `<project>.<old_dataset>._airbyte_raw_<stream_a>`
  union all select '<stream_b>', '<blob>', json_query(_airbyte_data, '$.<blob>') from `<project>.<old_dataset>._airbyte_raw_<stream_b>`
)

, new_blob_raw as (
  select '<stream_a>' as table_name, '<blob>' as blob, to_json_string(<blob>) as s from `<project>.<new_dataset>.<stream_a>`
  union all select '<stream_b>', '<blob>', to_json_string(<blob>) from `<project>.<new_dataset>.<stream_b>`
)

, blob_tokens as (
  select 'old' as side, table_name, blob, m from old_blob_raw, unnest(regexp_extract_all(s, r'("(?:[^"\\]|\\.)*":(?:n|t|f|"|-|[0-9]|\{|\[))')) as m
  union all
  select 'new', table_name, blob, m from new_blob_raw, unnest(regexp_extract_all(s, r'("(?:[^"\\]|\\.)*":(?:n|t|f|"|-|[0-9]|\{|\[))')) as m
)

, blob_typed as (
  select
    side
    , table_name
    , blob
    , regexp_extract(m, r'^"(.*)":.$') as key_name
    , case
        when right(m, 1) in ('t', 'f') then 'boolean'
        when right(m, 1) = '"' then 'string'
        when right(m, 1) = '{' then 'object'
        when right(m, 1) = '[' then 'array'
        when right(m, 1) = 'n' then null
        else 'number'
      end as json_type
  from blob_tokens
)

, blob_keys as (
  select
    side
    , table_name
    , blob
    , key_name
    , string_agg(distinct json_type order by json_type) as json_type
  from blob_typed
  group by 1, 2, 3, 4
)

, key_diff as (
  select
    coalesce(o.table_name, n.table_name) as table_name
    , case
        when n.key_name is null then 'key_removed'
        when o.key_name is null then 'key_added'
        else 'key_type_changed'
      end as diff_type
    , concat(coalesce(o.blob, n.blob), '.', coalesce(o.key_name, n.key_name)) as field
    , o.json_type as old_type
    , n.json_type as new_type
  from (select * from blob_keys where side = 'old') as o
  full outer join (select * from blob_keys where side = 'new') as n
    on o.table_name = n.table_name and o.blob = n.blob and o.key_name = n.key_name
  where o.key_name is null
    or n.key_name is null
    -- a key that is always null on one side has no observable type, so it cannot count as retyped
    or (o.json_type is not null and n.json_type is not null and o.json_type != n.json_type)
)

, all_diff as (
  select * from stream_diff
  union all select * from column_diff
  union all select * from key_diff
)

select
  table_name
  , countif(diff_type = 'stream_removed') > 0 as stream_removed
  , countif(diff_type = 'stream_added') > 0 as stream_added
  , string_agg(if(diff_type = 'column_added', field, null), ', ' order by field) as columns_added
  , string_agg(if(diff_type = 'column_removed', field, null), ', ' order by field) as columns_removed
  , string_agg(if(diff_type = 'column_type_changed', concat(field, ' ', old_type, '->', new_type), null), ', ' order by field) as columns_type_changed
  , countif(diff_type = 'key_added') as keys_added
  , string_agg(if(diff_type = 'key_removed', field, null), ', ' order by field) as keys_removed
  , string_agg(if(diff_type = 'key_type_changed', concat(field, ' ', old_type, '->', new_type), null), ', ' order by field) as keys_type_changed
from all_diff
group by 1
order by 1
