# Skill refresh record

This records the upstream skill refresh in `D:\workflow`. The global `AGENTS.md` was not changed by this refresh. The user-owned `build-in-public` skill is intentionally reserved for a later refinement pass and remains unchanged.

## Inventory

- `skills/`: 27 active skills.
- `library/`: 58 specialist skills.
- Total: 85 unique skills, with no duplicate names.
- Folder names match each imported skill's internal name.
- `ketchup` and `setup-matt-pocock-skills` were removed at the user's request.

The complete descriptions and current paths are in [the skill catalog](../SKILL-CATALOG.md).

## Refresh method

On 2026-12-05, shallow checkouts of the public source repositories were fetched under `.scratch/upstream/`. For 84 skills, each local skill directory was replaced with the complete source skill directory, including its current supporting files. We did not edit those imported instructions. `build-in-public` was left unchanged for later work because it is user-owned.

Source repository revisions used:

| Source | Revision |
|---|---|
| [Matt Pocock skills](https://github.com/mattpocock/skills) | `72188b29f453b07d5759c56e303e1542cb1cea92` |
| [Cursor plugins / Pstack](https://github.com/cursor/plugins/tree/main/pstack) | `a0ddd1a6e4d568ff68fd6a7c3612192808f19c8e` |
| [Addy Osmani agent skills](https://github.com/addyosmani/agent-skills) | `57d90c8b288b6d87787e6451f24af6e095ef4488` |
| [Marek Kirejczyk skills](https://github.com/marekkirejczyk/skills) | `daf174de8ff6f9e3d71c6b2034cd0b7f05e65310` |
| [Illyism SEO skills](https://github.com/Illyism/seo-skills) | `8611e46c9252823953d743c0ba5dc55e9d8c4649` |
| [Vercel skills](https://github.com/vercel-labs/skills) | `71e158fd4abf3aa2f1c9d51d06e83d74a1cfa862` |
| [Corey Haines marketing skills](https://github.com/coreyhaines31/marketingskills) | `7f27586ad939437a79600c5643278073cdbc089d` |
| [Anthropic skills](https://github.com/anthropics/skills) | `c82f95bc9d46711013adb11f692bcd915f559ce0` |
| [HumanLayer skills](https://github.com/humanlayer/skills) | `4d69d20f6e9b57b4fcf0d501ccfb1be961f0f329` |
| [Supabase agent skills](https://github.com/supabase/agent-skills) | `c9be0e931b7930f7d02126d04774d904c381e7d7` |
| [Vercel agent skills](https://github.com/vercel-labs/agent-skills) | `5a37a6329fbad3666c3207392a6a7c0110e92efb` |
| [e2e](https://github.com/e2e-inc/e2e) | `47316ce69fac57e955b6858e249c8fd2043bc83a` |
| [Scrapling](https://github.com/D4Vinci/Scrapling) | `6c61f60fc4bed0e3c673cc425bb5cd29671f39a1` |
| [Caldo skills](https://github.com/caldoai/skills) | `d5b68dace378219890d821adb3685538e2c69b04` |
| [Emil Kowalski skills](https://github.com/emilkowalski/skills) | `f2a50de0df80919bea4a498af1c7d2b38bce5ebf` |
| [Taste skill](https://github.com/Leonxlnx/taste-skill) | `952435f63acece7d2fcb4b4d3c1786c1c43603e0` |
| [Cloudflare security audit](https://github.com/cloudflare/security-audit-skill) | `c1c8a8c1471069fb0e188eeaff69b8e8db6564a8` |
| [Ponytail](https://github.com/DietrichGebert/ponytail) | `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10` |
| [Profound marketing skills](https://github.com/retieedra-profound/skills-marketing-library) | `80293f156c27d3f90aedebfb3c27309769b2eec6` |
| [Obra Superpowers](https://github.com/obra/superpowers) | `22f0b463e7a5e579904dd6211a520321035526f7` |
| [shadcn/ui](https://github.com/shadcn-ui/ui) | `f171c8ffcd10316e1133fc176d5c67cbe862c03c` |

Source checkout roots contain their licenses. Some individual skill folders also carry license files; others rely on the repository-level license. Review each source repository's license for redistribution terms. We have not copied all repository root licenses into each skill folder.

## Upstream names

Four source packages use a different skill name than the old local folder name. To keep the folder and the original skill name aligned, we renamed the folders without changing their source contents:

| Previous folder | Current folder and original skill name |
|---|---|
| `e2e-testing` | `e2e` |
| `postgres-best-practices` | `supabase-postgres-best-practices` |
| `react-best-practices` | `vercel-react-best-practices` |
| `taste-skill` | `design-taste-frontend` |

## Instructions that defer to AGENTS.md

Original skill instructions are kept as published. Follow `AGENTS.md` when a skill suggests actions outside its limits. Examples: `prune-tests` discusses deleting tests; `using-git-worktrees` discusses setup and baseline testing; `find-skills` includes a global installation command. `AGENTS.md` controls tests, dependencies, external actions, and workspace boundaries.

## Remaining skill work

No source refresh remains for the selected skills. The user-owned `build-in-public` skill is intentionally queued for a later separate rewrite/refinement step. The remaining workflow design, including subagent roles and orchestration, has not been approved or changed.
