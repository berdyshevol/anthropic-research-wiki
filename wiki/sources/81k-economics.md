---
type: source
title: "What 81,000 people told us about the economics of AI"
slug: 81k-economics
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/81k-economics
published: 2026-04-22
category: Economic Research
authors: Maxim Massenkoff (lead), Saffron Huang, Zoe Hitzig, Eva Lyubich, Keir Bradwell, Rebecca Hiscott, Hanah Ho, Kim Withee, Grace Yun, AJ Alt, Thomas Millar, Chelsea Larsson, Jane Leibrock, Matt Gallivan, Theodore Sumers, Peter McCrory, Deep Ganguli, Jack Clark
sources: [81k-economics, estimating-productivity-gains]
tags: [economic-research, anthropic-economic-index, anthropic-interviewer, productivity, displacement, observed-exposure]
---

# What 81,000 people told us about the economics of AI

## TL;DR

The first published analysis of [Anthropic Economic Index](../entities/anthropic-economic-index.md) Survey data — 80,508 [Claude](../entities/claude.md) personal-account users surveyed via [Anthropic Interviewer](../entities/anthropic-interviewer.md) in December 2025. Workers who use Claude for a higher share of their job tasks ("[observed exposure](../concepts/observed-exposure.md)") report higher productivity gains *and* higher anxiety about being economically displaced; the two correlations co-exist within the same population. Mean self-rated productivity is 5.1 on a 1–7 scale ("substantially more productive"), but ~20% of respondents express displacement concern, with early-career workers and high-exposure occupations expressing the most concern ([81k-economics](81k-economics.md)).

## Key claims

- **Productivity self-reports are strongly positive overall.** Mean rating 5.1/7; only 3% report negative or neutral impacts; 42% gave unclear indications ([81k-economics](81k-economics.md)).
- **Displacement concern is a meaningful minority.** ~20% of respondents express concern about economic displacement; the authors flag that this share is "a strong signal in itself" given the methodological constraints below ([81k-economics](81k-economics.md)).
- **Exposure correlates with both productivity and threat perception.** For every 10 percentage-point increase in [observed exposure](../concepts/observed-exposure.md) (% of job tasks for which Claude is used), perceived job threat increases by 1.3pp; the top exposure quartile expresses displacement concern roughly **3× more often** than the bottom quartile ([81k-economics](81k-economics.md)).
- **U-shaped relationship between speedup and job threat.** Workers reporting *slowdowns* from AI (often creative professionals) feared both personal friction and field-wide displacement; among the rest, threat perception rose monotonically with speedup ([81k-economics](81k-economics.md)).
- **Career-stage gradient.** Early-career workers had substantially higher displacement concerns than senior professionals, and only **60%** of early-career workers reported personal benefits, vs. **80%** for senior professionals ([81k-economics](81k-economics.md)).
- **Occupational gradient on productivity.** Largest reported gains: software developers (high-income) and management; computer/math second. Mildest gains: legal and scientific professionals. Lowest-paid workers also reported significant gains, sometimes enabling side businesses ([81k-economics](81k-economics.md)).
- **Productivity is mostly *scope expansion*, not just *speed*.** 48% of users mentioning productivity effects cited new capabilities ("scope expansion"); 40% cited speed; quality and cost were less commonly mentioned ([81k-economics](81k-economics.md)).
- **Benefits accrue mostly to the worker.** Most respondents indicated they personally captured the benefits; 10% (of those naming recipients) cited employers/clients demanding more output; smaller shares mentioned AI companies or net-negative outcomes ([81k-economics](81k-economics.md)).

## Methods / setup

- **Sample.** 81,000 [Claude](../entities/claude.md).ai personal-account users surveyed in December 2025; 80,508 ultimately analyzed ([81k-economics](81k-economics.md)). The sampling, recruitment channel, and instrument follow the [Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) protocol (random sampling, accounts ≥2 weeks old, banners on claude.ai/Cowork/email, administered via [Anthropic Interviewer](../entities/anthropic-interviewer.md)).
- **Question format.** Open-ended free-text responses. Claude-powered classifiers inferred occupation, career stage, and sentiment from those responses ([81k-economics](81k-economics.md)).
- **Quantitative scales.** Productivity rated 1 (less productive) → 7 (transformatively productive); speedup measured on a similar scale ([81k-economics](81k-economics.md)).
- **Exposure construct.** [Observed exposure](../concepts/observed-exposure.md) — the % of a respondent's job tasks for which Claude is used — is derived from Massenkoff and McCrory (2026), the [labor-market-impacts](labor-market-impacts.md) paper that defines the metric ([81k-economics](81k-economics.md)).

## Findings

### Productivity — magnitude and shape

- Mean self-rated productivity gain: **5.1 / 7** ([81k-economics](81k-economics.md)).
- Only **3%** of respondents reported negative or neutral effects ([81k-economics](81k-economics.md)).
- The distribution is skewed positive but ~42% of responses gave unclear indications, which the authors note as a measurement limit (open-ended → only what respondents spontaneously mentioned).

