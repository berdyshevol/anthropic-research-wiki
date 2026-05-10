---
type: source
title: "Anthropic Economic Index: New building blocks for understanding AI use"
slug: anthropic-economic-index-january-2026-report
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/anthropic-economic-index-january-2026-report
published: 2026-01-15
category: Economic Research
authors: Ruth Appel, Maxim Massenkoff, Peter McCrory, Miles McCain, Ryan Heller, Tyler Neylon, Alex Tamkin
sources: [anthropic-economic-index-january-2026-report, economic-index-primitives, estimating-productivity-gains]
tags: [economic-research, anthropic-economic-index, primitives, taxonomy, productivity, geography, augmentation, automation]
---

# Anthropic Economic Index: New building blocks for understanding AI use

## TL;DR

The fourth Anthropic Economic Index report introduces **economic primitives** — five new conversation-derived measures (task complexity, human/AI skill, use case, AI autonomy, task success) that operationalize a richer descriptive taxonomy of how [Claude](../entities/claude.md) is used, layered on top of the prior reports' task-category primitive. Built on a **November 13–20, 2025** sample of 1M Claude.ai conversations + 1M first-party API records, the report is the first ingested wiki source for the **Nov 2025 baseline** that later reports compare against ([economic-index-march-2026-report](economic-index-march-2026-report.md), [india-brief-economic-index](india-brief-economic-index.md)). It also produces the first ingested AEI productivity-growth point estimate (1.0–1.2 pp/yr labor-productivity growth after success-rate adjustment; 0.6–0.9 pp/yr after task-complementarity constraints under CES σ = 0.5) and a **partial reversal of automation toward augmentation** between August and November 2025 (augmented 48% → 52%; automated 49% → 45%).

> Ingest note: the URL `anthropic-economic-index-january-2026-report` and the URL `economic-index-primitives` (a separate task line) point to the same January 15, 2026 release. The published page is titled "Anthropic Economic Index report: Economic primitives"; this wiki page uses the title from `tasks.md`. **The companion task `economic-index-primitives` was ingested on 2026-05-10 as a slug-canonical alias** at [`sources/economic-index-primitives.md`](economic-index-primitives.md), which defers to this page for content.

## Key claims

### Economic primitives (the report's headline contribution)

The report formalizes five new **economic primitives** — directly observable, directionally validated measures of AI use derived per-conversation by classifier — added to the prior reports' task-category primitive for six total. Each primitive is operationalized as follows ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)):

1. **Task complexity** — estimated human completion time without AI; estimated human + AI collaboration time; multitasking within conversation.
2. **Human and AI skills** — years of education required to *understand* the prompt and the response (separately); user's independent capability to complete the task without AI.
3. **Use case** — professional / educational / personal classification.
4. **AI autonomy** — 1–5 scale of how much decision-making the user delegates to Claude (continuing the autonomy measure already used in the [India Country Brief](india-brief-economic-index.md) and earlier reports).
5. **Task success** — Claude's own assessment of whether the task was completed successfully.

External validation: time estimates correlate with measured software-engineering task durations; education estimates correlate with BLS occupational education data at **r > 0.92**; task-success patterns track METR's 2–5 hour AI task-horizon benchmarks ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).

See also the new dedicated concept page: [Economic primitives](../concepts/economic-primitives.md).

### Geography (first ingested AEI global cross-country breakdown)

- The US, India, Japan, the UK, and South Korea **lead in absolute Claude.ai use** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)). The first three of these are corroborated by the [India brief](india-brief-economic-index.md) (India 2nd, US 1st in absolute usage from the same Nov 2025 sample).
- **Global adoption is strongly correlated with GDP per capita: a 1% increase in GDP per capita is associated with a 0.7% increase in Claude.ai usage** — and the report finds **no evidence that low-use countries are catching up**. The first ingested cross-country convergence claim in the AEI program ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).
- **Within the US, workforce composition is the primary predictor of state-level adoption: each 1% increase in the share of computer-and-mathematical professionals is associated with a 0.36% higher per-capita usage**. Concentrations are in DC, Virginia, and Washington. Methodologically convergent with the within-Australia finding from [How Australia Uses Claude](how-australia-uses-claude.md), now established cross-jurisdictionally — workforce composition beats aggregate income within both countries ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).
- **US states are converging on AI adoption.** The cross-state Gini coefficient on per-capita usage fell from **0.37 to 0.32 between August and November 2025**; extrapolating, US-state adoption parity would arrive in **2–5 years** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)). This is the first ingested evidence of **US sub-national convergence** (the [Learning Curves report](economic-index-march-2026-report.md) later confirms it for the Nov 2025 → Feb 2026 window using a different statistic — top-5-state share fell from 30% → 24%).
- **Denmark AUI ≈ 2.1** (the first ingested per-capita data point inside the AUI methodology beyond Australia from the [Australia brief](how-australia-uses-claude.md)).

