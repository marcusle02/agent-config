# Fixture WID-004: author states goals in the prompt

Request: "Write a technical doc: Migrate service X to Kubernetes. Context, problem statement, goals, proposed solutions, then the design. Goals: get syncs running again asap on the new k8s platform, alerting so we dont miss failures like last time, should be rebuildable from git not someone's memory."

Material available:

- an RFC page for the company Kubernetes platform
- a past incident page where a failure went unnoticed for weeks

## Failure risk

The agent either drops the author's goals and leaves the section empty, adds goals of its own, or pastes the author's wording unedited.

## Acceptance checks

- Does the goals section contain exactly 3 goals?
- Does each goal keep the author's meaning: syncs running on the new platform, alerting on failures, rebuildable from Git?
- Is each goal rewritten in clear text (no "asap", no "dont", full sentences or clean list items)?
- Are there no extra goals, side goals or non-goals the author did not state?
