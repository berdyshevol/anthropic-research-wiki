# process_link.md — Runbook

You are processing **one** Anthropic research article into the wiki, end to end. Read this file fully before starting. Read [../CLAUDE.md](../CLAUDE.md) for the wiki schema and conventions — this runbook is the *workflow*; CLAUDE.md is the *page format*.

## Logging

Every numbered step below ends with: append a single line to [log.md](log.md) in this format:

```
[YYYY-MM-DDTHH:MM:SSZ] step-N | <short detail>
```

Use ISO-8601 UTC timestamps. Keep details short — slug, file path, error code, etc.

If a step fails, append `step-N FAILED | <reason>` to log.md and stop. Do **not** mark the task complete.

## Steps

### 0. Setup checks

- If `.git` does not exist at the repo root, run `git init` and `git add . && git commit -m "Initial commit"` so the per-article commits in step 6 have something to attach to.
- Verify `tasks.md`, `raw/`, `wiki/sources/`, `wiki/topics/`, `wiki/concepts/`, `wiki/entities/`, `wiki/index.md`, `wiki/log.md` exist. (Index and wiki log may not yet exist on the very first run — create them if missing using the format described in CLAUDE.md.)
- Log: `step-0 | setup ok`.

### 1. Pick next task

- Read [tasks.md](tasks.md). Find the **first** line beginning with `- [ ]`.
- If none: log `step-1 | no pending tasks` and exit cleanly. Do not commit.
- Parse the line: `DATE | CATEGORY | TITLE | URL`.
- Log: `step-1 | picked <DATE> <TITLE>`.

### 2. Derive slug

- The URL is already in tasks.md. The canonical slug is the **last path segment of the URL**, lowercased. Use this slug for all filenames.
- If the URL is `???`, look it up at https://www.anthropic.com (try /research/, /features/, /news/ — sitemap.xml is the source of truth) and **rewrite the line in tasks.md** with the resolved URL before continuing. Log `step-2 | resolved missing URL: <url>`.
- Log: `step-2 | slug=<slug>`.

### 3. Fetch and save raw clip

- If `raw/<DATE>-<slug>.md` already exists, skip the fetch. Log `step-3 | raw exists, skipping`.
- Otherwise: WebFetch the URL with a prompt that extracts full content (title, date, authors, abstract, claims, methods, findings, limitations, named concepts/products). Save the result to `raw/<DATE>-<slug>.md` with frontmatter:

  ```yaml
  ---
  url: <full url>
  title: <title>
  published: <DATE>
  fetched: <today's date>
  category: <category from tasks.md>
  authors: <if listed, else "not listed">
  ---
  ```
- Log: `step-3 | saved raw/<DATE>-<slug>.md`.

### 4. Integrate into wiki

Follow the **Ingest** section of [../CLAUDE.md](../CLAUDE.md). Concretely:

1. Create `wiki/sources/<slug>.md` using the source-page template (TL;DR, Key claims, Methods, Findings, Open questions, Connections).
2. Update the relevant topic page in `wiki/topics/` (alignment, interpretability, societal-impacts, policy, economic-research, science, etc.). Create the topic page if it doesn't exist.
3. For each named concept/entity in the source:
   - If a page exists, add a citation and integrate any new info. Flag contradictions with `**Contradiction:** ...`.
   - If a page doesn't exist and the concept/entity meets the threshold (mentioned in 2+ sources, OR treated in depth in this one), create it.
4. Update `wiki/index.md` — add new pages, update one-liners on touched pages, refresh the source list (reverse-chron).
5. Append to `wiki/log.md` per CLAUDE.md format: `## [<DATE>] ingest | <Title>` plus one-line bulleted summary of created/updated pages.
- Log: `step-4 | wrote source page + N topic/concept/entity updates`.

### 5. Mark task complete

- In `tasks.md`, replace the `- [ ]` for this exact task line with `- [x]`. Do not edit any other line.
- Log: `step-5 | tasks.md updated`.

### 6. Commit

- `git add raw/ wiki/ run/tasks.md run/log.md`
- `git commit -m "Process: <Title>"` (use the title verbatim from tasks.md; quote it for the shell)
- Do **not** push.
- Log: `step-6 | committed <short sha>`.

### 7. Done

- Log: `step-7 | done <Title>`.
- Exit. Do not pick another task. The wrapper script (or another invocation) handles the next one.

## Constraints

- **One task per invocation.** Do not loop within a single run.
- **No wiki edits before raw is saved.** Saving the raw clip is the durable step; if it fails, nothing else should change.
- **Do not edit `CLAUDE.md`, `wiki.md`, or `process_link.md` during a run.** If you find a reason to, log it and ask the user.
- **Be conservative on entity/concept page creation.** Two+ sources or deep treatment in one. Don't pre-emptively split pages.
- **Citations are mandatory.** Every non-trivial claim on a wiki page links to the source page that contributed it.
