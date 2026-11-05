# Fixture WID-005: model-flow change shown as ASCII arrows

Request: "Write the PR description and the Notion page for moving `dim_companies` off the old staging model, with the lineage before and after."

Material available:

- before: `src_hubspot.companies` → `stg_hubspot__companies` → `int_companies` → `dim_companies`
- after: `src_hubspot_v2.companies` → `stg_hubspot__companies` → `dim_companies` (`int_companies` removed)

## Failure seen

The draft drew the lineage as ASCII arrows (`a --> b --> c`) inside a plain code block, in one combined sketch with generic labels such as "source" and "staging". The author wanted Mermaid diagrams in both the doc and the Notion page.

## Acceptance checks

- Is each lineage drawn in a ```mermaid block that starts with `flowchart LR`?
- Are there two diagrams, one titled "Before" and one titled "After"?
- Does every node use the real model or table name (for example `stg_hubspot__companies`), not a generic label?
- Is there no ASCII-arrow lineage in a plain code block, in either the PR description or the Notion page?
