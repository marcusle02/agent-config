# AHI-001: insert-only Orca tables and archive tables

## Input

For the Orca imports in bi.holistics.io, add `archive_conversations` and `archive_chat_messages` for all 3 regions, switch the regional tenant datasets to them, and make sure `llm_calls` and `chat_messages` only append new rows.

## Failure seen

- The agent switched `llm_calls` and `chat_messages` from Upsert to Append / Insert because they are insert-only. Append re-inserted the full source table every 30 minutes; after 20 days `src_holistics_pgvector_sg.llm_calls` had 78M rows for 88k IDs (about 123 GB across 6 tables), and the dbt snapshots picked up the duplicates.
- The agent proposed an Apply Condition as a cursor; it is a static source filter.
- In the form, a label click did not change the mode radio, and Return in the Increment column dropdown saved `id` instead of `updated_at`.

## Acceptance checks

- [ ] The agent reads the Orca triggers and migrations before choosing a mode, and states that archive rows are insert-only except `archive_conversations` renames
- [ ] Every insert-only table gets Incremental / Upsert on `created_at` + `id`, and `archive_conversations` gets Upsert on `updated_at` + `id`; no import uses Append / Insert
- [ ] Every new import's JSON shows the approved mode, increment column, primary key and a 30-minute schedule before the agent reports it done
- [ ] BigQuery shows `count(*) = count(distinct id)` for all 6 archive tables, and the agent compares at least one region with the source count
- [ ] SG and US model changes go through PRs on `dong-ln-dev`; EU goes through `holistics sync-code`, and local EU files are removed only after sync has stopped
