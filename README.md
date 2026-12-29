# workflow

Context-lean agent rules, 14 core skills, 46 on-demand library skills, and 4 starter templates.

## Layout

| Path | Contents |
|---|---|
| [AGENTS.md](AGENTS.md) | Global rules: voice, workflow, scope gates, safety, docs |
| [docs/skill-index.md](docs/skill-index.md) | Index of all 46 on-demand library skills |
| `skills/` | 14 always-on core loop skills |
| `library/` | 46 specialist skills across 8 task groups |
| `templates/` | 4 starter files (`AGENTS.md`, `PRD.md`, `ARCHITECTURE.md`, `DESIGN.md`) |
| `scripts/` | PowerShell sync, link, and project bootstrap scripts |

## Quick Start (Windows)

```powershell
.\scripts\sync-master.ps1                  # Sync repo to %USERPROFILE%\.agents
.\scripts\setup-links.ps1                  # Link Claude, Gemini, and Codex to master
.\scripts\init-project.ps1 -ProjectPath .  # Copy AGENTS.md (-All for all 4)
```

## Core Loop

1. `grill-with-docs` — sharpen the plan and create glossary/ADRs
2. `to-spec` → `to-tickets` — write spec and ordered vertical slices
3. `implement-spec` — build approved tickets in parallel waves (`tdd`, `using-git-worktrees`, `subagents`)
4. `code-review` — report-only review against standards and spec
5. `pr` / `handoff` — summarize changes or pause cleanly

Load specialist skills on demand from [docs/skill-index.md](docs/skill-index.md).
