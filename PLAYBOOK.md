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
5. Isolate Branch   -->  skill: using-git-worktrees
6. Build Test-First -->  skill: tdd (/tdd) & skill: implement-spec
7. Debug / Repro    -->  skill: diagnosing-bugs (/diagnosing-bugs)
8. Code Review      -->  skill: code-review (/code-review)
9. Ship             -->  skill: pr (/pr)
10. Handoff         -->  skill: handoff (/handoff)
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

Specialized reference guides and tools loaded as needed. See the [complete domain-sorted skill catalog](docs/SKILL-CATALOG.md) for descriptions of all active and library skills.

* **`ai-infra/` (`3`):** `find-skills`, `mcp-builder`, `writing-for-agents`
* **`engineering/` (`8`):** `create-verification-skill`, `dont-repeat-yourself`, `maintain-verification-skill`, `no-comments`, `performance-optimization`, `prune-tests`, `security-audit`, `untangle-codebase`
* **`scraping/` (`1`):** `scrapling-official`
* **`seo-and-marketing/` (`16`):** `build-in-public`, `competitors`, `copywriting`, `programmatic-seo`, `schema`, `seo-audit`, and `10` standalone technical/content SEO skills
* **`stack-specific/` (`3`):** `supabase`, `supabase-postgres-best-practices`, `vercel-react-best-practices`
* **`tools/` (`7`):** `blast-radius`, `improve-codebase-architecture`, `prototype`, `show-me`, `to-questionnaire`, `unslop`, `wizard`
* **`ui-styles/` (`8`):** `accessibility-engineering`, `animate`, `break-ui`, `design-taste-frontend`, `frontend-ui-engineering`, `mobile-native`, `review-animations`, `shadcn`
