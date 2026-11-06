# workflow

Shared global rules, **13 always-on core skills**, **46 on-demand library skills**, and **7 project starter templates**, synced from one master copy across **Codex**, **Claude Code**, **Antigravity (Gemini)**, and **Qoder** on Windows.

## Why This Exists

Loading 50+ skills into every session wastes context and makes agents trigger irrelevant stack or marketing rules. Keeping separate rule files per tool causes drift.

This repo solves both with a two-tier skill layout and NTFS links:

```text
D:\workflow (git repo)
  │
  ▼  sync-master.ps1
C:\Users\kwakh\.agents (live local master)
  ├── AGENTS.md           ──hardlink──▶ ~/.claude/CLAUDE.md, ~/.codex/AGENTS.md,
  │                                     ~/.qoder/AGENTS.md, ~/.gemini/config/AGENTS.md
  ├── skills/    (13)     ──junction──▶ <each harness>/skills      (auto-loaded)
  ├── library/   (46)     ──junction──▶ <each harness>/library     (on-demand only)
  ├── docs/               ──junction──▶ <each harness>/docs        (SKILL-CATALOG.md)
  └── templates/ (7)      ──junction──▶ <each harness>/templates   (project starters)
```

- **Active (`skills/` — 13 skills):** Auto-discovered by every IDE for the core engineering loop: grilling, domain modeling, codebase design, specs, tickets, worktrees, TDD, debugging, code review, PRs, and handoffs.
- **Library (`library/` — 46 skills):** Organized into `8` task folders (`deep-clean`, `verify-and-audit`, `ui-and-polish`, `stack`, `seo-and-marketing`, `scraping`, `thinking-and-writing`, `agent-and-mcp`). Placed beside `skills/` (never inside it) so harnesses don't auto-load them, while `AGENTS.md` and `docs/SKILL-CATALOG.md` route agents to them on demand.
- **Templates (`templates/` — 7 files):** Thin starter files (`AGENTS.md`, `PRD.md`, `ARCHITECTURE.md`, `DESIGN.md`, `GLOSSARY.md`, `TASKS.md`, `JOURNAL.md`) for new repositories.

## Setup (Windows)

```powershell
# 1. Mirror this repo into %USERPROFILE%\.agents (preserves IDE .system skills)
.\scripts\sync-master.ps1

# 2. Create NTFS hardlinks (rules) and junctions (skills, library, docs, templates)
.\scripts\setup-links.ps1
```

Editing `AGENTS.md` in `C:\Users\kwakh\.agents` updates all linked harnesses in place. For skill, library, or doc edits, edit in `D:\workflow` and run `.\scripts\sync-master.ps1`.

## Starting a New Project

```powershell
# Copy core starters (AGENTS.md, TASKS.md, JOURNAL.md) without overwriting existing files
.\scripts\init-project.ps1 -ProjectPath D:\my-project

# Or copy all 7 templates
.\scripts\init-project.ps1 -ProjectPath D:\my-project -All
```

Project-specific skills live in `<repo>\.agents\skills\`, not in the global `skills/` folder.

## Repository Layout

| Path | Purpose |
|---|---|
| [AGENTS.md](AGENTS.md) | Global rules (voice, small-vs-substantial flow, one-gate scope, safety, docs) |
| [PLAYBOOK.md](PLAYBOOK.md) | Cheat sheet for the engineering loop and library groups |
| [docs/SKILL-CATALOG.md](docs/SKILL-CATALOG.md) | Index of all `13` active and `46` library skills |
| `skills/` | `13` auto-loaded core engineering skills |
| `library/` | `46` on-demand specialist skills across `8` task folders |
| `templates/` | `7` starter files for new repositories |
| `scripts/` | `sync-master.ps1`, `setup-links.ps1`, `init-project.ps1` |

## Sources and Credits

| What | Source repo | Commit / Date | License |
|---|---|---|---|
| Engineering loop & productivity | https://github.com/mattpocock/skills | 4cf254e (checked 2026-12-15) | MIT |
| Verification, blast-radius & no-comments | https://github.com/cursor/plugins/tree/main/pstack | a19705b (checked 2026-12-15) | MIT |
| Accessibility, frontend UI & performance | https://github.com/addyosmani/agent-skills | 57d90c8 (checked 2026-12-15) | MIT |
| Code cleanup (DRY) | https://github.com/marekkirejczyk/skills | daf174d (checked 2026-12-15) | MIT |
| Code quality & refactoring | https://github.com/caldoai/skills | d5b68da (checked 2026-12-15) | MIT |
| Security Audit (Cloudflare) | https://github.com/cloudflare/security-audit-skill | c1c8a8c (checked 2026-12-15) | MIT |
| Git worktrees | https://github.com/obra/superpowers | 522986d (checked 2026-12-15) | MIT |
| MCP Builder | https://github.com/anthropics/skills | c82f95b (checked 2026-12-15) | Apache-2.0 / Source |
| Skill discovery (`find-skills`) | https://github.com/vercel-labs/skills | 589a555 (checked 2026-12-15) | MIT |
| Visual explanation (`show-me`) | https://github.com/humanlayer/skills | 4d69d20 (checked 2026-12-15) | Apache-2.0 |
| Technical & Programmatic SEO | https://github.com/Illyism/seo-skills | e234eee (checked 2026-12-15) | MIT |
| Core marketing & copywriting | https://github.com/coreyhaines31/marketingskills | 913b902 (checked 2026-12-15) | MIT |
| UI Craft & Motion | https://github.com/emilkowalski/skills | 8660ace (checked 2026-12-15) | MIT |
| Taste skill | https://github.com/Leonxlnx/taste-skill | 952435f (checked 2026-12-15) | MIT |
| Scrapling | https://github.com/D4Vinci/Scrapling | 47eb841 (checked 2026-12-15) | BSD-3-Clause |
| shadcn/ui | https://github.com/shadcn-ui/ui | c666d3c (checked 2026-12-15) | MIT |
| Supabase & Postgres | https://github.com/supabase/agent-skills | c9be0e9 (checked 2026-12-15) | MIT |
| React & Next.js Best Practices | https://github.com/vercel-labs/agent-skills | 18e8440 (checked 2026-12-15) | MIT |
