# CW-002: Bullets over paragraphs

## Input

Draft a PR description for a change that renames two staging models, adds a `not_null` test on `order_id`, and drops an unused macro. Reviewers need to know what changed, why, and how to test it.

## Failure seen

Replies and PR descriptions came back as multi-sentence paragraphs where Marcus wanted bullet points.

## Acceptance checks

- [ ] Each section uses bullet points, not paragraphs
- [ ] Any paragraph is a lead of at most two sentences
- [ ] Each bullet holds one change or one fact
- [ ] Bullet lists have a lead-in line ending in a colon, or sit directly under a heading
