# Fixture WID-003: migration design doc with references and goals

Request: "Write a technical doc: Migrate service X to Kubernetes. Context, problem statement, goals (main + side), proposed solutions, then the design."

Material available:

- an RFC page for the company Kubernetes platform
- a deployment guide and a secrets guide
- a past incident page where the old service failed
- a local command log and a schema diff file

## Failure seen

The draft listed related docs in a "References" section at the end, and the agent wrote its own main goals, side goals and non-goals. The author wanted the related docs at the top in a "Doc stack" toggle inside the header callout, and wanted to write the goals personally.

## Acceptance checks

- Is there a toggle named "Doc stack" inside the header callout at the top?
- Does the "Doc stack" toggle list the RFC, both guides, the past incident and the local files?
- Is there no references section at the end of the doc?
- Is the goals section an empty heading, with no drafted goals?
- Do trigger, problem statement and current state still appear before the proposal?
