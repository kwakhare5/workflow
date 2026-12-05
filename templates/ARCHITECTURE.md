# ARCHITECTURE.md — Technical Blueprint

Load on demand for structural changes or onboarding — not every session. Keep facts real and stack-specific to this project; delete sections that do not apply.

---

## System overview
```
<Short ASCII diagram of components, boundaries, and external services>
```

## Modules and responsibilities
| Module / Service | Location | Owns | Boundary / Interface |
|---|---|---|---|
| `<name>` | `<path or host>` | `<responsibility>` | `<HTTP / CLI / RPC / DB>` |

## Data and storage
- **Primary store:** `<engine / file format / none>`
- **Schema / source of truth:** `<path to schema, migrations, or models>`
- **Key invariants:** `<ownership, soft-delete, idempotency, etc.>`

## External dependencies and env vars
- **Services:** `<service — purpose>`
- **Env var names only (never values):** `<VAR_ONE, VAR_TWO>`

## Key flows
### `<Primary user or data flow>`
1. `<Input / trigger>`
2. `<Validation / core logic>`
3. `<Side effect / persisted state / output>`

## Decisions
- Architectural decisions live in `docs/adr/NNNN-slug.md` (created lazily via `domain-modeling`, not duplicated here).
