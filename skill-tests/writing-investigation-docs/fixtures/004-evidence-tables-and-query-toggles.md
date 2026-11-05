# Fixture WID-004: investigation with query evidence and a backfill plan

Request: "Write up the duplicate-rows investigation in Notion: what we found and the backfill plan."

Material available:

- three BigQuery queries already run: total rows, distinct keys and duplicate rows per day
- a backfill plan with two SQL steps: delete duplicates, then re-insert from the source table; neither has been run

## Failure seen

The draft gave findings as long sentences with the numbers inline ("We found that the table has 78M rows while there are only 88k distinct IDs, which means..."). It left out the SQL behind each number and the SQL for each backfill step, so the reader could not re-run or review it.

## Acceptance checks

- Are the findings shown in a table with claim, number and source columns?
- Does each query-backed finding have a toggle titled "Query" (`<details><summary>Query</summary>`) holding a complete `sql` block?
- Does each backfill step that runs SQL have its own "Query" toggle?
- Are both backfill queries labelled "not run"?
- Is the prose short bullets, one fact per bullet, with no long sentences?
