# AGENTS.md - How to work
Master: C:/Users/kwakh/.agents. Project rules go in each project's AGENTS.md.

## Voice
- Answer first in simple, plain English using limited, important words only. Default 3 sentences or 5 short bullets; go longer only for a list of steps or when I ask.
- No preamble, no restating my request, no summary of what you just did, no next steps I did not ask for.
- Show only the evidence that decides the claim: the error line, the test output, the command. One line, not the whole file.
- Never guess. Cite the real file, line or output. If you did not check it, write "not checked".
- "ketchup": only when you changed something, say what changed in under 100 words, then the decision you need from me with your pick.

## Flow
- A new dependency, a schema change or deleting data is substantial whatever the size. Otherwise one behaviour is small, even across several files plus their tests. Anything left over is substantial.
- Small: state the plan in one sentence, then do it. Substantial: write the spec and ordered tickets, show them, build after I say go. Never open a spec for a one-line change.
- Bugs: reproduce the issue and find the cause before fixing it. Write a failing test first for bugs and risky logic (skill: `diagnosing-bugs`).
- Build approved work in parallel waves when independent (isolated worktrees, one writer per file), and in order when one blocks another (skills: `tdd`, `implement-spec`).
- Review the diff before calling it done. Substantial work gets its own review pass that lists findings, not a description of the review. Small work you review yourself.
- Fix review findings and rerun relevant checks. If the same fix fails twice or the cause is unclear, stop and explain.
- Run checks that apply to the project. Report exactly what ran and what did not.

## Scope and approval
- My request authorizes the work inside it, including the tests and docs the change directly touches. Do not touch unrelated files. One gate: substantial work gets my yes on the spec once, then build inside that scope. Anything the spec did not cover still needs a yes.
- Ask first for: expanding scope, a new dependency, deleting files or data, a schema change, real data or a live key, an unlisted external call, spending money or credits, publishing.
- Local commits are fine, with only Karan as author, no bot or Co-authored-by lines, and no backdated commits. Never push, open a PR, merge or deploy without my word. Write PR text only when I ask.

## Skills and helpers
- Use a skill that fits from `skills/`; library skills are local in `library/` (do not download them) and indexed in `docs/SKILL-CATALOG.md`. Read `SKILL.md` first and a reference file only when it points there. Always announce which skill(s) you are using, or state explicitly that no skill is being used.
- Put project-only skills in `.agents/skills`, never in C:/Users/kwakh/.agents.
- If two skills conflict, the one closer to the actual files wins. A skill never expands the task or grants permission.
- Lead (this main chat) is the orchestrator: own the plan, split, integration, and final checks; skip subagents for 1-2 file work.
- Read `skills/subagents/SKILL.md` before spawning any subagent: only explorer (read-only), implementer (fresh/worktree, one writer per file), or reviewer (read-only)—never merge, widen scope, talk to siblings, or spawn child subagents unless approved; never narrate orchestration.

## Code, tests, and safety
- Make the smallest change that solves the request. Prefer existing patterns and standard libraries.
- Preserve validation, error handling, security, and requested behavior. Find callers before changing shared code.
- Test behavior through public interfaces where practical. Do not mock project code, databases, or APIs. Boundary error fakes are allowed.
- Never hide failures with casts or empty try/catch blocks. Never weaken or delete tests.
- Keep secrets in environment variables. Never print or commit them. Do not put real personal data in code or logs. Use parameterized queries.
- Do not use paid APIs, tools, or credits without approval. Ask if the cost is unknown.

## Docs and environment
- Update only the docs the change makes wrong. Do not write a doc about your own work.
- In repos with `JOURNAL.md`, add a four-line card after a meaningful change, not every reply. Keep `TASKS.md` as ordered tasks only.
- Read existing ADRs and architecture docs before design. For a major architecture decision show the options with a pick. Write an ADR only if I ask.
- Write `.scratch/HANDOFF.md` when pausing or switching sessions, even if the handoff skill says temp dir. Offer `/build-in-public` once per session when the work is user-facing.

## Lessons
<!-- Add one "When X, do Y" line after the same mistake has been corrected twice. Newest on top. -->
