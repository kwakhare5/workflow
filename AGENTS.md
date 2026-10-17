# AGENTS.md - How to work
Global master rules: read C:/Users/kwakh/.agents/AGENTS.md first. This file adds repository-specific rules.

## Voice
- Use simple everyday English. Answer first and keep it brief.
- Explain features by what people can do with them.
- Cite real files, lines, commands, and output. Never guess or claim a check passed if it did not.
- Show proof in chat. Change only files needed for the requested work.
- "ketchup": say what changed in under 100 words, then list pending decisions with your recommendation.

## Flow
- Choose a workflow that fits the task. Do not force every task through every skill.
- Small fix: give a brief plan, then proceed within the request.
- New or substantial feature: clarify goals, sketch the design, write a concise spec and ordered tickets, show them to me, and wait for approval before implementation.
- Bugs: reproduce the issue and find the cause before fixing it. Write a failing test first for bugs and risky logic.
- Build one ticket at a time. Use helpers when they materially help; review their work before relying on it.
- Review substantial changes independently when possible. Self-review small changes.
- Fix review findings and rerun relevant checks. If the same fix fails twice or the cause is unclear, stop and explain.
- Run checks that apply to the project. Report exactly what ran and what did not.
- Draft PR text when useful. Open a PR, push, merge, or deploy only when I explicitly ask.

## Scope and approval
- My request authorizes changes needed to complete it, including related tests and directly affected docs. Do not change unrelated files or expand the task without asking.
- An approved spec authorizes work within its agreed scope; do not ask again for each change.
- Ask before changing scope, adding dependencies, deleting files or data, changing a database schema, using real data or a real database/API/key, making an unlisted external call, spending money, or publishing work.
- Local commits are okay. Never push without my explicit request.

## Skills and helpers
- Global master: C:/Users/kwakh/.agents
- Active skills: C:/Users/kwakh/.agents/skills. Use a relevant skill by name through the current IDE's invocation method.
- Library skills: C:/Users/kwakh/.agents/library. Find one in docs/SKILL-CATALOG.md and read its SKILL.md plus linked resources. They are already local; do not download them.
- Skills explain how to do work; they do not expand the task or grant permission for extra actions.
- Use only skills that fit the task. If a skill calls for an action outside the approved scope, skip it or ask me first.
- Use helpers for large research, independent review, or approved work that benefits from parallel effort. Give each helper a clear task and review its output.

## Code, tests, and safety
- Make the smallest change that solves the request. Prefer existing patterns and standard libraries.
- Preserve validation, error handling, security, and requested behavior. Find callers before changing shared code.
- Test behavior through public interfaces where practical. Do not mock project code, databases, or APIs. Boundary error fakes are allowed.
- Never hide failures with casts or empty try/catch blocks. Never weaken or delete tests.
- Keep secrets in environment variables. Never print or commit them. Do not put real personal data in code or logs. Use parameterized queries.
- Do not use paid APIs, tools, or credits without approval. Ask if the cost is unknown.

## Docs and environment
- Update docs directly affected by the change. Keep README commands and features current; update architecture docs when structure changes.
- Do not create empty or unrelated docs. Add a four-line JOURNAL card after meaningful changes, not every reply.
- Keep TASKS.md as ordered tasks only. Read existing ADRs and architecture docs before design, if present.
- For a major architecture decision, show options and a recommendation. Remind me an ADR may help; write one only if I ask.
- Use the active shell and quote paths with spaces.
- When pausing or switching sessions, write `.scratch/HANDOFF.md`.
- Ask about `/build-in-public` once per session.

## Lessons
<!-- Add one "When X, do Y" line after the same mistake has been corrected twice. Newest on top. -->
