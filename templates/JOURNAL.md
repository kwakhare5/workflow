# JOURNAL.md — Work & Evidence Log

Chronological record of meaningful engineering changes and verification evidence. Record facts, not marketing copy.

- **Default (`AGENTS.md`):** Append a compact **4-line card** (`Problem`, `Change`, `Proof`, date heading) after meaningful changes.
- **When using `build-in-public` (`library/seo-and-marketing/build-in-public`):** Use the extended work-card fields (`Still broken / unproven`, `Metric context`, `Engineering references`) when capturing rich proof for public updates.

---

## Default 4-line card

```markdown
## YYYY-MM-DD — <Short factual summary>
- **Problem:** <What broke, blocked progress, or forced a decision?>
- **Change:** <What changed in plain English?>
- **Proof:** <Exact test/command result, file path, or observed behavior.>
```

## Extended work card (for `build-in-public` evidence)

```markdown
### [<Project> - <short factual summary>] YYYY-MM-DD

#### Work card 1: <one tension>
- **Problem / tension:** <What broke, stayed ambiguous, or forced a decision?>
- **Change / decision:** <What changed, in plain English?>
- **Proof:** <Test output, metric, screenshot/demo path, or before/after result.>
- **Still broken / unproven:** <What remains risky, local-only, or unmeasured?>
- **Metric context:** <Environment, sample size, baseline, or `N/A`.>
- **Engineering references:** <Commit hash, issue, file, or test command (keep out of public copy unless needed).>
```
