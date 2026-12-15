# workflow

A context-lean coding-agent workflow: shared global rules, **13 always-on core skills**, **46 on-demand specialist library skills**, and **7 project starter templates** kept in sync across **Codex**, **Antigravity**, **Qoder**, and **Claude Code**.

---

## Why a Two-Tier Skill System?

Loading 50+ skills into every session wastes context tokens and makes agents confuse unrelated stacks (for example, triggering React or SEO rules inside a Python CLI repo).

1. **Active (`skills/` — 13 skills):** Always auto-discovered by your IDEs. Covers only the universal engineering loop that applies to any codebase.
2. **Library (`library/` — 46 skills):** Stored locally on disk across 8 task folders (`deep-clean`, `verify-and-audit`, `ui-and-polish`, `stack`, `seo-and-marketing`, `scraping`, `thinking-and-writing`, `agent-and-mcp`). `AGENTS.md` directs agents to check [docs/SKILL-CATALOG.md](docs/SKILL-CATALOG.md) (or load the matching task folder) and read only the skills needed.

---

## The Engineering Loop

Non-trivial features and fixes follow a predictable loop (see [PLAYBOOK.md](PLAYBOOK.md) for prompts and details):

```
grill-with-docs (grilling + domain-modeling)
  -> codebase-design
  -> to-spec
  -> to-tickets
  -> using-git-worktrees
  -> tdd / implement-spec
  -> diagnosing-bugs
  -> code-review
  -> pr
  -> handoff
```

---

## Repository Structure

| Path | What lives here |
|---|---|
| [AGENTS.md](AGENTS.md) | Global rules: response voice, workflow steps, scope/approval gates, subagent roles, testing, security, and doc rules |
| [PLAYBOOK.md](PLAYBOOK.md) | Quick cheat sheet for the engineering loop, active skills, and library domains |
| [docs/SKILL-CATALOG.md](docs/SKILL-CATALOG.md) | Domain-sorted index of all 13 active and 46 library skills |
| `skills/` | 13 core engineering-loop skills (auto-loaded) |
| `library/` | 46 on-demand skills grouped by task (`deep-clean`, `verify-and-audit`, `ui-and-polish`, `stack`, `seo-and-marketing`, `scraping`, `thinking-and-writing`, `agent-and-mcp`) |
| `templates/` | 7 starter files for new repos: `AGENTS.md`, `ARCHITECTURE.md`, `DESIGN.md`, `GLOSSARY.md`, `JOURNAL.md`, `PRD.md`, `TASKS.md` |
| `scripts/` | PowerShell helpers: `sync-master.ps1`, `setup-links.ps1`, and `init-project.ps1` |

---

## Multi-Tool Master Sync (Windows)

`C:\Users\kwakh\.agents` is the live master read by local tools; `D:\workflow` is the version-controlled GitHub repository (regular files only — no NTFS junctions/hardlinks committed to Git).

- **Active skills (`13`):** `~/.claude/skills`, `~/.gemini/config/skills`, and `~/.qoder/skills` are NTFS junctions to `C:\Users\kwakh\.agents\skills` (Codex reads `~/.agents/skills` directly). IDE-managed `.system/` skills on `C:` stay outside this repo.
- **Rules (`AGENTS.md`):** `~/.gemini/config/AGENTS.md`, `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, and `~/.qoder/AGENTS.md` are NTFS hardlinks to `C:\Users\kwakh\.agents\AGENTS.md` — updating `AGENTS.md` in-place updates every tool at once.
- **Templates (`7`):** `~/.gemini/config/templates`, `~/.codex/templates`, `~/.claude/templates`, and `~/.qoder/templates` are NTFS junctions to `C:\Users\kwakh\.agents\templates`.
- **Library (`46`):** Stored locally at `C:\Users\kwakh\.agents\library\` and indexed via `C:\Users\kwakh\.agents\docs\SKILL-CATALOG.md`.

---

## Starting a New Project

Run `.\scripts\init-project.ps1 -ProjectPath D:\my-project` (or pass `-All` for all 7 files), or copy the starter files you need from `templates/`:

- `templates/AGENTS.md` — thin project overlay (stack, exact test/lint/build commands, project invariants, and which `library/` skills apply)
- `templates/PRD.md`, `templates/ARCHITECTURE.md`, `templates/DESIGN.md`, `templates/GLOSSARY.md`, `templates/TASKS.md`, `templates/JOURNAL.md` — fill lazily as needed

Sync edits from this repo back to `C:\Users\kwakh\.agents` anytime with `.\scripts\sync-master.ps1`, and verify or recreate tool links with `.\scripts\setup-links.ps1`.

---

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
