# Add an imported table to the regional tenants

Each region's tenant has its own AML project. The same model goes into all 3, with only the dataset name in `table_name` changed.

## Model shape

- File: `bigquerydw/src_holistics_<table>.model.aml`. For an Orca archive table: `src_holistics_archive_<table>`.
- Model name equals the file name. No region in the model name or the file name.
- `data_source_name: 'bigquerydw'`
- `table_name: '`src_holistics_pgvector_<region>`.`<table>`'` (or `src_holistics_<region>` for prod DB tables)
- One dimension per imported column. Mark `id` with `primary_key: true`.
- Add the model to the dataset Marcus names, for example `orca_replica/ai_billing_monitoring.dataset.aml`.
- Before removing or renaming a model or dimension, `git grep` the repo for references and update every one.

Write the model once in SG, then copy it to US and EU, replacing only the region in `table_name`.

## SG and US: git

1. In `holistics/data-sg` and `holistics/data-us`, check out `dong-ln-dev`, `git fetch`, and fast-forward it to `origin/master`.
2. Edit the files. Use `git mv` for renames.
3. Validate (see "Validate").
4. Commit with a conventional message, push `dong-ln-dev`, open a PR to `master`. Add later changes as new commits on the same PR.

Done when each PR contains only the intended files (`gh pr view <n> --json files,commits`).

## EU: sync-code

`holistics/data-eu` does not track the EU tenant (its last commit is from August 2026), so edit through the EU IDE branch:

1. Marcus runs `! holistics auth eu` (browser OAuth; the agent cannot complete it).
2. In `data-eu`, run `holistics sync-code -b .`, then `holistics sync-code --status .` until it shows the process alive and "sync is up-to-date". If the process died, start it again.
3. Confirm the files you expect (for example `bigquerydw/`, the dataset) exist locally and match the SG version from before your change.
4. Make the change. For a rename, write the new file and delete the old one.
5. Check the sync log (`~/.holistics/sync/<id>/sync.log`) for `pushed` and `deleted` lines for every changed file.
6. Validate.
7. Marcus publishes in the EU IDE.
8. After Marcus confirms the publish: `holistics sync-code --stop .`, confirm `--status` shows "not running", then `git checkout --` the modified files and `git clean -fd` the pulled paths. Confirm `git status --porcelain` is empty.

Clean up only after sync has stopped. While sync runs, a local delete is pushed to the EU IDE.

## Validate

- `holistics aml validate` needs a session on the tenant's server. Marcus runs `! holistics auth us`, `! holistics auth eu` or `! holistics auth apac` (SG). `holistics auth` with no server needs an interactive terminal and fails in `!` mode.
- The output prints "Please re-authenticate" and checks nothing when the session has expired. Treat that as not validated.
- The tenants have pre-existing errors in unrelated datasets. Compare the error list with `origin/master` in a separate worktree (`git worktree add`), not with `git stash`, which drops staged renames.

Done when no error names a file you changed.
