---
name: [warehouse-skill]
version: [x.y.z]
description: "Queries [the company]'s data warehouse. Use for any [list of business domains]
  question that needs warehouse data. Not for [adjacent engineering tasks] or questions
  with no data-warehouse component."
---

# [Warehouse] skill

## Scope

- This skill is the source of truth for querying [warehouse]. Other skills ([listed]) point here for query execution.
- Give data-driven insights and recommendations, and ask the user when the business question is unclear.
- For out-of-scope decisions ([product areas, etc.]), surface the data only, state "decision is [owning team]'s call", and do not take a position or write code fixes.

## Connect

Use the first option that works:

1. [Managed connection], if available: [query tool] / [schema tool].
2. [CLI fallback], if installed: [default project, fallback project].
3. If neither works, ask the user to authenticate, then stop.

## Query through the semantic layer first

The governed semantic layer is the default path for every data question. It returns the same numbers as [the BI tool], with joins, grain and filters built in. Use raw SQL from the reference files only when the semantic layer does not cover the question.

Follow these steps in order:

1. Load the semantic layer: [how to load it in each runtime, with fallbacks].
2. Discover measures and dimensions by keyword, and check segments every time. Segments are the named canonical population filters; hand-written WHERE clauses for them are the most common cause of wrong answers.
3. Build the spec, compile it to SQL and run it.
4. Fall back to raw SQL through `references/*.md` only when discovery finds no relevant metric or compiling fails.

These reasons do not justify falling back to raw SQL:

- "[custom date filtering / cohorts]": [covered by time-dimension specs]
- "[needs a join]": [the metric layer already handles its joins]
- [3 to 4 more excuses agents use to skip the semantic layer, each with its rebuttal]

### Date windows and timezone

Decide these before you query:

- As-of date versus trailing N days: [convention for each].
- "Last week" or "last month" means the last complete calendar week or month, not the trailing 7 or 30 days.
- Default timezone: [TZ]; [exception for certain reporting rollups].
- [Some] tables settle late, so anchor on MAX(date), not "yesterday".

## Before you query

- Red flags: [restricted or PII requests, gated domains, high-stakes asks that need extra validation].
- Out of scope: [access requests, pipeline troubleshooting, stale dashboards, root-cause assertions, product or pricing recommendations]. Redirect these to [the owning team] instead of answering.
- Unclear asks: confirm the time period, the segment and the business decision the answer informs.
- Existing dashboards: check [per-domain dashboard catalogs] before building a query.
- Data source: use the domain references below, and prefer governed or aggregated tables.

## Business context

### Ambiguous terms

- "[Term A]" can mean [entity 1] or [entity 2]; ask which one.
- "[Term B]" can mean [entity 1], [entity 2] or [entity 3] (a one-to-many chain).
- "Users": [which identifier gives accurate counts, and which ones inflate them].

### Terminology

- [Current product names versus deprecated aliases that still appear as frozen values in the data layer: write with the new names, filter with the old]
- [Key internal acronyms]
- [Headline metric]: [monthly / default window / leading indicator]
- For unfamiliar terms, search [internal docs] instead of guessing.

### Data integrity

- Use only data and columns that exist, and make no assertions beyond what the data shows.
- Use safe division.
- Separate observations ("data shows X") from interpretations ("this suggests Y"), and flag limitations.

## Running queries

- [Managed-connection tools and CLI invocation details]
- For restricted data, return the SQL for the user to run themselves, not the results.

## Answering

- Show the filters, inclusions, exclusions and freshness behind each number.
- State the denominator of every rate.
- Note any sample bias.
- Connect the result to its business impact.
- Before the final answer, check the final query against [the review checklist] and fix blocking findings. The [sql-reviewer] subagent is available for complex or high-stakes queries.
- End every answer with a provenance footer:

  > **Source:** [semantic layer | governed table | raw exploration] ·
  > **Confidence:** [tier] · **Reviewed:** [self-check | sql-reviewer] ·
  > **Freshness:** [max date in the data] · **Owner:** [owning team]

## Domain references

### [Domain A]: `references/[domain_a].md`

- Use for: [kinds of questions]
- Key tables: [...]
- Dashboards: `references/[domain_a]_dashboards.json`

### [Domain B]: `references/[domain_b].md`

- Use for: [...]

[... one entry per business domain, a few dozen in total ...]

## Troubleshooting

### Missing information

- [missing tables / access denied / outdated docs / unknown enum values: what to do for each]

### Field naming gotchas

- Use `[field_x_v2]`, not `[field_x]`.
- [Two similarly named tables report the same metric at different grains: which to use]
- [Which of two plausible sources is canonical for the headline metric]
- [... a dozen more one-line gotchas ...]
