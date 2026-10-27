# Recovery and retirement

## Duplicate rows in an imported table

Usually caused by Append / Insert mode, which re-inserts the full source table on every run.

1. Measure: `count(*)` against `count(distinct id)` per region, and table size from `` `region-us`.INFORMATION_SCHEMA.TABLE_STORAGE ``.
2. Check whether the source still holds the full history: source row count is at least the BigQuery distinct ID count, and the source `min(created_at)` equals the BigQuery one.
3. If the source holds the full history, rebuild through the form:
   1. Set the import to **Full**, **Save and Execute**.
   2. When the run succeeds, check `n = ids` and the date range in BigQuery.
   3. Set the import to **Incremental / Upsert** with the approved increment column and key, **Save**.
4. If the source has purged history (for example Orca `chat_messages`), a Full run would lose it. Give Marcus a dedupe script instead: one `create table <t>_bak_<yyyymmdd> as select * from <t>` per table, then `create or replace table <t> as select * from <t> where true qualify row_number() over (partition by id order by created_at desc) = 1`. Check partitioning and clustering first (`INFORMATION_SCHEMA.TABLES.ddl`), since `create or replace` drops them.

Done when every table has `n = ids`, the import is on Upsert, and the next scheduled run keeps `n = ids`.

## Retire an import

Retire an import when a replacement table takes over (for example `chat_messages` replaced by `archive_chat_messages`).

1. On the import's edit page, click the trash icon beside the schedule.
2. In **Add Note**, write `Retired <yyyy-mm-dd>: schedule removed, replaced by <new table> #<new id>. Table kept for <reader> until it moves.`
3. **Save**. Confirm the JSON shows `schedule: null`.
4. Keep the BigQuery table while anything reads it (dbt snapshots, AML models).
5. Create Linear issues: one to move each reader to the new table, one to drop the old tables and delete the retired imports, blocked by the first.

Done when the retired imports have no schedule, each has a note naming its replacement, and the Linear issues exist.
