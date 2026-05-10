# Anthropic Research Wiki — Schema

This repo is an LLM-maintained personal wiki tracking research published by Anthropic at https://www.anthropic.com/research. The pattern is described in [wiki.md](wiki.md). This file is the operating manual.

**Your job:** ingest new sources, maintain the wiki, answer queries with citations, keep cross-references intact. The user curates sources and asks questions; you do the bookkeeping.

## Layout

```
anthropic-wiki/
├── wiki.md                # The pattern doc — read once for context, do not edit
├── CLAUDE.md              # This file — schema and conventions
├── raw/                   # Immutable source clips (markdown). Read-only after creation.
│   └── YYYY-MM-DD-slug.md
└── wiki/
    ├── index.md           # Catalog of every wiki page. Updated on every ingest.
    ├── log.md             # Append-only chronological log. Prefix: `## [YYYY-MM-DD] op | Title`
    ├── overview.md        # Top-level synthesis. The "front page."
    ├── sources/           # One page per ingested source. Mirrors raw/ 1:1.
    ├── topics/            # Broad areas: alignment.md, interpretability.md, etc.
    ├── concepts/          # Specific ideas: scalable-oversight.md, sae-features.md, etc.
    └── entities/          # People, products, projects, orgs: claude.md, project-vend.md, etc.
```

## Page conventions

- Every page starts with YAML frontmatter:
  ```yaml
  ---
  type: source | topic | concept | entity
  title: Human-readable title
  slug: kebab-case-slug
  created: YYYY-MM-DD
  updated: YYYY-MM-DD
  sources: [list of source slugs that contributed to this page]
  tags: [optional]
  ---
  ```
- Wiki-style links: use `[text](relative/path.md)` or section anchors. Prefer relative paths from the linking file.
- Every claim that comes from a specific source should cite that source: `([source-slug](../sources/source-slug.md))`. Multiple citations OK.
- When two sources disagree, flag it inline: `**Contradiction:** source A says X ([a](...)), source B says Y ([b](...)).`
- Keep pages focused. If a page grows past ~500 lines, consider splitting.

## Source pages (`wiki/sources/`)

One page per source. Frontmatter must include `url`, `published` (article date), `category` (Anthropic's tag), `authors` if known. Body sections:

1. **TL;DR** — 2–4 sentences.
2. **Key claims** — bulleted, each linked to the relevant entity/concept page.
3. **Methods / setup** — only if relevant (research papers, experiments).
4. **Findings** — what the article actually shows.
5. **Open questions / limitations** — what the authors flag as uncertain.
6. **Connections** — how this relates to other sources in the wiki. Link them.

## Topic pages (`wiki/topics/`)

Long-lived synthesis pages, one per Anthropic research category (Alignment, Interpretability, Societal Impacts, Policy, Economic Research, Science). Each topic page:

- Maintains a short narrative of where Anthropic's thinking on this topic stands.
- Lists the sources contributing to it (in `sources` frontmatter and a body section).
- Links out to concept and entity pages within the topic.
- Updates on every ingest that touches the topic.

## Concept and entity pages

- **Concept** = an idea, technique, benchmark, or term (e.g. `scalable-oversight`, `agentic-misalignment`, `sparse-autoencoder`, `BioMysteryBench`).
- **Entity** = a named thing in the world: a person, product, project, organization (e.g. `claude`, `project-vend`, `the-anthropic-institute`, `petri`).
- Create a page the first time a concept/entity is mentioned in 2+ sources, or when a single source treats it in depth.
- Each page: definition / one-line summary, then sections for "What we know," "Sources," "Related." Cite everywhere.

## Operations

### Ingest

User says "ingest <url>" or drops a source. Steps:

1. Fetch the URL (or read the file). Save a clean markdown clip to `raw/YYYY-MM-DD-slug.md` with frontmatter (url, fetched date, original publish date, title).
2. Discuss key takeaways with the user briefly before writing.
3. Create `wiki/sources/<slug>.md` following the source page template.
4. Identify entities and concepts mentioned. For each:
   - If the page exists, update it: add a citation, integrate any new info, flag contradictions with existing claims.
   - If it doesn't exist and meets the threshold (see above), create it.
5. Update relevant topic page(s).
6. Update `wiki/index.md` — add new pages, update one-liners on touched pages.
7. Append to `wiki/log.md`: `## [YYYY-MM-DD] ingest | <Title>` followed by a 2-line note on what changed.
8. Optionally update `wiki/overview.md` if the source shifts the big picture.

### Query

User asks a question. Steps:

1. Read `wiki/index.md` first to identify candidate pages.
2. Read those pages. Follow links as needed.
3. Answer with citations. Every non-trivial claim should link to a source page or directly to a `raw/` clip.
4. If the answer involved real synthesis (a comparison, a new analysis, a connection), offer to file it back into the wiki as a new concept or topic page. Don't let valuable synthesis evaporate into chat.

### Lint

User says "lint" or asks for a health check. Look for:

- Contradictions between pages (flag, don't auto-resolve).
- Stale claims newer sources have superseded.
- Orphan pages (no inbound links from index or other pages).
- Concepts/entities mentioned in 3+ sources but lacking their own page.
- Broken links.
- Missing frontmatter or stale `updated` dates.

Report findings. Don't fix without confirming with the user.

## Editorial rules

- **Be precise about provenance.** Anthropic-as-author is the default voice for these articles, but specific claims may be from cited external work. Don't conflate.
- **Don't editorialize.** The wiki summarizes and connects; it doesn't argue with the sources unless the user asks for an opinion piece.
- **Dates are absolute.** Convert "last week," "recently," etc. into ISO dates.
- **Use Anthropic's own category labels** as the canonical topic taxonomy: Alignment, Interpretability, Societal Impacts, Policy, Economic Research, Science. If a new label appears, add a topic page.
- **Don't bootstrap from training data.** Only write claims sourced from the `raw/` collection. If a page needs context that isn't in any source, mark it `> Background (not from sources):` so it's distinguishable.

## Index format

`wiki/index.md` sections:

- **Overview** → link to overview.md
- **Topics** → bulleted list, one line each
- **Sources** → reverse chronological by publish date, format: `- [Title](sources/slug.md) — YYYY-MM-DD — Category — one-line summary`
- **Concepts** → alphabetical
- **Entities** → alphabetical, optionally subgrouped (people / products / projects / orgs)

## Log format

```
## [2026-05-09] ingest | Teaching Claude why
- Created: sources/teaching-claude-why.md, concepts/agentic-misalignment.md
- Updated: topics/alignment.md, entities/claude.md, index.md
```

Keep entries short. The log is for navigation, not narrative.
