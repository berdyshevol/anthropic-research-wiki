---
url: https://www.anthropic.com/research/economic-index-primitives
title: "Anthropic Economic Index report: Economic primitives"
published: 2026-01-15
fetched: 2026-05-10
category: Economic Research
authors: not listed in fetched extract (companion URL anthropic-economic-index-january-2026-report names: Ruth Appel, Maxim Massenkoff, Peter McCrory, Miles McCain, Ryan Heller, Tyler Neylon, Alex Tamkin)
---

# Anthropic Economic Index report: Economic primitives

> **Ingest note (2026-05-10).** This URL (`/research/economic-index-primitives`) and the URL `/research/anthropic-economic-index-january-2026-report` (already ingested as `raw/2026-01-15-anthropic-economic-index-january-2026-report.md`) both correspond to the **same January 15, 2026 release**. The published page title is "Anthropic Economic Index report: Economic primitives"; the `tasks.md` line for the companion URL uses an alternate title "Anthropic Economic Index: New building blocks for understanding AI use." This raw file is preserved for provenance under this URL's canonical slug; the comprehensive content extract lives at the companion raw file. The wiki source page for this URL acts as an **alias** that points to the canonical wiki page [`wiki/sources/anthropic-economic-index-january-2026-report.md`](../wiki/sources/anthropic-economic-index-january-2026-report.md).

## Why two task lines exist

`tasks.md` lists two separate `2026-01-15` Economic Research entries:

1. `Anthropic Economic Index: New building blocks for understanding AI use` → `/research/anthropic-economic-index-january-2026-report` (processed first)
2. `Anthropic Economic Index report: Economic primitives` → `/research/economic-index-primitives` (this entry)

The `anthropic.com` site exposes the same January 15, 2026 report under both URL slugs. The first ingest deeply integrated the content; this second ingest preserves the alternate URL in `raw/` and writes a thin alias source page rather than duplicating five entity/concept updates that have already been made.

## Comprehensive content extract

Reproduced below is the WebFetch extract for `https://www.anthropic.com/research/economic-index-primitives`. It is consistent with the content captured in the companion raw file; differences are surface-level (the extract here is more synthesis-style, the companion file is more detailed). Both are kept for provenance.

### TL;DR

Anthropic introduces "economic primitives" — five foundational measurements tracking AI's economic impact over time: task complexity, skill level, purpose (work/education/personal), AI autonomy, and success. Using November 2025 data (Claude Sonnet 4.5), the report examines how AI changes job tasks and occupations, finding uneven impacts concentrated among high-skilled workers and specific occupations.

### Key claims

- More complex tasks receive greater speedup from Claude (9× for high-school-level, 12× for college-level tasks).
- AI's productivity gains concentrate in high-human-capital work, benefiting white-collar professionals.
- Claude has 66% success on college-level tasks vs. 70% on below-high-school tasks.
- AI adoption varies dramatically by country GDP per capita — education-focused in lower-income regions, work/personal in higher-income regions.
- Task automation patterns shifted: augmentation now leads (52%) over automation (45%) on Claude.ai.
- Claude-covered tasks tend to be higher-skilled (14.4 years education) than economy average (13.2 years).
- Removing AI-covered tasks would cause net job deskilling across most professions.
- Productivity gains revised downward when accounting for task reliability: 1.2% annually (Claude.ai) vs. 1.0% (API).
- US Claude use is becoming geographically less concentrated, with potential equalization within 2–5 years.

### Methods / setup

- 1M Claude.ai conversations (Free / Pro / Max).
- 1M first-party API transcripts.
- Sample period: November 2025 (companion file specifies November 13–20, 2025).
- Privacy-preserving analysis methodology referenced as "CLIO."
- 3,000 unique work tasks identified on Claude.ai; mapped to O*NET occupational database; classified by required years of education.
- Speedup calculated relative to estimated human-only completion time.
- Comparison with METR's task horizon benchmarks.

### Findings

| Metric | Value |
|---|---|
| Speedup (high school level) | 9× |
| Speedup (college level) | 12× |
| Success rate (college tasks) | 66% |
| Success rate (<HS tasks) | 70% |
| Claude Sonnet 4.5 task horizon | ~3.5 hours (API), ~19 hours (Claude.ai) |
| METR benchmark (50% success) | ~2 hours |
| Top-10 tasks share of Claude.ai | 24% (up from 21% in Jan 2025) |
| Computer/math tasks | ~33% Claude.ai, ~50% API |
| AI-covered tasks education | 14.4 years (vs. economy 13.2) |
| Augmentation (Claude.ai) | 52% (up from 47% Aug 2025) |
| Automation (Claude.ai) | 45% (down from 49% Aug 2025) |
| Productivity gain (baseline) | 1.8 pp/yr |
| Productivity gain (reliability-adjusted, Claude.ai) | 1.2 pp/yr |
| Productivity gain (reliability-adjusted, API) | 1.0 pp/yr |

Top Claude.ai regions: US, India, Japan, UK, South Korea. Adoption strongly correlated with GDP per capita. Education use higher in lower-income countries; work/personal use higher in higher-income countries. US state concentration declining across 2025.

Occupations disproportionately affected: data entry keyers, radiologists. Occupations relatively less affected: teachers, software developers. Most professions would see average skill level decline if Claude-covered tasks fully automated.

### Limitations and open questions

- Selection bias in task sample: users bring tasks to Claude they're confident will work.
- Task decomposition in Claude.ai: users break complex tasks into smaller steps, making horizons non-comparable to fixed-task benchmarks.
- Incomplete occupational mapping; unclear how conversations map to real-world job changes.
- Doesn't account for dynamic labor-market adjustment.
- Model improvement trajectory will change task composition AI covers.
- Tasks may migrate from Claude.ai to API as reliability increases.
- Deskilling is "useful signal as to the most immediate effects," not a prediction.

### Named concepts

Economic Primitives (the five new measurements + carried-over task category), Task Complexity, Effective AI Coverage, Task Horizon, Speedup Factor, Success Rate, O*NET Database, Skill-Biased Technical Change, CLIO, Augmentation vs. Automation, GDP per Capita Adoption Curve.

### Named products / projects / partners

- Anthropic Products: Claude, Claude Sonnet 4.5, Claude Opus 4.5, Claude.ai, Claude API.
- Anthropic Initiatives: Anthropic Economic Index (this is the 4th report in the series).
- Partners cited: METR (task horizon benchmarks), Microsoft (research on AI use vs. income), Rwandan Government & ALX (AI literacy partnership), O*NET / US Bureau of Labor Statistics.

### Selected verbatim passages

> "More complex tasks were sped up the most by Claude" with "high school education (12 years) were sped up by a factor of 9, while those requiring a college degree (16 years) were sped up by a factor of 12."

> "Claude successfully completes tasks that require a college degree 66% of the time, compared to 70% for those tasks that require less than a high school education."

> "AI's productivity gains are currently accruing in tasks that require relatively high human capital, which is consistent with the evidence that white collar professionals are more likely to use AI at work."

> "Claude's impact on task speedup scales more sharply with complexity than complexity correlates with a decrease in success rate."

> "Even a 1 percentage point increase in annual labor productivity growth would still be notable: it would return US productivity growth to the rates of the late 1990s and early 2000s."

> "The impact of AI on the global workforce remains a highly uneven one: AI use remains concentrated in specific countries and occupations."
