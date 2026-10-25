# DESIGN.md — Visual System & UI Direction

Defines this project's visual tokens, typography, component conventions, and quality checks. Leave unused sections blank or delete them; load before building UI.

For specialist guidance, check `C:\Users\kwakh\.agents\docs\SKILL-CATALOG.md` (`library/ui-and-polish/`):
- `design-taste-frontend` — company/marketing/landing sites and anti-slop finish gate
- `frontend-ui-engineering` — React/Tailwind app UI patterns and states
- `shadcn` — `shadcn/ui` component conventions and presets
- `animate` & `review-animations` — motion implementation and critique
- `accessibility-engineering` — WCAG 2.2 AA audit and remediation

---

## 1. Visual direction
- **Product surface:** `<e.g. SaaS dashboard / marketing site / developer tool>`
- **Tone & density:** `<e.g. crisp light editorial, compact data workspace>`
- **Reference bar:** `<1-2 real references or existing design system path>`

## 2. Color tokens
Use semantic tokens (not one-off hex values in components):

| Token | Value / CSS var | Purpose |
|---|---|---|
| `--bg` | `<value>` | Page background |
| `--surface` | `<value>` | Cards, panels, modals |
| `--border` | `<value>` | Hairlines and dividers |
| `--text` | `<value>` | Primary copy and headings |
| `--text-muted` | `<value>` | Secondary labels and hints |
| `--accent` | `<value>` | Primary action and focus ring |
| `--danger` | `<value>` | Destructive actions and errors |

## 3. Typography & spacing
- **Fonts:** heading `<font>`, body `<font>`, mono `<font>`
- **Scale:** follow the project's spacing and type scale consistently (`h1` -> `h2` -> `h3` -> `body` -> `small`; never skip heading levels)
- **Icons:** `<library, e.g. lucide-react>`

## 4. Interaction & state rules
- Cover empty, loading (skeleton/status), error (actionable retry), and disabled states for every async view.
- Keyboard accessible (`<button>`/`<a>`, visible focus ring, modal focus trap) and verified at mobile (`320px`) through desktop (`1440px`).
- Respect `prefers-reduced-motion` and gate hover states behind `@media (hover: hover) and (pointer: fine)`.
