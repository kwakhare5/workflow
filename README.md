# workflow

Karan Wakhare's coding-agent workflow: global rules + 27 active skills + 58 on-demand library skills.

## System Master Architecture
The live master is `C:/Users/kwakh/.agents`. `D:/workflow` is its version-controlled backup for GitHub. Keep the master authoritative and sync regular files from this repository to it; do not put machine-specific junctions in Git. The repository-root AGENTS.md is a project-specific overlay; the C: AGENTS.md remains the global master.
- **Skills (`27 active`):** Claude `~/.claude/skills`, Antigravity `~/.gemini/config/skills`, and Qoder `~/.qoder/skills` are junctions to `C:/Users/kwakh/.agents/skills`. Codex reads `~/.agents/skills` directly from that master.
- **Rules (`AGENTS.md`):** `~/.gemini/config/AGENTS.md`, `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, `~/.qoder/AGENTS.md` are NTFS hardlinks of `C:\Users\kwakh\.agents\AGENTS.md`. Editing the master updates all tools simultaneously.
- **Templates (`7 templates`):** `~/.gemini/config/templates`, `~/.codex/templates`, `~/.claude/templates`, `~/.qoder/templates` are NTFS junctions pointing to `C:\Users\kwakh\.agents\templates`.
- **Library:** On-demand skills are already stored in `C:/Users/kwakh/.agents/library`. Find one in the catalog, then read its `SKILL.md` and linked resources; no download is needed.
- **Repository:** `D:/workflow` is the regular-file backup for GitHub; local junctions stay outside the repository.

## What is in here
- `AGENTS.md` - Global working rules (12-step flow + strict safety guardrails)
- `PLAYBOOK.md` - Quick skills cheat sheet & reference guide
- `templates/` - 7 project starter templates (`AGENTS.template.md`, `TASKS.md`, `ARCHITECTURE.md`, `DESIGN.md`, `GLOSSARY.md`, `JOURNAL.md`, `PRD.md`)
- `skills/` - 27 active skills, available when relevant
- `library/` - 58 on-demand specialist, overlapping, and stack-specific skills
- `docs/SKILL-CATALOG.md` - complete domain-sorted list of active and library skills

## The Engineering Loop
`grill-with-docs` -> `codebase-design` -> `to-spec` -> `to-tickets` -> `implement` / `tdd` -> `diagnosing-bugs` -> `code-review` -> `verify` -> `pr` -> `handoff`

## Sources and Credits
| What | Source repo | Commit / Date | License |
|---|---|---|---|
| Engineering loop skills | https://github.com/mattpocock/skills | 72188b29f453b07d5759c56e303e1542cb1cea92 (checked 2026-12-05) | MIT |
| Verification & orchestration | https://github.com/cursor/plugins/tree/main/pstack | a0ddd1a6e4d568ff68fd6a7c3612192808f19c8e (checked 2026-12-05) | MIT |
| Accessibility & performance | https://github.com/addyosmani/agent-skills | 57d90c8b288b6d87787e6451f24af6e095ef4488 (checked 2026-12-04) | MIT |
| Code cleanup | https://github.com/marekkirejczyk/skills | daf174de8ff6f9e3d71c6b2034cd0b7f05e65310 (checked 2026-12-04) | MIT |
| Code quality & refactoring | https://github.com/caldoai/skills | d5b68da (2026-11-18) | MIT |
| Technical & Programmatic SEO | https://github.com/Illyism/seo-skills | 8611e46c9252823953d743c0ba5dc55e9d8c4649 (checked 2026-12-04) | MIT |
| UI Craft & Motion | https://github.com/emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf (checked 2026-12-05) | MIT |
| Taste skill | https://github.com/Leonxlnx/taste-skill | 952435f63acece7d2fcb4b4d3c1786c1c43603e0 (checked 2026-12-05) | MIT |
| Ponytail | https://github.com/DietrichGebert/ponytail | latest | MIT |
| E2E Testing | https://github.com/e2e-inc/e2e | 47316ce69fac57e955b6858e249c8fd2043bc83a (checked 2026-12-05) | MIT |
| Security Audit (Cloudflare) | https://github.com/cloudflare/security-audit-skill | c1c8a8c (2026-11-19) | MIT |
| Supabase & Postgres | https://github.com/supabase/agent-skills | c9be0e931b7930f7d02126d04774d904c381e7d7 (checked 2026-12-05) | MIT |
| React & Next.js Best Practices | https://github.com/vercel-labs/agent-skills | 5a37a6329fbad3666c3207392a6a7c0110e92efb (checked 2026-12-05) | MIT |

