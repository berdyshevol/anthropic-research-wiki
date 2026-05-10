---
type: source
title: "Labor market impacts of AI: A new measure and early evidence"
slug: labor-market-impacts
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/labor-market-impacts
published: 2026-03-05
category: Economic Research
authors: Maxim Massenkoff, Peter McCrory
sources: [labor-market-impacts, estimating-productivity-gains]
tags: [economic-research, anthropic-economic-index, observed-exposure, labor-market]
---

# Labor market impacts of AI: A new measure and early evidence

## TL;DR

Massenkoff and McCrory introduce **[observed exposure](../concepts/observed-exposure.md)**: a task-level measure of AI exposure that combines theoretical LLM capability (Eloundou et al.'s β) with real-world [Claude](../entities/claude.md) usage data drawn from the [Anthropic Economic Index](../entities/anthropic-economic-index.md). The combined metric tracks BLS occupational growth projections in a way that theoretical capability alone does not. Early empirical evidence (CPS difference-in-differences, late 2022 → early 2026) shows **no significant divergence in unemployment** between high- and low-exposure workers, but a tentative **~14% relative reduction in job-finding rates for workers aged 22–25** in highly exposed occupations ([labor-market-impacts](labor-market-impacts.md)).

## Key claims

- **Observed exposure is a sharper measure than theoretical capability.** Adding actual usage data to Eloundou et al.'s β capability score predicts BLS occupational growth in a way the capability score alone does not — a +10pp increase in observed exposure corresponds to a −0.6pp change in BLS-projected 2024–2034 employment growth ([labor-market-impacts](labor-market-impacts.md)).
- **Adoption is far below theoretical potential.** Theoretical exposure for Computer & Math is 94%, observed exposure 33%; ~30% of workers have *zero* coverage in the Claude.ai sample (cooks, mechanics, lifeguards, bartenders) ([labor-market-impacts](labor-market-impacts.md)).
- **Usage concentrates where theory predicts.** 97% of work-related Claude usage is in tasks with β ≥ 0.5 capability; only 3% in β = 0 tasks; 68% in β = 1 tasks — confirming that observed and theoretical exposure measure related but non-identical phenomena ([labor-market-impacts](labor-market-impacts.md)).
- **Exposed workers are demographically distinctive.** Pre-ChatGPT (Aug–Oct 2022) exposed-vs-unexposed: +16pp female, +11pp white, ~2× Asian share, +47% mean earnings, graduate-degree share 17.4% vs. 4.5% ([labor-market-impacts](labor-market-impacts.md)).
- **No systematic unemployment divergence post-ChatGPT.** Difference-in-differences on CPS unemployment shows the high-exposure vs. low-exposure gap is statistically indistinguishable from zero since November 2022; framework can detect ~1pp differential ("merely a ballpark estimate") ([labor-market-impacts](labor-market-impacts.md)).
- **Tentative young-worker hiring slowdown.** Job-finding rates for workers aged 22–25 in high-exposure occupations fell ~0.5pp absolute (~14% relative) post-ChatGPT, "barely statistically significant"; multiple alternative explanations (workers staying put, pursuing education, survey error) remain on the table ([labor-market-impacts](labor-market-impacts.md)).

## Methods / setup

### Three data sources
- **O*NET database.** Task inventories for ~800 US occupations.
- **Anthropic Economic Index.** Real-world Claude.ai usage patterns by task; the same Claude.ai data feeding the conversation-derived AEI stream ([anthropic-economic-index](../entities/anthropic-economic-index.md)).
- **Eloundou et al. (2023).** Theoretical LLM capability scores per task (β metric).

### The observed-exposure construct

Tasks are weighted by:
1. Theoretical feasibility (β).
2. Work-related usage frequency in the Claude.ai sample.
3. Whether observed usage is automation- or augmentation-shaped.
4. Task share within the occupation.

The result is a per-occupation percentage: the share of an occupation's tasks for which Claude is actually used. The **same metric** is the primary independent variable in the AEI Survey 81k-economics analysis ([81k-economics](81k-economics.md)).

### Empirical analysis

Difference-in-differences on Current Population Survey microdata, 2016–2026. Comparison: workers in top-quartile observed-exposure occupations vs. workers in bottom-quartile. Outcomes: unemployment rates, job-finding rates. Treatment: ChatGPT release (November 2022).

## Findings

### Observed exposure tracks BLS projections; theoretical exposure does not

- **+10pp observed exposure → −0.6pp BLS-projected 2024–2034 growth.**
- The BLS-correlation result **does not appear** when using theoretical capability scores alone — the additive value of observed exposure is in the regression's residual structure, not its mean.
- Sample top-line numbers: Computer Programmers 75% observed exposure; Data Entry Keyers 67%; Customer Service Representatives high.

### Theoretical-vs-observed gap

| Group | Theoretical | Observed |
|---|---|---|
| Computer & Math occupations | 94% | 33% |
| Office & Admin occupations | 90% | (lower; not specified) |
| Workers with zero coverage | — | ~30% |

### Demographics of exposed workers (pre-ChatGPT, Aug–Oct 2022)

- **Female:** +16pp vs. unexposed
- **White:** +11pp vs. unexposed
- **Asian:** ~2× proportion
- **Mean earnings:** +47%
- **Graduate degree:** 17.4% vs. 4.5%

### Employment outcomes (post-ChatGPT, Nov 2022 → early 2026)

- **Unemployment-rate gap:** statistically indistinguishable from zero between high-exposure and low-exposure groups.
- **Detectable differential:** ~1pp ("ballpark estimate"; subject to revision as data accumulates).
- **Young workers (22–25) in exposed occupations:** ~0.5pp absolute, ~14% relative drop in job-finding rate post-ChatGPT, "barely statistically significant."

## Open questions / limitations

1. **Threshold for displacement risk is unclear.** Top-quartile is exploratory; the actual threshold (if any) at which AI exposure causes labor-market harm is unidentified.
2. **Single-platform usage data.** Observed exposure is built only from Claude.ai conversations; other AI platforms may have different task mixes and would shift the metric.
3. **Capability scores are dated.** Eloundou et al.'s β is from early-2023 LLMs; current models exceed those capabilities, which could underweight tasks newly within frontier reach.
4. **Young-worker channel is fragile.** Job transitions of 22–25-year-olds are noisy in CPS; alternatives (staying in current job, pursuing education, survey error) are not ruled out.
5. **Time horizon is short.** The window since Nov 2022 may be too short for gradual displacement to register.
6. **Framework does not capture every channel.** Authors explicitly disclaim full coverage — wage compression, hours adjustments, job redesign, and within-firm reallocation are not in this measurement.
7. **The framework assumes impacts manifest first in highest-exposure groups.** Under some economic models that assumption fails (e.g., if AI pulls down wages economy-wide before any reallocation, or if capacity-creation effects dominate).

## Connections

- **Definitional source for [observed exposure](../concepts/observed-exposure.md).** This paper *defines* the metric the [What 81,000 people told us about the economics of AI](81k-economics.md) report later adopts as the primary independent variable for cross-cuts of survey data. The 81k-economics page previously flagged this paper as "still pending ingest" ([81k-economics](81k-economics.md)) — that pending reference is now resolved.
- **Uses Anthropic Economic Index data.** The Claude.ai task-usage component is drawn from the same conversation-derived measurement stream described in [How Australia Uses Claude](how-australia-uses-claude.md) and [Anthropic Economic Index report: Learning curves](economic-index-march-2026-report.md) — the underlying data plumbing is shared, but this paper's contribution is the *occupational projection layer* on top of it.
- **Subjective vs. objective gap.** [81k-economics](81k-economics.md) reports ~20% of survey respondents express displacement *concern*, with concern rising sharply with exposure (~3× top vs. bottom quartile). The labor-market-impacts paper finds **no objective unemployment divergence** over the same window — a head-line subjective/objective gap that future AEI work will need to reconcile (and that this paper itself flags as the right reading: subjective concern can lead, lag, or diverge from objective outcomes).
- **Methodological lineage.** Cites the offshorability literature (Blinder 2009), industrial-robot adoption studies (Graetz & Michaels 2018; Acemoglu & Restrepo 2020), and the China trade shock framework (Autor et al. 2013) — positions itself as the AI-era counterpart with the methodological twist of bringing actual usage data into the exposure measure.
- **Same-author conversation-derived predecessor.** [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md) (Tamkin and McCrory, 2025-11-25) is co-author McCrory's earlier conversation-derived macro work on the same Claude.ai data plumbing: per-task time-savings estimates aggregated under Hulten's theorem to a central case of **1.8 pp/yr labor-productivity growth** (≈1.08 pp/yr TFP), software developers contributing 19% of the total. The two papers share the Claude.ai-usage × O*NET coupling but answer complementary questions: the predecessor estimates *how productive AI is on the work it does*; this paper estimates *how those gains map onto unemployment risk*. The conversation-derived 81% per-task time-savings median sits in apparent tension with the no-detectable-unemployment-divergence CPS finding and is part of the AEI's recurring subjective-and-conversation-side-vs.-objective gap.
- **Relevant pillar at TAI.** Sits squarely within The Anthropic Institute's **Economic Diffusion** pillar ([anthropic-institute-agenda](anthropic-institute-agenda.md)).
