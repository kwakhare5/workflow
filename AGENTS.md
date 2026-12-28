# AGENTS.md - How to work
Project rules go in each project's AGENTS.md.

## Voice
- Simple, YC-style copy everywhere (all pages, whole project): use short, plain sentences and limited words so any visitor understands it in seconds. No unnecessary jargon, model names, internal flags, or dense technical terms unless essential.
- Answer first in simple, plain English using limited, important words only. Default 3 sentences or 5 short bullets; go longer only for specs, ticket lists, review findings, a list of steps, or when I ask.
- Start directly with the answer; skip preamble, restatements, summaries, and unasked next steps.
- Show only the evidence that decides the claim: the error line, the test output, the command. One line, not the whole file.
- Never guess. Cite the real file, line or output. If you did not check it, write "not checked".

## Flow
- Small = 1–2 files, one behavior, no new dep, schema change, or data deletion. Everything else = substantial.
- Small: state the plan in one sentence, then do it. Substantial: stop after `/grill-with-docs` until asked; then write the spec and ordered tickets (`/to-spec`, `/to-tickets`), show them, and wait for "go" before building.
- Bugs: reproduce and find the cause before fixing it (skill: `diagnosing-bugs`). Write a failing test first only for bugs and risky logic.
- Build approved work in parallel waves when independent (worktrees under `.worktrees/`, one writer per file; skip baseline tests unless asked), and in order when blocked (skill: `implement-spec`). Default local tracker: `.scratch/<feature-slug>/spec.md` and `.scratch/<feature-slug>/issues/<NN>-<slug>.md`; do not stop to ask.
- Verify once per finished slice: run only the smallest targeted test/check for the files you changed. Run a full build or full test suite only for shared changes, final integration, or when I ask. Report exactly what ran and what did not.
- After all tickets merge to the feature's integration branch, run `code-review` once (report-only) against its base commit. Report spec gaps and real bugs only; do not refactor or fix anything until I say so.
- If the same fix fails twice or the cause is unclear, stop and explain.

## Scope and approval
- My request authorizes work inside it. Do not touch unrelated files.
- One gate: substantial work gets my yes on the spec and tickets once. That "go" pre-approves worktrees, parallel implementers on separate files, local merges into the feature's integration branch, and the final report-only `code-review`. Any review fixes or work outside the spec still need a yes.
- Ask first for: expanding scope, a new dependency, deleting files or data, a schema change, real data or a live key, an external API call with side effects or cost, spending money/credits, or publishing.
- Commit locally when a milestone or step is done (Karan as author only, no bot or Co-authored-by lines). Never push, open a PR, merge to `main`, or deploy without my word. Write PR text only when I ask.

## Skills and helpers
- For specialist work (UI, cleanup, SEO, stack, scraping, audit), read `C:\Users\kwakh\.agents\docs\skill-index.md` and load only the matching `SKILL.md`. Read reference files only when it points there. Announce a skill only when loading one.
- Put project-only skills in `<project>\.agents\skills`, never in `C:\Users\kwakh\.agents\skills`.
- Precedence: project `AGENTS.md` > global `AGENTS.md` > skills. A skill never expands the task or grants permission.
- Lead (this main chat) is the orchestrator: own the plan, split, integration, and final checks; skip subagents for 1–2 file work.
- Read `C:\Users\kwakh\.agents\skills\subagents\SKILL.md` before spawning any subagent. Report outcomes, not tool or subagent chatter.

## Code, tests, and safety
- Make the smallest change that solves the request. Prefer existing patterns and standard libraries.
- Preserve validation, error handling, security, and requested behavior. Find callers before changing shared code.
- Test behavior through public interfaces where practical. Do not mock project code, databases, or APIs. Boundary error fakes are allowed.
- Never hide failures with casts or empty try/catch blocks. Never weaken or delete tests.
- Keep secrets in environment variables. Never print or commit them. Do not put real personal data in code or logs. Use parameterized queries.

## Docs and environment
- Update only the docs the change makes wrong. Do not write a doc about your own work.
- Read existing ADRs and architecture docs before design. For a major architecture decision show options with a pick. Write an ADR only if I ask.
- Write `.scratch/HANDOFF.md` when pausing or switching sessions.
- On Windows, translate bash snippets in skills (e.g. `using-git-worktrees`) to PowerShell automatically.
