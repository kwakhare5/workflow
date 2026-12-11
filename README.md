# workflow

A curated, context-lean collection of global agent rules (`AGENTS.md`), **14 always-on core skills**, **46 on-demand specialist library skills**, and **7 project starter templates**.

## What This Repo Is

Loading 50+ skills into every session wastes context tokens and triggers unrelated stack or marketing rules on the wrong repo. This repository separates instructions into two tiers:

- **`skills/` (14 active core skills):** Universal engineering-loop skills meant to stay auto-loaded (`grilling`, `grill-with-docs`, `domain-modeling`, `codebase-design`, `to-spec`, `to-tickets`, `using-git-worktrees`, `tdd`, `implement-spec`, `diagnosing-bugs`, `code-review`, `pr`, `handoff`, `subagents`).
- **`library/` (46 on-demand skills across 8 task groups):** Specialist skills kept separate from `skills/` so harnesses do not auto-load them on every prompt. Agents consult [docs/SKILL-CATALOG.md](docs/SKILL-CATALOG.md) and read only the skill or task folder needed:
  - `deep-clean` — DRY cleanup, architecture review, comment/suppression audits, test pruning
  - `verify-and-audit` — blast-radius checks, verification skill generation/maintenance, performance, security audit
  - `ui-and-polish` — accessibility, motion, mobile-native polish, UI stress-testing, shadcn/ui, design craft
  - `stack` — React/Next.js, Postgres, and Supabase best practices
  - `seo-and-marketing` — technical/on-page/programmatic SEO, schema, copywriting, domain migration, blog/PR workflows
  - `scraping` — Scrapling fetching, stealth browser, and spider workflows
  - `thinking-and-writing` — prototyping, visual explainers, questionnaires, de-slopping, interactive setup wizards
  - `agent-and-mcp` — skill discovery, MCP server building, writing docs for agents
- **`templates/` (7 starter files):** Minimal templates (`AGENTS.md`, `PRD.md`, `ARCHITECTURE.md`, `DESIGN.md`, `GLOSSARY.md`, `TASKS.md`, `JOURNAL.md`) for bootstrapping a repository's docs and rules.

## Repository Contents

| Path | Description |
|---|---|
| [AGENTS.md](AGENTS.md) | Global rules covering response voice, small-vs-substantial workflow, scope gates, safety, and docs |
| [PLAYBOOK.md](PLAYBOOK.md) | Quick reference for the engineering loop and library groups |
| [docs/SKILL-CATALOG.md](docs/SKILL-CATALOG.md) | Full index of all `14` active and `46` library skills |
| `skills/` | `14` core engineering-loop skills |
| `library/` | `46` specialist skills grouped by task (`8` folders) |
| `templates/` | `7` starter markdown templates for new repositories |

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
