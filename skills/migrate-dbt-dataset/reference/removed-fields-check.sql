-- For each column or nested key removed in the new dataset: does the old dataset still hold values?
--
-- Fill in before running:
--   <project>, <old_dataset>, one CTE per stream that lost fields, and one struct per removed field
--   <updated_at_key>: the record's own last-modified key, for example updatedAt
--   <window_start>, <window_end>: about one month. If the old connection stopped syncing, end the window
--     at its last sync, not today:
--       select max(_airbyte_emitted_at) from `<project>.<old_dataset>._airbyte_raw_<stream_a>`
--
-- The window filters on the partition column (_airbyte_emitted_at). An old full-refresh raw table may hold
-- one partition with every row, so the filter may not reduce the scan. Dry-run first.
--
-- Value extraction:
--   scalar column or key:  json_value(_airbyte_data, '$.<column>') or '$.<blob>.<key>'
--   object or array:       to_json_string(json_query(_airbyte_data, '$.<column>'))  (json_value returns null)
--   key with odd chars:    '$.<blob>."<key>"'
--
-- Run through stdin: bq query --use_legacy_sql=false --project_id=<project> < removed-fields-check.sql

with stream_a as (
  select '<stream_a>' as table_name, f.field, f.v
    , safe_cast(json_value(_airbyte_data, '$.<updated_at_key>') as timestamp) as updated_at
  from `<project>.<old_dataset>._airbyte_raw_<stream_a>`
  , unnest([
      struct('<column>' as field, json_value(_airbyte_data, '$.<column>') as v)
      , struct('<array_column>', to_json_string(json_query(_airbyte_data, '$.<array_column>')))
      , struct('<blob>.<key>', json_value(_airbyte_data, '$.<blob>.<key>'))
    ]) as f
  where _airbyte_emitted_at >= '<window_start>' and _airbyte_emitted_at < '<window_end>'
)

, stream_b as (
  select '<stream_b>' as table_name, '<column>' as field
    , json_value(_airbyte_data, '$.<column>') as v
    , safe_cast(json_value(_airbyte_data, '$.<updated_at_key>') as timestamp) as updated_at
  from `<project>.<old_dataset>._airbyte_raw_<stream_b>`
  where _airbyte_emitted_at >= '<window_start>' and _airbyte_emitted_at < '<window_end>'
)

, all_rows as (
  select * from stream_a
  union all select * from stream_b
)

select
  table_name
  , field
  , count(*) as rows_in_window
  , countif(v is not null and v not in ('null', '[]', '')) as rows_with_value
  , countif(updated_at >= '<window_start>' and v is not null and v not in ('null', '[]', '')) as rows_with_value_updated_in_window
  , count(distinct v) as distinct_values
  -- digits masked so the sample shows the value's shape, not its content
  , string_agg(distinct regexp_replace(v, r'[0-9]+', '<n>'), ' | ' limit 3) as value_shapes
from all_rows
group by 1, 2
order by 1, 2