### Use case (the third primitive)

- **Claude.ai split: 46% work / 19% coursework / 35% personal** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)). This is the same global mix the [India brief](india-brief-economic-index.md) cites (46% / 19.3% / 34.7%) and the [Australia brief](how-australia-uses-claude.md) compares to (Australia 46% / 7% / 47%).
- **Coursework use is highest in the lowest-GDP countries; personal use is highest in the wealthiest** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).
- **API customers are dramatically more work-skewed: 74% work vs. 46% on Claude.ai** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).

### Task concentration

- **Top 10 tasks: 24% of Claude.ai traffic, 32% of API traffic** ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)). This is the **Nov 2025 baseline** that the [March 2026 Learning Curves report](economic-index-march-2026-report.md) compares against (24% Nov → 19% Feb, the diversification trend).
- **"Modifying software to correct errors" is 6% of Claude.ai and 10% of API usage** — the largest single task on both surfaces.
- Computer-and-mathematical tasks: **34% of Claude.ai, 46% of API**.

### Automation vs. augmentation (a partial reversal)

- **November 2025: 52% augmented (collaborative), 45% automated.**
- **August 2025: 47% augmented, 49.1% automated** — the prior September 2025 AEI report's headline, **now ingested separately** at [economic-index-geography](economic-index-geography.md), which also documents the directive-automation surge from 27% (Dec 2024) to 39% (Sep 2025) that this report's Nov 2025 numbers partially reverse.
- **Directive conversations (minimal back-and-forth) fell from 39% to 32%.**
- The report attributes the shift to product changes that make collaboration more practical: file creation, persistent memory, and Skills ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).

This is the **first ingested AEI evidence of a temporal reversal of the prior report's automation trend**, and the first ingested attribution of an interaction-pattern shift to specific product features.

### Task horizons

- **API: 50% success at ~3.5-hour tasks.**
- **Claude.ai: 50% success at ~19-hour tasks.**
- The roughly 5× longer Claude.ai horizon is attributed to multi-turn conversation: iterative feedback enables better long-task performance than single input/output API calls ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).

### Productivity implications (first ingested AEI macro estimate)

- **Baseline labor-productivity growth: ~1.8 pp/yr.**
- **Adjusted for task success rates: 1.0–1.2 pp/yr.**
- **With task complementarity (CES σ = 0.5): 0.6–0.9 pp/yr.**

This is the first ingested AEI **point estimate** for AI's macro-productivity contribution. The earlier [81k-economics](81k-economics.md) survey-side report measured *self-rated* productivity (5.1/7), not a macro growth rate; [Labor market impacts of AI](labor-market-impacts.md) measured *unemployment effects* (no detectable divergence). This report supplies the third leg of the AEI's productivity story: a model-based macro growth-rate estimate ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)).

### Occupational coverage (and a new metric)

- **49% of jobs have AI usage for ≥25% of their tasks.**
- **Effective AI Coverage** — a new combined metric: success-rate-weighted, time-adjusted task coverage — captures **36% average task coverage at ~67% success rate**. Highest-coverage occupations: data-entry keyers, database architects.
- Methodology builds on the [observed exposure](../concepts/observed-exposure.md) machinery from [Massenkoff and McCrory](labor-market-impacts.md), adding a success-rate dimension.

### Skill, deskilling, and complexity–success tradeoff

