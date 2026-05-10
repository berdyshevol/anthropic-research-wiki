---
type: source
title: "Anthropic Economic Index report: Learning curves"
slug: economic-index-march-2026-report
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/economic-index-march-2026-report
published: 2026-03-24
category: Economic Research
authors: Maxim Massenkoff, Eva Lyubich, Peter McCrory (lead); Ruth Appel, Ryan Heller
sources: [economic-index-march-2026-report, anthropic-economic-index-january-2026-report]
tags: [economic-research, anthropic-economic-index, learning-curves, tenure, model-selection]
---

# Anthropic Economic Index report: Learning curves

## TL;DR

Conversation-derived [Anthropic Economic Index](../entities/anthropic-economic-index.md) report on a 1-million-conversation February 2026 [Claude](../entities/claude.md).ai sample. Two structural shifts since November 2025: usage **diversifies** (top 10 tasks fall from 24% to 19% of traffic; coding migrates from claude.ai to API; personal use rises from 35% to 42%) and users **strategically pick models** by task (Opus +4pp on coding vs. average; −7pp on tutoring). The report's headline empirical claim is a **tenure–success correlation**: users with ≥6 months on the platform have a **10% higher conversation success rate** even after controlling for task type and country, which the authors interpret as learning-by-doing rather than selection ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

## Key claims

- **Usage is diversifying.** Top 10 tasks accounted for **19%** of February 2026 Claude.ai traffic, down from **24%** in November 2025 ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Coding migrated off Claude.ai.** Coding tasks shifted from claude.ai onto first-party API workflows over the same period ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Personal-use share is up.** Personal conversations rose from **35% → 42%** of Claude.ai traffic from November 2025 to February 2026 ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Average task value declined.** From **$49.30 → $47.90** hourly-wage-equivalent — consistent with the platform absorbing more lower-wage tasks as personal use grows ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Users match model to task.** On Claude.ai, **Opus is used 4pp more than average for coding tasks and 7pp less than average for tutoring-related tasks** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Tenure–success correlation.** Users with **≥6 months tenure** show a **10% higher conversation success rate**; the gap survives controls for task type and country, which the authors read as evidence of learning-by-doing ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **US per-capita usage is converging across states.** The share of per-person usage going to the **top five states fell from 30% → 24%** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Cross-country usage is slightly more concentrated.** Top 20 countries' share rose from **45% → 48%** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Skill-biased technological change is flagged as a concern.** "Early adopters with high-skill tasks have more successful interactions with Claude than later, less technical adopters" ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

## Methods / setup

- **Dataset.** 1,000,000 [Claude](../entities/claude.md).ai conversations sampled **February 5–12, 2026**, processed through Anthropic's privacy-preserving data analysis system ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Task taxonomy.** O*NET–SOC occupation/task classification framework ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Task-value estimation.** Bureau of Labor Statistics wage data (yields the $47.90 hourly-wage-equivalent figure) ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Tenure analysis.** Regressions with fixed effects for specific tasks; tenure–success comparisons additionally control for country ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Platform comparison.** Claude.ai vs. first-party API platforms — used to evidence the coding-migration claim ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Public dataset.** Underlying data published on Hugging Face under `Anthropic/EconomicIndex` ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

## Findings

### Diversification of usage

- **Task concentration falls.** Top-10-task share dropped from **24% (Nov 2025) → 19% (Feb 2026)** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Personal/work mix shifts toward personal.** Personal conversations: **35% → 42%** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Coding leaves Claude.ai for the API.** Documented as a platform-mix shift, not as a fall in absolute coding use ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Average hourly-wage-equivalent task value falls $49.30 → $47.90** — consistent with diversification into lower-wage personal tasks ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

### Model selection by task

- Users on Claude.ai pick **Opus** disproportionately for coding (+4pp vs. average) and disproportionately *less* for tutoring (−7pp vs. average), evidencing capability-aware routing rather than uniform default-model use ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- Three named tiers: **Opus** (highest performance), **Sonnet** (default), **Haiku** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

### Tenure and success

