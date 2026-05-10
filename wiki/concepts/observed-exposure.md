---
type: concept
title: Observed exposure
slug: observed-exposure
created: 2026-05-10
updated: 2026-05-10
sources: [labor-market-impacts, 81k-economics, anthropic-economic-index-january-2026-report, estimating-productivity-gains]
tags: [economic-research, metric, labor-market]
---

# Observed exposure

A worker- and occupation-level metric: **the share of a job's tasks for which [Claude](../entities/claude.md) is actually used**, weighted by theoretical capability, work-related usage frequency, automation/augmentation pattern, and task share within the occupation. Distinct from prior "AI exposure" measures, which estimated *potential* exposure from job-description text alone; observed exposure grounds the measure in real Claude.ai usage data ([labor-market-impacts](../sources/labor-market-impacts.md)).

## What we know

### Definitional source

- **Defined in Massenkoff and McCrory (2026), [Labor market impacts of AI: A new measure and early evidence](../sources/labor-market-impacts.md).** The paper combines three data sources: O*NET task inventories for ~800 US occupations, Claude.ai usage data from the [Anthropic Economic Index](../entities/anthropic-economic-index.md), and Eloundou et al. (2023) theoretical capability scores (the β metric) ([labor-market-impacts](../sources/labor-market-impacts.md)).
- **Adopted by the AEI Survey 81k-economics analysis.** [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) uses observed exposure as the primary independent variable for cross-cuts of survey data ([81k-economics](../sources/81k-economics.md)).

### Empirical anchors from the defining paper

- **Theoretical-vs-observed gap is large.** Computer & Math: theoretical exposure 94%, observed 33%. ~30% of workers have *zero* coverage in the Claude.ai sample (cooks, mechanics, lifeguards, bartenders) ([labor-market-impacts](../sources/labor-market-impacts.md)).
- **Usage concentrates where theory predicts.** 97% of work-related Claude usage is in tasks with β ≥ 0.5; only 3% in β = 0 tasks; 68% in β = 1 tasks ([labor-market-impacts](../sources/labor-market-impacts.md)).
- **Top-line occupations.** Computer Programmers 75%; Data Entry Keyers 67%; Customer Service Representatives high.
- **Tracks BLS projections in a way theoretical β alone does not.** A +10pp increase in observed exposure corresponds to a −0.6pp change in BLS-projected 2024–2034 employment growth ([labor-market-impacts](../sources/labor-market-impacts.md)).
- **Demographic profile of high-exposure occupations (Aug–Oct 2022, pre-ChatGPT).** +16pp female; +11pp white; ~2× Asian share; +47% mean earnings; graduate-degree share 17.4% vs. 4.5% ([labor-market-impacts](../sources/labor-market-impacts.md)).

### Subjective–objective relationships

- **Behaves linearly with subjective displacement concern.** In the 80,508-respondent AEI Survey analysis, each +10 percentage-point increase in observed exposure corresponds to a **+1.3 percentage-point** increase in perceived job threat. Top-quartile exposure occupations express displacement worry roughly **3× more often** than bottom-quartile occupations ([81k-economics](../sources/81k-economics.md)).
- **Co-varies with reported productivity gains.** High-exposure occupations (software developers, management, computer/math) also report the largest self-rated productivity improvements; low-exposure occupations (legal, scientific) report the mildest gains ([81k-economics](../sources/81k-economics.md)).
- **No corresponding objective-unemployment signal yet.** Difference-in-differences on CPS unemployment 2016–2026 shows the high- vs. low-exposure unemployment gap is statistically indistinguishable from zero post-ChatGPT; tentative ~14% relative reduction in job-finding rates for workers aged 22–25 in exposed occupations ("barely statistically significant") ([labor-market-impacts](../sources/labor-market-impacts.md)). The subjective concern in the survey precedes (and may diverge from) the objective signal in CPS.

### Same-author predecessor: the Tamkin–McCrory conversation-derived productivity estimate

Co-author Peter McCrory's earlier conversation-derived macro work — [Tamkin and McCrory (2025-11-25)](../sources/estimating-productivity-gains.md) — is the chronological predecessor that the observed-exposure metric is paired against. That paper aggregates per-task Claude time-savings estimates over a 100,000-conversation Claude.ai sample to a central macro number of **1.8 pp/yr US labor-productivity growth** (≈1.08 pp/yr TFP) under Hulten's theorem; software developers contribute 19% of the estimated total. The Massenkoff and McCrory observed-exposure paper inherits the **Claude.ai-usage × O*NET task taxonomy** combination from this predecessor and supplies the *objective unemployment-divergence test* the conversation-derived productivity paper structurally cannot run. Subjective–objective gap — large self-report and conversation-derived productivity gains, no detectable post-ChatGPT unemployment divergence — is shared between them ([estimating-productivity-gains](../sources/estimating-productivity-gains.md), [labor-market-impacts](../sources/labor-market-impacts.md)).

### Successor metric: Effective AI Coverage

The January 2026 AEI report introduces **Effective AI Coverage** as a refinement: success-rate-weighted, time-adjusted task coverage. Headline value: **36% average task coverage at ~67% success rate**, with data-entry keyers and database architects showing the highest effective coverage. The construction is recognizably the same — Claude.ai usage × occupational task structure — with the success dimension that the January 2026 report's [economic primitives](economic-primitives.md) make available per conversation. Observed exposure remains the metric used by [Massenkoff and McCrory](../sources/labor-market-impacts.md) and [81k-economics](../sources/81k-economics.md); Effective AI Coverage is its primitives-era successor inside the conversation-derived stream ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

### Limitations

- Single-platform usage data; observed exposure is currently built only from Claude.ai conversations.
- Underlying theoretical capability scores are from early-2023 LLMs; current models exceed them.
- Threshold at which exposure causes labor-market harm is not yet identified — the paper's top-quartile cut is exploratory ([labor-market-impacts](../sources/labor-market-impacts.md)).

## Sources

- [Labor market impacts of AI: A new measure and early evidence](../sources/labor-market-impacts.md) — defining source for the metric.
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) — first downstream application.
- [Anthropic Economic Index: New building blocks for understanding AI use](../sources/anthropic-economic-index-january-2026-report.md) — introduces **Effective AI Coverage** as a primitives-era successor metric.
- [Estimating AI productivity gains from Claude conversations](../sources/estimating-productivity-gains.md) — same-author predecessor (McCrory) on conversation-derived macro productivity; supplies the per-task time-savings layer the observed-exposure paper does not measure.

## Related

- Topic: [Economic Research](../topics/economic-research.md)
- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Anthropic Interviewer](../entities/anthropic-interviewer.md)
- Concept: [Economic primitives](economic-primitives.md) — six per-conversation classifier-derived measures whose **success** primitive underwrites Effective AI Coverage.