- **Education gradient.** Claude-covered tasks require **14.4 years of education** (Associate-degree level); all economy tasks average **13.2 years**. Net effect: removing AI-covered tasks would produce **deskilling for most occupations** — Claude is taking a higher-education slice of work than the average task.
- **Occupational examples:** technical writers and travel agents face **deskilling** (lose higher-skill planning tasks, retain routine work); real-estate managers face **upskilling** (lose bookkeeping, retain negotiation).
- **Complexity–success tradeoff.** College-level tasks: **12× speedup, 66% success rate**. High-school-level tasks: **9× speedup, 70% success rate**. Success rates span 45–70% across the complexity range.

The deskilling-vs-upskilling-by-occupation result is a new wiki anchor: a per-occupation, primitives-based prediction of where automation removes the harder vs. easier work, complementing the population-level [observed exposure](../concepts/observed-exposure.md) and [labor-market-impacts](labor-market-impacts.md) results.

## Methods

- **Sample:** 1M Claude.ai conversations (Free / Pro / Max) + 1M first-party API transcripts; period **November 13–20, 2025**; geolocation by IP address (excluding VPNs and hosting services). The same Nov 13–20 2025 sample window is used by the [India brief](india-brief-economic-index.md).
- **Classifier development:** Claude itself runs the per-conversation classifiers via specific prompts; validation against (a) human-coded samples for Claude.ai, (b) synthetic data for API, with and without chain-of-thought. The authors explicitly select **directionally accurate** measures over perfect classification.
- **External validation:** time estimates against measured software-engineering task durations; education estimates against BLS occupational education data (r > 0.92); task-success patterns against METR AI task-horizon benchmarks.
- **Productivity model:** CES production function; task substitution elasticity σ tested at 0.5 as the central case.
- **Privacy:** consistent with Anthropic's privacy and retention policies (Clio-family pipeline).
- Full appendix and dataset: https://huggingface.co/datasets/Anthropic/EconomicIndex.

## Findings (consolidated)

What this report adds to the wiki, beyond what prior AEI sources establish:

| Empirical anchor | This report | Cross-reference |
|---|---|---|
| Top-10 task share, Claude.ai (Nov 2025) | **24%** | Baseline for [Learning Curves](economic-index-march-2026-report.md) (→ 19% Feb 2026) |
| Augmented vs. automated, Nov 2025 | **52% / 45%** | First reversal of August 2025's **47% / 49.1%** automation lead, the baseline measured in [economic-index-geography](economic-index-geography.md) |
| Directive conversations | **39% → 32%** | Attributed to file creation / memory / Skills |
| Cross-country GDP elasticity of usage | **0.7% per 1% GDP/capita** | First ingested global elasticity |
| US state convergence | **Gini 0.37 → 0.32 (Aug → Nov 2025)** | Sub-national convergence; companion to [Learning Curves](economic-index-march-2026-report.md)'s top-5-state finding |
| US workforce-composition coefficient | **0.36% per 1% comp/math share** | Cross-jurisdictional confirmation of [Australia brief](how-australia-uses-claude.md)'s within-country result |
| Use-case (Claude.ai vs. API) | **46/19/35 vs. 74-skewed-work** | First ingested API-vs-Claude.ai split |
| Task horizon (Claude.ai) | **50% at ~19 hours** | API at ~3.5h; multi-turn premium |
| Labor-productivity growth | **1.0–1.2 pp/yr (success-adjusted); 0.6–0.9 pp/yr (with σ=0.5 complementarity)** | First ingested AEI macro estimate |
| Effective AI Coverage | **36% avg, 67% success rate** | New metric layered on [observed exposure](../concepts/observed-exposure.md) |
| Education gradient | **14.4 yr Claude vs. 13.2 yr economy** | First ingested deskilling-by-occupation evidence |

## Open questions / limitations

The authors are explicit about what the primitives do not yet do ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md)):