### Productivity — by occupation and income

- **Software developers** (high-income occupation) reported the largest productivity gains.
- **Management** occupations reported the highest productivity improvements; **computer/math** second.
- **Legal and scientific** professionals reported the mildest improvements.
- **Lowest-paid workers** also reported significant gains — sometimes enabling them to start side businesses ([81k-economics](81k-economics.md)).

### Productivity — type of gain

- **Scope expansion (new capabilities):** 48% of users mentioning productivity effects.
- **Speed improvements:** 40%.
- **Quality and cost reductions:** less commonly cited ([81k-economics](81k-economics.md)).

### Displacement concern

- About **one-fifth of respondents** expressed concern about economic displacement ([81k-economics](81k-economics.md)).
- Workers in higher-[observed-exposure](../concepts/observed-exposure.md) roles showed greater displacement anxiety: each +10pp exposure → +1.3pp perceived job threat.
- Top exposure quartile: displacement worry **3× more often** than bottom quartile.
- **Early-career workers** had substantially higher concerns than senior professionals.

### Speedup and job threat — U-shape

- **Slowdown reporters** (often creative professionals — fine artists, writers) feared both personal friction and field-wide displacement.
- Among the rest, perceived job threat **increased consistently with speedup**.
- The combined shape across the speedup axis is U-shaped ([81k-economics](81k-economics.md)).

### Distribution of benefits

- Majority indicated benefits accrued **to themselves**.
- Among respondents who named recipients, **10%** cited employers/clients demanding increased output.
- **60% vs. 80%** — early-career workers reporting personal benefits vs. senior professionals.
- Smaller shares mentioned benefits to AI companies or net-negative outcomes ([81k-economics](81k-economics.md)).

### Occupations cited

The article calls out specific occupations across the spectrum: software engineers, elementary school teachers, market researchers, lawyers, fine artists, writers, customer service representatives, delivery drivers, landscapers, accountants, social media managers ([81k-economics](81k-economics.md)).

## Open questions / limitations

1. **Selection bias.** Voluntary survey of Claude.ai personal-account users; the population is plausibly skewed toward perceiving benefits ([81k-economics](81k-economics.md)).
2. **Inference uncertainty.** Occupation, career stage, and sentiment are inferred by Claude-powered classifiers from contextual clues, not directly asked ([81k-economics](81k-economics.md)).
3. **Open-ended format under-counts.** Responses measure only what respondents spontaneously mentioned; absence is not negation ([81k-economics](81k-economics.md)).
4. **Personal-account-only.** Enterprise users likely show different distribution patterns and are not in this sample ([81k-economics](81k-economics.md)).
5. **Magnitude of displacement signal is large despite the above.** The authors flag the displacement-concern share as "a strong signal in itself" given the constraints above ([81k-economics](81k-economics.md)).

## Connections

- **Companion to the AEI Survey announcement.** [Announcing the Anthropic Economic Index Survey](economic-index-survey-announcement.md) (same publication date, 2026-04-22) introduces the methodology; this source publishes the first analysis using December 2025 data collected through that instrument.
- **Builds on Massenkoff and McCrory (2026).** The [observed exposure](../concepts/observed-exposure.md) metric is taken from [Labor market impacts of AI: A new measure and early evidence](labor-market-impacts.md) (2026-03-05). That paper supplies the **objective** counterpart to this survey: difference-in-differences on CPS unemployment shows no detectable post-ChatGPT divergence between high- and low-exposure groups, even as ~20% of survey respondents here express subjective displacement concern.
- **Reinforces the AEI Survey's stated rationale.** The companion announcement argued that lagging quantitative indicators are insufficient; this source operationalizes that claim by surfacing a **20% displacement-concern share** that would not appear in employment-rate or wage-trend data.
- **Subjective–objective gap parallels Project Deal.** [Project Deal](project-deal.md) found a perception gap in the *opposite* direction (Haiku-represented users did *not* perceive an objective disadvantage); here, the perception of displacement risk varies sharply with exposure even when productivity self-reports are uniformly positive. Both sources support a topic-level theme that worker subjective reports diverge from underlying capability/outcome distributions.
- **Companion stats from another channel.** The same authors point forward to the [Anthropic Economic Index report: Learning curves](economic-index-march-2026-report.md) (2026-03-24) and to [How Australia Uses Claude](how-australia-uses-claude.md) (2026-03-31) for additional country- and time-resolved cuts of AEI data — both ingested.
- **Conversation-derived productivity-side counterpart.** [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md) (Tamkin and McCrory, 2025-11-25) is the conversation-side anchor for this paper's productivity dimension: median per-task time savings 81%, central macro 1.8 pp/yr labor-productivity growth (≈1.08 pp/yr TFP) — two orders of magnitude larger than would map onto the no-objective-unemployment-divergence finding from [labor-market-impacts](labor-market-impacts.md). Co-author McCrory carries across all three. Together the trio set up the AEI's recurring **survey self-report ≈ conversation-derived large gain ≠ objective unemployment signal** triangle.
