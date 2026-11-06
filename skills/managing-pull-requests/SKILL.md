---
name: managing-pull-requests
description: Creates and updates pull requests, writes PR descriptions and changelogs, handles review replies, and requests reviewers with Slack DMs. Use when opening or editing a PR, adding a reviewer, replying to review comments, or preparing a PR for review.
---

# Managing pull requests

Prepare a reviewable PR, report only observed evidence, and notify requested reviewers when it is ready.

## Prepare or update a PR

1. Read the repository guidance, PR template, target branch and current diff. Load `clear-writing` before drafting the description.
2. Before editing a shared branch, pull its latest changes. Before editing an existing PR description, read its current body and preserve others' edits and structure.
3. Keep the title and description consistent with repository conventions and the actual diff. Use bullets with one fact or action each; at most a one- or two-sentence lead paragraph.
4. Write one short changelog line covering all changes and sources in this PR. Start with its Linear issue when one exists, for example `- DAT-123: ...`; do not invent an issue.
5. Add no AI attribution to PR titles, descriptions or comments. Follow the global commit-attribution and published-history rules.

## Description and evidence

- **How to test:** only complete, rerunnable commands and a brief purpose for each. Keep the setup needed to run a command with that command.
- **Test results:** a separate section when needed, one observed check per bullet. Include only results supported by actual output; mark checks that were not run instead of implying success.
- **Lineage:** load `writing-investigation-docs` when showing a DAG or model flow, and follow its Mermaid `flowchart LR` rules with real model names and Before/After diagrams for changes.
- **After merge:** list only verified remaining actions. Distinguish merged code from deployed behavior and do not execute deployments without authorization.

## Requested reviewers

When Marcus asks to add a PR reviewer, the request authorizes both the GitHub review request and a Slack DM. Do not ask separately about the DM.

1. Resolve the named GitHub and Slack identities from available tools.
2. Request the review on GitHub. If the PR is still draft or unfinished, send the DM only once it is ready to review; do not mark a draft ready without authorization.
3. Once ready, send a one-line Slack DM containing a brief review request and the PR link. Load `slack-messaging` before sending. Do not repeat a notification already sent for the same request.
4. Keep agent prefixes and thread links out of the authored DM. Connector-added attribution is separate; only promise to remove it when a supported setting is verified.
5. Confirm the GitHub review request and DM delivery without linking the Slack message or thread. If either action fails, say which one remains incomplete.

## Review replies

- When a review comment is resolved by a commit or another PR, reply with a verb and a link only: `Fixed at <commit link>` or `Migrated Zendesk to <PR link>`.
- Preserve published history when updating the PR: push a new commit rather than amending a pushed commit or force-pushing.

## Done when

- The saved PR body matches the intended changes and separates test commands from observed results.
- Requested reviewers are present on GitHub, and ready-for-review DMs are confirmed sent or explicitly reported as incomplete.
- The final reply links the PR and states what remains unmerged, undeployed or unverified.