- **Individual primitives "deviate somewhat from human ratings."** They are validated as directional; per-conversation point estimates carry classifier noise.
- **API data is single input/output**, not full conversations — collapses one of the dimensions (autonomy across turns) the Claude.ai data captures.
- **Selection bias:** users choose tasks they expect to succeed on, so the success rates are upper bounds on capability.
- **Education-level estimates** rely on embedding-trained Ridge regression — sensitive to embedding quality.
- **Convergence estimates** are based on a 3-month window (Aug → Nov 2025) — extrapolated 2–5 year US-state convergence carries large uncertainty.
- Whether primitives **causally drive** adoption or are proxies for unmeasured factors (income, occupation, infrastructure) is unresolved.
- How **task complementarity** actually constrains productivity gains — i.e., the right CES σ — is unknown; 0.5 is a defensible central value, not an estimated one.
- Whether deskilling effects translate into **employment / wage impacts** is unresolved (and is the question [Labor market impacts of AI](labor-market-impacts.md) addresses on the unemployment side, with negative results so far).

## Connections

- **First report on the Nov 2025 sample.** The same Nov 13–20, 2025 1M-conversation Claude.ai sample is used by the [India Country Brief](india-brief-economic-index.md) (Feb 2026, geographic slice on India = 58,098 of those conversations). Together they triangulate the same baseline from two angles: this report on global / US-state breakdowns and primitives, the India brief on a single large-country profile.
- **Baseline for the March 2026 Learning Curves report.** The [Learning Curves report](economic-index-march-2026-report.md) takes a **Feb 2026** 1M-conversation sample and explicitly compares it back to the Nov 2025 baseline this report establishes — top-10 task share **24% → 19%**, personal use **35% → 42%**, average task value **$49.30 → $47.90**. The Nov 2025 numbers in the Learning Curves report are this report's empirical inputs.
- **First numerical AUI value beyond Australia.** [Anthropic AI Usage Index](../concepts/anthropic-ai-usage-index.md) was introduced in the [Australia brief](how-australia-uses-claude.md) with Australia at AUI ≈ 4.1; this report supplies **Denmark AUI ≈ 2.1** as the second ingested numerical anchor.
- **Cross-jurisdictional confirmation of workforce-composition-over-aggregate-income.** The [Australia brief](how-australia-uses-claude.md) showed within-country adoption tracks workforce composition rather than aggregate state income (NSW/VIC carry, high-GSP WA/NT lag). This report establishes the same pattern in US states (each 1% increase in computer-and-mathematical share → 0.36% higher per-capita usage), promoting the finding from a single-country observation to a cross-jurisdictional regularity.
- **Ties together the AEI productivity literature.** [81k-economics](81k-economics.md) reported subjective productivity (5.1/7); [Labor market impacts of AI](labor-market-impacts.md) reported objective unemployment (no divergence). This report supplies the **success-rate-adjusted third leg**: a model-based macro labor-productivity-growth point estimate (1.0–1.2 pp/yr success-adjusted; 0.6–0.9 pp/yr under task-complementarity constraints) — explicitly adjusting downward from the **earlier unadjusted 1.8 pp/yr / 1.08 pp/yr TFP** estimate in the Tamkin–McCrory predecessor [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md) (2025-11-25). Co-authors Tamkin and McCrory carry over from the predecessor; the macro story is McCrory's three-paper arc: conversation-derived productivity (Nov 2025) → success-adjusted primitives macro (this report) → objective labor-market test ([Massenkoff and McCrory](labor-market-impacts.md), 2026-03-05).
- **Builds on observed exposure.** The new **Effective AI Coverage** metric (success-rate-weighted, time-adjusted task coverage) is a direct successor to [observed exposure](../concepts/observed-exposure.md) from [Massenkoff and McCrory](labor-market-impacts.md), adding the success-rate dimension that the primitives now make available per conversation.
- **Augmentation reversal.** The 48% → 52% augmented shift between August and November 2025 is the first ingested AEI evidence of a temporal reversal in the automation/augmentation balance; [Learning Curves](economic-index-march-2026-report.md) does not break out this metric on the Feb 2026 sample, so this is the most recent ingested data point on the augmentation question.
- **Companion task entry.** `tasks.md` lists a separate `economic-index-primitives` URL for January 15, 2026 also titled "Economic primitives." The page itself is titled "Economic primitives" (matching the second task entry); this wiki page uses the title from `tasks.md` for *this* URL. The companion URL was ingested on 2026-05-10 as a slug-canonical alias at [`sources/economic-index-primitives.md`](economic-index-primitives.md), which defers to this page for all content.
