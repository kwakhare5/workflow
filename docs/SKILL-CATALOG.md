# Skills catalog

There are **14 active skills** and **46 library skills** (60 unique names). Active skills are available when relevant; library skills are grouped by task so you can load one skill or an entire task folder on demand.

Descriptions come from each skill's current entry file. Read the linked folder for the complete skill and its supporting files.

## Active skills

| Skill | Location | What it does |
|---|---|---|
| [codebase-design](../skills/codebase-design/SKILL.md) | Active | Shared vocabulary for designing deep modules. Use when the user wants to design or improve a module's interface, find deepening opportunities, decide where a seam goes, make code more testable or AI-navigable, or when a… |
| [code-review](../skills/code-review/SKILL.md) | Active | Review the changes since a fixed point (commit, branch, tag, or merge-base) along two axes: Standards (does the code follow this repo's documented coding standards?) and Spec (does the code match what the originating is… |
| [diagnosing-bugs](../skills/diagnosing-bugs/SKILL.md) | Active | Diagnosis loop for hard bugs and performance regressions. Use when the user says "diagnose"/"debug this", or reports something broken/throwing/failing/slow. |
| [domain-modeling](../skills/domain-modeling/SKILL.md) | Active | Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a GLOSSARY.md, or recording or editing an ADR. |
| [grilling](../skills/grilling/SKILL.md) | Active | Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases. |
| [grill-with-docs](../skills/grill-with-docs/SKILL.md) | Active | A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go. |
| [handoff](../skills/handoff/SKILL.md) | Active | Compact the current conversation into a handoff document for another agent to pick up. |
| [implement-spec](../skills/implement-spec/SKILL.md) | Active | Implement the result of /to-spec and /to-tickets in code. |
| [pr](../skills/pr/SKILL.md) | Active | Use when writing a PR body. |
| [subagents](../skills/subagents/SKILL.md) | Active | Use when spawning subagents, to give each role the right model and keep Lead, explorers, implementers, and reviewers in their lane. |
| [tdd](../skills/tdd/SKILL.md) | Active | Test-driven development. Use when the user wants to build features or fix bugs test-first, mentions "red-green-refactor", or wants integration tests. |
| [to-spec](../skills/to-spec/SKILL.md) | Active | Turn the current conversation into a spec and publish it to the project issue tracker: no interview, just synthesis of what you've already discussed. |
| [to-tickets](../skills/to-tickets/SKILL.md) | Active | Break a plan, spec, or the current conversation into a set of tracer-bullet tickets, each declaring its blocking edges, published to the configured tracker (edges as text in one file per ticket locally, or native blocki… |
| [using-git-worktrees](../skills/using-git-worktrees/SKILL.md) | Active | Use when starting feature work that needs isolation from current workspace or before executing implementation plans - ensures an isolated workspace exists via native tools or git worktree fallback |

## Library: deep-clean

| Skill | Location | What it does |
|---|---|---|
| [dont-repeat-yourself](../library/deep-clean/dont-repeat-yourself/SKILL.md) | Library | Find every concept implemented more than once in a scope (a repository, a PR, a directory, a concept) and give it one well-tested implementation. Identical copies are extracted automatically; behaviour differences and h… |
| [improve-codebase-architecture](../library/deep-clean/improve-codebase-architecture/SKILL.md) | Library | Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick. |
| [no-comments](../library/deep-clean/no-comments/SKILL.md) | Library | Audit a diff or files for redundant comments, bad lint/type suppressions, and workaround code; fix accepted findings and offer type/test/lint encodings for real constraints. |
| [prune-tests](../library/deep-clean/prune-tests/SKILL.md) | Library | Prune tests that guard no behavior. |
| [untangle-codebase](../library/deep-clean/untangle-codebase/SKILL.md) | Library | Untangle a whole codebase in one pass, so agents working in it read less per change, break less without noticing, and debug faster. |

## Library: verify-and-audit

| Skill | Location | What it does |
|---|---|---|
| [blast-radius](../library/verify-and-audit/blast-radius/SKILL.md) | Library | Find what a change could break somewhere else before it ships, beyond the diff, and prove the one fact it's safe because of by running real code instead of writing it up. Use for 'blast radius of X', 'what could this br… |
| [create-verification-skill](../library/verify-and-audit/create-verification-skill/SKILL.md) | Library | Generate a project-local verification skill that drives your app the way a user does — any language, framework, or platform. Use for /create-verification-skill, \"make a control skill for this repo\", or when a project … |
| [maintain-verification-skill](../library/verify-and-audit/maintain-verification-skill/SKILL.md) | Library | Periodic pass that keeps a project's verification skill and feature map honest: parallel source readers per feature, one live session driving every feature, at most one PR of proven corrections. Use for /maintain-verifi… |
| [performance-optimization](../library/verify-and-audit/performance-optimization/SKILL.md) | Library | Optimizes application performance across frontend, backend, queries, and databases. Use when performance requirements exist, when you suspect performance regressions, when Core Web Vitals or load times need improvement,… |
| [security-audit](../library/verify-and-audit/security-audit/SKILL.md) | Library | Security guidance and vulnerability review for codebases, APIs, services, CLI tools, libraries, and daemons. Use for security questions, focused reviews, vulnerability research, security audits, or pen tests. Run the co… |

## Library: ui-and-polish

| Skill | Location | What it does |
|---|---|---|
| [accessibility-engineering](../library/ui-and-polish/accessibility-engineering/SKILL.md) | Library | Audits existing interfaces for WCAG 2.2 AA conformance and remediates the violations found. Use when auditing a page or component for accessibility, running axe-core or pa11y, triaging a11y violations, or checking scree… |
| [animate](../library/ui-and-polish/animate/SKILL.md) | Library | Build an animation from scratch, making the decisions in the order that determines whether it feels right — should it animate at all, what purpose, which tool, which properties, which curve and duration, how it interrup… |
| [break-ui](../library/ui-and-polish/break-ui/SKILL.md) | Library | Try to break a piece of UI by feeding it worst-case data — long names, unbreakable emails, one-letter names, missing fields, huge counts, zero items, long labels, non-Latin text, emoji, extreme numbers — then render it … |
| [design-taste-frontend](../library/ui-and-polish/design-taste-frontend/SKILL.md) | Library | tasteskill 2.5.1, the anti-slop frontend skill. Builds professional company websites at the level of figma.com and x.ai: plain copy in a voice of its own, one system, one section per screen, equal edges, real photograph… |
| [frontend-ui-engineering](../library/ui-and-polish/frontend-ui-engineering/SKILL.md) | Library | Builds production-quality, accessible, responsive user-facing UIs. Use when building or modifying interfaces and pages, creating components, implementing layouts, meeting WCAG accessibility requirements, managing state,… |
| [mobile-native](../library/ui-and-polish/mobile-native/SKILL.md) | Library | Make a web app feel native on a phone — the small CSS and meta-tag fixes that separate "a website in a browser" from something that feels installed. Covers sticky hover states, tap highlight flashes, the 100vh bug, inpu… |
| [review-animations](../library/ui-and-polish/review-animations/SKILL.md) | Library | Reviews animation and motion code against a high craft bar derived from Emil Kowalski's design engineering philosophy. Default to flagging; approval is earned. |
| [shadcn](../library/ui-and-polish/shadcn/SKILL.md) | Library | Manages shadcn components and projects — adding, searching, fixing, debugging, styling, and composing UI, including chat interfaces. Provides project context, component docs, and usage examples. Applies when working wit… |

## Library: stack

| Skill | Location | What it does |
|---|---|---|
| [supabase](../library/stack/supabase/SKILL.md) | Library | Use when doing ANY task involving Supabase. Triggers: Supabase products (Database, Auth, Edge Functions, Realtime, Storage, Vectors, Cron, Queues); client libraries and SSR integrations (supabase-js, @supabase/ssr) in N… |
| [supabase-postgres-best-practices](../library/stack/supabase-postgres-best-practices/SKILL.md) | Library | Postgres best practices maintained by Supabase, for Postgres running anywhere. Load this skill BEFORE writing or changing anything that lives in a Postgres database: creating or altering tables and columns (including ch… |
| [vercel-react-best-practices](../library/stack/vercel-react-best-practices/SKILL.md) | Library | React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tas… |

## Library: seo-and-marketing

| Skill | Location | What it does |
|---|---|---|
| [block-ai-scrapers](../library/seo-and-marketing/block-ai-scrapers/SKILL.md) | Library | Block AI coding agents (Claude Code, Cursor, OpenCode, Grok, Codex, ChatGPT, Perplexity), WebFetch tools, CLI scrapers, and headless browsers from scraping your website or API while keeping verified Googlebot SEO indexi… |
| [blog-refresher](../library/seo-and-marketing/blog-refresher/SKILL.md) | Library | Refresh and improve existing blog posts to outrank competitors using a 6-phase content audit and SERP gap analysis. Use when the user wants to update, refresh, or improve an existing blog post, recover lost rankings, or… |
| [build-in-public](../library/seo-and-marketing/build-in-public/SKILL.md) | Library | Turns real journal and git evidence across active projects into proof-led X and LinkedIn posts that help the right people remember the builder, try the products, give useful feedback, and trust the work. |
| [competitors](../library/seo-and-marketing/competitors/SKILL.md) | Library | When the user wants to create or audit comparison and alternative pages ('X vs Y', 'X alternative', 'best X alternatives'), or asks what a public page may say about a competitor: page formats, fair claims, and outdated … |
| [copywriting](../library/seo-and-marketing/copywriting/SKILL.md) | Library | When the user wants to write or rewrite page copy (homepage, landing, pricing, feature), or asks which headline, promise, or message to lead with. Diagnoses the input first (blank brief, real voice, or point edit) and c… |
| [directory-submissions](../library/seo-and-marketing/directory-submissions/SKILL.md) | Library | Launch and submit a startup, SaaS, AI tool, or MCP server across 50+ high-DR software review sites, startup launchpads, MCP registries, and GitHub Awesome lists using a single Product Manifest and guided browser/PR subm… |
| [domain-migration](../library/seo-and-marketing/domain-migration/SKILL.md) | Library | Executes a domain rebrand, subdomain-to-subfolder merge, or blog URL consolidation with zero ranking loss, shipping a verified 1-to-1 redirect config, `scripts/verify-redirects.sh`, canonical and schema cutover edits, a… |
| [internal-linking](../library/seo-and-marketing/internal-linking/SKILL.md) | Library | Runs reverse internal linking ("traffic-to-money routing") in the user's repo, editing high-traffic informational posts in place to pass contextual links and prefilled tool callouts to `/pricing`, `/use-cases/*`, `/vs/*… |
| [on-page](../library/seo-and-marketing/on-page/SKILL.md) | Library | Run a fast technical + on-page SEO check and ship structural fixes (SSR HTML, indexability, title, H1, direct lead, Q&A H2s, HTML table, site focus, AI citation readiness). Use when the user asks for /on-page, an on-pag… |
| [parasite-and-pr](../library/seo-and-marketing/parasite-and-pr/SKILL.md) | Library | Generate a ready-to-publish third-party syndication bundle (`marketing/distribution/<slug>/`) with a privacy-audited wire press release, a canonicalized Dev.to/Hashnode teardown, and an AI-crawler-optimized LinkedIn/par… |
| [programmatic-seo](../library/seo-and-marketing/programmatic-seo/SKILL.md) | Library | When the user wants SEO pages at scale from templates and data, or asks whether a page set will rank or look thin: location, integration, comparison, directory, and '[X] for [Y]' pages, each useful rather than thin. For… |
| [proof-kb](../library/seo-and-marketing/proof-kb/SKILL.md) | Library | Build and maintain an atomic First-Hand Proof Knowledge Base (seo/kb/) inside a repository, draft or upgrade pages with Consensus + Proof Card architecture, and propagate new benchmarks or facts across every matching pa… |
| [schema](../library/seo-and-marketing/schema/SKILL.md) | Library | When the user wants to add, fix, or validate schema markup (JSON-LD), or asks which type fits a page or whether some markup is allowed: product, review, recipe, FAQ, rich result eligibility (FAQ no longer earns Google r… |
| [seo-audit](../library/seo-and-marketing/seo-audit/SKILL.md) | Library | When the user wants to audit or diagnose SEO, or asks why traffic dropped, a page won't rank, or whether a setup like canonicals, hreflang, or redirects is right: technical SEO, indexing, Google updates, on-page and tit… |
| [seo-blog-images](../library/seo-and-marketing/seo-blog-images/SKILL.md) | Library | Plan, generate, compress, verify, and wire high-CTR cover images and inline proof visuals into blog posts (MDX, Astro, Next.js, Hugo, HTML) with strict image SEO checks. Use when adding a blog cover or OG image, generat… |
| [unslop-seo](../library/seo-and-marketing/unslop-seo/SKILL.md) | Library | Run an in-place editorial de-slopping and structural Answer-Engine (GEO / LLM citation) HTML pass across MDX blog posts, landing pages, and documentation. Use when cleaning up AI-generated drafts, grounding vague market… |

## Library: scraping

| Skill | Location | What it does |
|---|---|---|
| [scrapling-official](../library/scraping/scrapling-official/SKILL.md) | Library | Scrape web pages using Scrapling with HTTP requests, stealth browsers, JavaScript rendering, browser actions, API response capture, concurrent spiders, and adaptive parsing. Use when asked to scrape, crawl, or extract d… |

## Library: thinking-and-writing

| Skill | Location | What it does |
|---|---|---|
| [prototype](../library/thinking-and-writing/prototype/SKILL.md) | Library | Build a throwaway prototype to answer a design question. Use when the user wants to sanity-check whether a state model or logic feels right, or explore what a UI should look like. |
| [show-me](../library/thinking-and-writing/show-me/SKILL.md) | Library | Help the user understand the current topic visually with concise diagrams, code-shape sketches, and focused HTML artifacts. |
| [to-questionnaire](../library/thinking-and-writing/to-questionnaire/SKILL.md) | Library | Turn a decision you can't fully answer into a questionnaire for someone else to fill in. |
| [unslop](../library/thinking-and-writing/unslop/SKILL.md) | Library | Cut AI tells from any writing. |
| [wizard](../library/thinking-and-writing/wizard/SKILL.md) | Library | Generate an interactive bash wizard that walks a human through steps only they can perform. Use when provisioning infrastructure, setting up credentials or CI secrets, walking an unfamiliar third-party dashboard, or run… |

## Library: agent-and-mcp

| Skill | Location | What it does |
|---|---|---|
| [find-skills](../library/agent-and-mcp/find-skills/SKILL.md) | Library | Helps users discover and install agent skills. Use when the user asks to find or install a skill, or asks whether one exists for a task. Skip ordinary how-to questions that need no new capability. |
| [mcp-builder](../library/agent-and-mcp/mcp-builder/SKILL.md) | Library | Guide for creating high-quality MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools. Use when building MCP servers to integrate external APIs or services,… |
| [writing-for-agents](../library/agent-and-mcp/writing-for-agents/SKILL.md) | Library | Writing documents for agents. Use when creating or editing skills, or modifying AGENTS.md or CLAUDE.md. |
