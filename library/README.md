# Skill library

The library contains 46 on-demand specialist skills organized into 8 task folders so you can point an agent directly at a task (for example, "run a deep clean" -> `deep-clean/`). See [the full skill catalog](../docs/SKILL-CATALOG.md) for descriptions.

## Task Folders

- **deep-clean/** (`5`) — Refactor, untangle, deduplicate, prune dead tests, and strip redundant comments (`dont-repeat-yourself`, `improve-codebase-architecture`, `no-comments`, `prune-tests`, `untangle-codebase`).
- **verify-and-audit/** (`5`) — Verify live app behavior, prove diff safety, and audit performance or security (`blast-radius`, `create-verification-skill`, `maintain-verification-skill`, `performance-optimization`, `security-audit`).
- **ui-and-polish/** (`8`) — Build, style, animate, stress-test, and fix accessibility in UI (`accessibility-engineering`, `animate`, `break-ui`, `design-taste-frontend`, `frontend-ui-engineering`, `mobile-native`, `review-animations`, `shadcn`).
- **stack/** (`3`) — Supabase, Postgres, and React/Next.js specialist rules (`supabase`, `supabase-postgres-best-practices`, `vercel-react-best-practices`).
- **seo-and-marketing/** (`16`) — Technical/on-page SEO, copywriting, competitors, programmatic pages, proof KB, and build-in-public.
- **scraping/** (`1`) — Scrape and extract web data (`scrapling-official`).
- **thinking-and-writing/** (`5`) — Prototype ideas, explain code visually, write questionnaires/wizards, and de-slop prose (`prototype`, `show-me`, `to-questionnaire`, `unslop`, `wizard`).
- **agent-and-mcp/** (`3`) — Build MCP servers, write agent docs, and discover external skills (`find-skills`, `mcp-builder`, `writing-for-agents`).

Each skill name appears once across `skills/` and `library/`. Active skills live under `skills/`; task-specific skills live here.
