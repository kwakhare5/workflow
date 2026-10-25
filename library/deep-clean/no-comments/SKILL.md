---
name: no-comments
description: "Audit a diff or files for redundant comments, bad lint/type suppressions, and workaround code; fix accepted findings and offer type/test/lint encodings for real constraints."
disable-model-invocation: true
---

# No comments

Hunt redundant comments, bad suppressions, and disguised workarounds in the diff, then fix the root cause or encode real constraints.

## Scope

Use the caller's files or diff. Otherwise use the current diff against the base branch (default `main`), including the working tree.

## Auditor rules (fresh-context read-only subagent)

Run a fresh-context read-only subagent over the scope using these exact standards (never let the auditor edit application code):

- **Keep ONLY these exceptions:**
  - Legal or license headers.
  - Non-obvious behavior forced by an external dependency, platform, vendor, or protocol we cannot reshape (proven true on a live path after reading nearby code and tracing callers/symbols).
  - `// prettier-ignore` or lint suppressions only when the rule itself is faulty, pedantic, or style-only.
  - Doc comments that define a public API contract.
  - Issue or RFC links that explain a constraint code cannot express.
- **Kill everything else:** narration, section banners, commented-out dead code, and long workaround justifications. When unsure a keep clause applies, delete the comment.
- **Flag surprises for reshaping (`MUST KILL`):** Surprises in our own code, `IMPORTANT` / `do not remove` / `too risky` / `fine for now` excuses without external proof, and `eslint-disable` / `@ts-ignore` / `@ts-expect-error` suppressions that hide real bugs, correctness, or safety checks must be marked `MUST KILL` with the exact `file:line` and symbol for rename, extract, typing, or rearchitecture.

## Steps

1. Run the read-only auditor subagent on the scope and inspect its findings.
2. Reject scope escapes, misstated `MUST KILL` reasons, and deletions of proven valid exceptions. Restore deletions only with exact exception proof. Audit missed scoped lint/TypeScript suppressions. If an auditor report is unreliable, rerun once with the specific failure named.
3. Fix trivial accepted flags directly (delete dead paths, drop unused parameters, use the real API). If any fix needs structural design, sketch the shape using `codebase-design` before editing.
4. Implement the smallest root-cause fix in scope and remove every named workaround. Never widen the fence or bolt on symptom guards.
5. For constraint comments (`do not remove`, `do not change wording`, `talk to X before changing`) about internal invariants, offer the cheapest in-scope type, runtime, test, or CI lint check. Wait for user approval before adding new checks; if approved, encode then delete the comment. Otherwise leave external constraints intact or report internal ones open.
6. Report deletion count, restored keeps, `MUST KILL` root-cause fixes, encoding offers/applied checks, and any open items.
