<h1 align="center">workflow</h1>

<p align="center"><b>Curated, context-lean agent rules, 14 always-on core skills, 46 on-demand library skills, and 7 starter templates.</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/Markdown-000000?style=flat-square&logo=markdown&logoColor=white" alt="Markdown">
  <img src="https://img.shields.io/badge/Core%20Skills-14-26A5E4?style=flat-square" alt="14 Core Skills">
  <img src="https://img.shields.io/badge/Library%20Skills-46-6C47FF?style=flat-square" alt="46 Library Skills">
  <img src="https://img.shields.io/badge/Templates-7-2EAD33?style=flat-square" alt="7 Templates">
</p>

## What This Repo Is

Loading 50+ skills into every session wastes context tokens and triggers unrelated stack or marketing rules on the wrong repo. This repository separates instructions into two tiers:

- **`skills/` (14 active core skills):** Universal engineering-loop skills meant to stay auto-loaded (`grilling`, `grill-with-docs`, `domain-modeling`, `codebase-design`, `to-spec`, `to-tickets`, `using-git-worktrees`, `tdd`, `implement-spec`, `diagnosing-bugs`, `code-review`, `pr`, `handoff`, `subagents`).
- **`library/` (46 on-demand skills across 8 task groups):** Specialist skills kept separate from `skills/` so harnesses do not auto-load them on every prompt. Agents consult [docs/skill-index.md](docs/skill-index.md) and read only the skill or task folder needed:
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
| [docs/skill-index.md](docs/skill-index.md) | Index of all `46` on-demand library skills |
| `skills/` | `14` core engineering-loop skills |
| `library/` | `46` specialist skills grouped by task (`8` folders) |
| `templates/` | `7` starter markdown templates for new repositories |

## Sources and Credits

| What | Source repo | Commit / Date | License |
|---|---|---|---|
| Engineering loop & productivity | https://github.com/mattpocock/skills | 6634aff (checked 2026-12-22) | MIT |
| Verification, blast-radius & no-comments | https://github.com/cursor/plugins/tree/main/pstack | 0e62c98 (checked 2026-12-22) | MIT |
| Accessibility, frontend UI & performance | https://github.com/addyosmani/agent-skills | 6d9652e (checked 2026-12-22) | MIT |
| Code cleanup (DRY) | https://github.com/marekkirejczyk/skills | daf174d (checked 2026-12-15) | MIT |
| Code quality & refactoring | https://github.com/caldoai/skills | d5b68da (checked 2026-12-15) | MIT |
| Security Audit (Cloudflare) | https://github.com/cloudflare/security-audit-skill | ff8913c (checked 2026-12-22) | MIT |
| Git worktrees | https://github.com/obra/superpowers | 522986d (checked 2026-12-15) | MIT |
| MCP Builder | https://github.com/anthropics/skills | c82f95b (checked 2026-12-15) | Apache-2.0 / Source |
| Skill discovery (`find-skills`) | https://github.com/vercel-labs/skills | dbf4655 (checked 2026-12-22) | MIT |
| Visual explanation (`show-me`) | https://github.com/humanlayer/skills | 4d69d20 (checked 2026-12-15) | Apache-2.0 |
| Technical & Programmatic SEO | https://github.com/Illyism/seo-skills | 2a9cbc6 (checked 2026-12-22) | MIT |
| Core marketing & copywriting | https://github.com/coreyhaines31/marketingskills | 52e78c7 (checked 2026-12-22) | MIT |
| UI Craft & Motion | https://github.com/emilkowalski/skills | 82d613b (checked 2026-12-22) | MIT |
| Taste skill | https://github.com/Leonxlnx/taste-skill | bada7b7 (checked 2026-12-22) | MIT |
| Scrapling | https://github.com/D4Vinci/Scrapling | b6d1bb2 (checked 2026-12-22) | BSD-3-Clause |
| shadcn/ui | https://github.com/shadcn-ui/ui | b37b8de (checked 2026-12-22) | MIT |
| Supabase & Postgres | https://github.com/supabase/agent-skills | c9be0e9 (checked 2026-12-15) | MIT |
| React & Next.js Best Practices | https://github.com/vercel-labs/agent-skills | 18e8440 (checked 2026-12-15) | MIT |
