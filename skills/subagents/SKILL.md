---
name: subagents
description: Use when spawning subagents, to give each role the right model and keep builders, reviewers and explorers in their lane.
---

# Subagents

Give each subagent the model for its role, and keep it inside that role. A model the user names always overrides the table.

| Role | Model | Effort | Machine | What it may do |
| - | - | - | - | - |
| explorer | `openai/gpt-6-luna` | high | shared, read-only | map code paths and gather evidence; cite files, symbols and line numbers; never edits |
| builder | `openai/gpt-6.1-terra` | medium | fresh, one writer per file | one bounded change; reports the files it changed and exactly what it verified |
| reviewer | `openai/gpt-6.2-sol` | high | shared, read-only | findings with file and line references; says when there are none |
| deep reviewer | `openai/gpt-6.3-astra` | high | shared, read-only | independent read for architecture, risk and regressions |

## Rules

- Skip subagents for one- or two-file work; do it directly.
- A subagent starts from its prompt alone and never sees this conversation: put the task, the constraints and how to verify in the prompt.
- Give pointers, not transcript: file paths, the decision and the expected result.
- A reviewer never edits, a builder never reviews its own work, an explorer never proposes a design.
- When two subagents would touch the same file, run them in order rather than in parallel.
- Read every diff and re-run the relevant check before accepting a result.
- Spend up only when the task earns it: a mechanical edit does not need Astra, and a hard architecture read does not belong on Luna.
- At most 8 subagents run at once, and a start past that cap is refused rather than queued: batch the work and read the refused entries instead of spawning in a loop. Drafts hold no slot.
- If a subagent stalls or comes back vague, retry once with a tighter prompt naming the exact file and question. If it fails again, report the failure; never drop that slice silently.
- Every subagent ends with the same three lines: what changed, what it verified, what is still open.