- Users with **≥6 months tenure** have a **10% higher conversation success rate** than newer users.
- The gap survives **fixed-effect controls for specific tasks and country**, which the authors take as evidence the difference is a **learning-by-doing** effect rather than a task-mix or geography artifact ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- The authors caveat the causal claim with three confounds they cannot yet fully separate: **selection bias** among early adopters, **survivorship bias** (the people who keep using the platform may be the ones for whom it works), and **cohort effects**. They note "over time, we will be able to more cleanly isolate cohort and survivorship bias from learning-by-doing" ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

### Geographic patterns

- **US sub-national convergence.** Per-person usage share concentrated in the top-five states fell from **30% → 24%** between Nov 2025 and Feb 2026 — adoption is spreading beyond the early-adopter coastal/urban concentration ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Cross-country slight concentration.** Top-20-country share rose **45% → 48%** ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

## Open questions / limitations

1. **Tenure-success causal claim is not yet identified.** The authors flag selection, survivorship, and cohort effects as confounds and explicitly defer cleaner identification to future iterations as the panel deepens ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
2. **Coding-migration claim is platform-share, not absolute.** Whether absolute coding use on Claude.ai is falling, or whether API use is simply growing faster, is not separated in the published summary ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
3. **Skill-biased technological change framing is suggestive.** The report flags the concern but the published findings are not designed as a causal test of the SBTC hypothesis ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
4. **Conversation-derived only.** Like [how-australia-uses-claude](how-australia-uses-claude.md), this report is built on Claude.ai conversation samples — it does *not* draw on first-hand survey self-reports the way the [Anthropic Economic Index Survey](economic-index-survey-announcement.md) instrument does ([economic-index-march-2026-report](economic-index-march-2026-report.md)).

## Connections

- **Same dataset window as the [How Australia Uses Claude](how-australia-uses-claude.md) brief.** Both are built on the February 2026 1-million-conversation Claude.ai sample. The Australia brief slices it geographically (one country); this report slices it temporally (Feb 2026 vs. Nov 2025) and by user attribute (tenure, model choice). They are designed to be read together as the conversation-derived stream of the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program.
- **Forward-referenced from [What 81,000 people told us about the economics of AI](81k-economics.md).** That source explicitly forward-pointed to this "Learning curves" report alongside the Australia brief as the time- and country-resolved cuts of AEI data. With this ingest the cross-stream forward reference is closed.
- **Sits alongside the [Anthropic Economic Index Survey](economic-index-survey-announcement.md).** This report is part of the **conversation-derived** measurement stream; the survey is the **self-report** stream. Both measure the same underlying user population with different bias profiles (classifier/platform-mix bias here; selection/recall bias there). Together they form the AEI program's two-stream architecture.
- **Tenure-success finding parallels [observed exposure](../concepts/observed-exposure.md).** Both this report and [81k-economics](81k-economics.md) operationalize *intensity of use*: observed exposure measures the share of a worker's tasks routed through Claude (self-report); tenure measures how long a user has been on the platform (behavioral). Both correlate with productivity outcomes but with different identification stories — the survey-derived exposure measure correlates with self-rated productivity *and* displacement concern, while the tenure measure here is a within-platform success-rate gap conditional on task and country.
- **Model-selection-by-task finding informs the Claude entity page.** Documents that Claude.ai users do not just default to Sonnet — they actively route work to Opus (+4pp coding) or away from it (−7pp tutoring). See [entities/claude.md](../entities/claude.md) for the integrated record.
- **Nov 2025 baseline supplied by [Anthropic Economic Index: New building blocks for understanding AI use](anthropic-economic-index-january-2026-report.md).** The 24% top-10 task share and 35% personal-use share that this report's diversification trend is calibrated against come from the January 2026 primitives report, which works the **earlier Nov 13–20, 2025** 1M-conversation Claude.ai sample. The two reports together span the Nov 2025 → Feb 2026 quarter; the January report establishes the baseline and formalizes the [economic primitives](../concepts/economic-primitives.md) (six per-conversation classifier-derived measures) that this report's tenure–success cut is downstream of (the success primitive specifically). The January report also delivers the AEI's first ingested macro labor-productivity-growth estimate (1.0–1.2 pp/yr success-adjusted) and the first ingested **US-state convergence** finding (Gini 0.37 → 0.32 between Aug → Nov 2025) — temporally adjacent to this report's separate top-5-state convergence finding (30% → 24% from Nov 2025 → Feb 2026) on a different statistic.
