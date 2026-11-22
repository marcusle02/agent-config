# Skill sources

| Skill | Source | Upstream commit | Licence | Local changes |
| --- | --- | --- | --- | --- |
| bigquery-query | Chinh's agent-skills `skills/bigquery-query` | `a2710f6` | none stated | dbt lookup path points to local `holistics/dbt` clones |
| clear-writing | Chinh's agent-skills `skills/clear-writing` | `a2710f6` | none stated | "Marcus's default writing skill" |
| delegating-subagents | Chinh's agent-skills `skills/delegating-subagents` | `a2710f6` | none stated | routing rewritten for Claude Code agent types |
| diagram-design | cathrynlavery/diagram-design `skills/diagram-design` | `f3622cf` | MIT | `## Local workflow (Marcus)` section |
| email | Chinh's agent-skills `skills/email` | `a2710f6` | none stated | account table replaced with placeholders for Marcus's mailboxes |
| notion | lox/notion-cli `skills/notion` | `aa6f492` | MIT | `## Personal preferences` from Chinh's agent-skills |
| proto | Chinh's agent-skills `skills/proto` | `a2710f6` | none stated | none |
| readai | Chinh's agent-skills `skills/readai` + `bin/readai` | `a2710f6` | none stated | OAuth client name |
| show-me | humanlayer/skills `plugins/show-me/skills/show-me` | `653b641` | MIT | `## Local guidance` from Chinh's agent-skills; model invocation enabled; artifact path |
| teach | mattpocock/skills `skills/productivity/teach` | `49dd158` | MIT | `## Lesson presentation` from Chinh's agent-skills |
| writing-investigation-docs | Chinh's agent-skills `skills/writing-investigation-docs` | `a2710f6` | none stated | none |
| no-comments | cursor/plugins `harness/pstack/claude-code/skills/no-comments` + `agents/comment-sicko.md` | `792440e` | MIT, © 2026 Lauren Tan | SKILL.md rewritten without pstack dependencies (`comment-sicko` agent type, poteto-mode, `/why`, `/architect`) and set to run after every code change; Comment Sicko brief moved to `references/`, `/why` replaced with `git log -L`/`git blame` |
| fix-agent | local | | | |

Chinh's agent-skills has no licence file. Keep this repository private, and ask Chinh before sharing those skills further.
