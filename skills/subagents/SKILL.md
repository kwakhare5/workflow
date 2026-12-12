---
name: subagents
description: Use when spawning subagents, to give each role the right model and keep Lead, explorers, implementers, and reviewers in their lane.
---

# Subagents

Give each subagent the model for its role, and keep it inside that role. A model the user names always overrides the table. Lead keeps its active model and passes each role's model when spawning subagents; if a harness cannot set a model per subagent, use the active model instead of failing.

| Role | Model | Effort | Machine | What it may do |
| - | - | - | - | - |
| explorer (researcher) | `openai/gpt-6-luna` | high | shared, read-only | map code paths and gather `file:line` evidence; never edits or proposes designs |
| implementer | `openai/gpt-6.1-terra` | medium | fresh, one writer per file | one bounded slice + its tests; reports changed files and exact checks; never widens scope, merges, or reviews its own work |
| reviewer | `openai/gpt-6.2-sol` | high | shared, read-only | diff/spec findings with `file:line` references; says when none; never edits |
| deep reviewer | `openai/gpt-6.3-astra` | high | shared, read-only | high-risk architecture, security, or regression audit; never edits |

## Lead (Orchestrator)

This main chat is the **Lead (orchestrator)**. It owns the plan, split, integration, final checks, and user replies; a subagent only ever executes one assigned slice.

- Plan and split first; give fresh, pointer-only prompts (`file:line`, boundary, constraints, verify command)—subagents never see this chat history.
- Subagents never merge, never change the plan, never widen scope. Wrong slices return to Lead to re-plan.
- Lead reads every diff, merges completed ticket branches locally into the integration branch (no separate merger subagent needed), runs the final check itself, and decides what ships.
- Siblings never talk to or coordinate with each other; all coordination goes through Lead.
- Subagents never spawn child subagents unless the user explicitly approves nested work.

## Rules

- When two subagents would touch the same file, run them in order rather than in parallel.
- Default to 3–4 parallel subagents (max 8 only for clearly disjoint areas); read refused entries instead of looping. Drafts hold no slot.
- If a subagent stalls or returns vague output, retry once with exact files and questions; if it fails again, report the failure—never drop a slice silently.
- Every subagent ends with the same three lines: what changed, what it verified, what is still open.
