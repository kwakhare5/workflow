# workflow

Karan Wakhare's coding-agent workflow: global rules + 13 active skills + 46 on-demand library skills.

## System Master Architecture
The live master is `C:/Users/kwakh/.agents`. `D:/workflow` is its version-controlled backup for GitHub. Keep the master authoritative and sync regular files from this repository to it; do not put machine-specific junctions in Git. The repository-root AGENTS.md is a project-specific overlay; the C: AGENTS.md remains the global master.
- **Skills (`13 active`):** Claude `~/.claude/skills`, Antigravity `~/.gemini/config/skills`, and Qoder `~/.qoder/skills` are junctions to `C:/Users/kwakh/.agents/skills`. Codex reads `~/.agents/skills` directly from that master.
- **Rules (`AGENTS.md`):** `~/.gemini/config/AGENTS.md`, `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, `~/.qoder/AGENTS.md` are NTFS hardlinks of `C:\Users\kwakh\.agents\AGENTS.md`. Editing the master updates all tools simultaneously.
- **Templates (`7 templates`):** `~/.gemini/config/templates`, `~/.codex/templates`, `~/.claude/templates`, `~/.qoder/templates` are NTFS junctions pointing to `C:\Users\kwakh\.agents\templates`.
- **Library:** On-demand skills are already stored in `C:/Users/kwakh/.agents/library`. Find one in the catalog, then read its `SKILL.md` and linked resources; no download is needed.
- **Repository:** `D:/workflow` is the regular-file backup for GitHub; local junctions stay outside the repository.

## What is in here
- `AGENTS.md` - Global working rules (flow + strict safety guardrails)
- `PLAYBOOK.md` - Quick skills cheat sheet & reference guide
- `templates/` - 7 project starter templates (`AGENTS.template.md`, `TASKS.md`, `ARCHITECTURE.md`, `DESIGN.md`, `GLOSSARY.md`, `JOURNAL.md`, `PRD.md`)
- `skills/` - 13 active core engineering-loop skills, always available
- `library/` - 46 on-demand specialist, engineering, stack, UI, and SEO/marketing skills
- `docs/SKILL-CATALOG.md` - complete domain-sorted list of active and library skills

## The Engineering Loop
`grill-with-docs` (`grilling` + `domain-modeling`) -> `codebase-design` -> `to-spec` -> `to-tickets` -> `using-git-worktrees` -> `tdd` / `implement-spec` -> `diagnosing-bugs` -> `code-review` -> `pr` -> `handoff`

## Sources and Credits
| What | Source repo | Commit / Date | License |
|---|---|---|---|
| Engineering loop & productivity | https://github.com/mattpocock/skills | 4536c43 (checked 2026-12-05) | MIT |
| Verification, blast-radius & no-comments | https://github.com/cursor/plugins/tree/main/pstack | a19705b (checked 2026-12-05) | MIT |
| Accessibility, frontend UI & performance | https://github.com/addyosmani/agent-skills | 57d90c8 (checked 2026-12-05) | MIT |
| Code cleanup (DRY) | https://github.com/marekkirejczyk/skills | daf174d (checked 2026-12-05) | MIT |
| Code quality & refactoring | https://github.com/caldoai/skills | d5b68da (checked 2026-12-05) | MIT |
| Security Audit (Cloudflare) | https://github.com/cloudflare/security-audit-skill | c1c8a8c (checked 2026-12-05) | MIT |
| Git worktrees | https://github.com/obra/superpowers | 22f0b46 (checked 2026-12-05) | MIT |
| MCP Builder | https://github.com/anthropics/skills | c82f95b (checked 2026-12-05) | Apache-2.0 / Source |
| Skill discovery (`find-skills`) | https://github.com/vercel-labs/skills | 71e158f (checked 2026-12-05) | MIT |
| Visual explanation (`show-me`) | https://github.com/humanlayer/skills | 4d69d20 (checked 2026-12-05) | Apache-2.0 |
| Technical & Programmatic SEO | https://github.com/Illyism/seo-skills | 8611e46 (checked 2026-12-05) | MIT |
| Core marketing & copywriting | https://github.com/coreyhaines31/marketingskills | 7f27586 (checked 2026-12-05) | MIT |
| UI Craft & Motion | https://github.com/emilkowalski/skills | f2a50de (checked 2026-12-05) | MIT |
| Taste skill | https://github.com/Leonxlnx/taste-skill | 952435f (checked 2026-12-05) | MIT |
| Scrapling | https://github.com/D4Vinci/Scrapling | 6c61f60 (checked 2026-12-05) | BSD-3-Clause |
| shadcn/ui | https://github.com/shadcn-ui/ui | f171c8f (checked 2026-12-05) | MIT |
| Supabase & Postgres | https://github.com/supabase/agent-skills | c9be0e9 (checked 2026-12-05) | MIT |
| React & Next.js Best Practices | https://github.com/vercel-labs/agent-skills | 5a37a63 (checked 2026-12-05) | MIT |
