# PLAYBOOK - Quick Skills Cheat Sheet

A concise, scannable guide to all 13 active skills and the 46-skill on-demand library catalog.

---

## 1. The Engineering Loop

Follow this workflow for non-trivial features, refactors, and bug fixes:

```
1. Grill Plan       -->  skill: grill-with-docs (runs grilling + domain-modeling)
2. Design Seams     -->  skill: codebase-design
3. Lock Spec        -->  skill: to-spec (/to-spec)
4. Create Tickets   -->  skill: to-tickets (/to-tickets)
5. Isolate & Build  -->  skill: using-git-worktrees, tdd (/tdd), implement-spec
6. Debug / Repro    -->  skill: diagnosing-bugs (/diagnosing-bugs)
7. Code Review      -->  skill: code-review (/code-review)
8. Ship             -->  skill: pr (/pr)
9. Handoff          -->  skill: handoff (/handoff)
```

| Step | Skill & Command | What It Does | Example Prompt |
|---|---|---|---|
| **1. Grill Plan** | `grill-with-docs` (`/grill-with-docs`) | Socratic tree interview (`grilling`) + `GLOSSARY.md`/ADR capture (`domain-modeling`). | *"Grill me on adding Stripe subscriptions"* |
| **2. Design Seams** | `codebase-design` | Deep module design; runs "Design it twice" on critical interfaces. | *"Design the interface for our order processor"* |
| **3. Lock Spec** | `to-spec` (`/to-spec`) | Synthesizes agreements into a spec with requirements & out-of-scope. | *"/to-spec lock this into a feature spec"* |
| **4. Create Tickets** | `to-tickets` (`/to-tickets`) | Slices spec into vertical tracer-bullet tasks with dependency edges. | *"/to-tickets break this spec into tasks"* |
| **5. Isolate & Build** | `using-git-worktrees`, `tdd`, `implement-spec` | Builds tickets test-first in isolated git worktrees. | *"Implement this spec using TDD in a worktree"* |
| **6. Debug** | `diagnosing-bugs` (`/diagnosing-bugs`) | Repro-first bug diagnosis, falsifiable hypotheses, seam regression test. | *"Diagnose why checkout webhook times out"* |
| **7. Review** | `code-review` (`/code-review`) | Dual subagents: Standards audit + Spec compliance audit. | *"/code-review audit my branch diff"* |
| **8. Ship** | `pr` (`/pr`) | Drafts clean PR body text with test proof (pushes nothing). | *"/pr draft PR for this branch"* |
| **9. Handoff** | `handoff` (`/handoff`) | Compacts session context to `.scratch/HANDOFF.md`. | *"/handoff summarize for next session"* |

---

## 2. Active Skills (`13`)

### Plan & design
`grill-with-docs`, `grilling`, `domain-modeling`, `codebase-design`, `to-spec`, `to-tickets`

### Build, debug, review & ship
`using-git-worktrees`, `tdd`, `implement-spec`, `diagnosing-bugs`, `code-review`, `pr`, `handoff`

---

## 3. On-Demand Library Catalog (`library/`)

Task-grouped reference guides and tools loaded as needed (for example, ask for a "deep clean" to pull `library/deep-clean/`). See the [complete task-sorted skill catalog](docs/SKILL-CATALOG.md) for descriptions of all active and library skills.

* **`deep-clean/` (`5`):** `dont-repeat-yourself`, `improve-codebase-architecture`, `no-comments`, `prune-tests`, `untangle-codebase`
* **`verify-and-audit/` (`5`):** `blast-radius`, `create-verification-skill`, `maintain-verification-skill`, `performance-optimization`, `security-audit`
* **`ui-and-polish/` (`8`):** `accessibility-engineering`, `animate`, `break-ui`, `design-taste-frontend`, `frontend-ui-engineering`, `mobile-native`, `review-animations`, `shadcn`
* **`stack/` (`3`):** `supabase`, `supabase-postgres-best-practices`, `vercel-react-best-practices`
* **`seo-and-marketing/` (`16`):** `build-in-public`, `competitors`, `copywriting`, `programmatic-seo`, `schema`, `seo-audit`, and `10` standalone technical/content SEO skills
* **`scraping/` (`1`):** `scrapling-official`
* **`thinking-and-writing/` (`5`):** `prototype`, `show-me`, `to-questionnaire`, `unslop`, `wizard`
* **`agent-and-mcp/` (`3`):** `find-skills`, `mcp-builder`, `writing-for-agents`
