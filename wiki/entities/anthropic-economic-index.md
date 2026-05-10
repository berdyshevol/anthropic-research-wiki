---
type: entity
title: Anthropic Economic Index
slug: anthropic-economic-index
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-survey-announcement, anthropic-institute-agenda, 81k-economics, how-australia-uses-claude, economic-index-march-2026-report, labor-market-impacts, india-brief-economic-index]
tags: [program, economic-research, anthropic]
---

# Anthropic Economic Index

A recurring measurement program (abbreviated **AEI**) run by Anthropic's Economic Research team that aims to track AI's effects on work and the economy. As of 2026-05, the AEI is the flagship measurement initiative inside [The Anthropic Institute](the-anthropic-institute.md)'s **Economic Diffusion** pillar ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## What we know

### Components

The AEI program runs **two complementary measurement streams**:

1. **Anthropic Economic Index Survey.** A monthly first-hand survey of randomly selected [Claude](claude.md) users (accounts ≥ two weeks old), recruited via banners on [claude.ai](claude.md), the Cowork desktop app, and email; administered via [Anthropic Interviewer](anthropic-interviewer.md). Question domains: current work changes and task reassignment, observed productivity gains, hiring/role shifts, future expectations, desired economic transitions ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). Launched 2026-04-22.

2. **Conversation-derived reports from Claude.ai conversation samples.** Sampled Claude.ai conversations classified by O*NET task taxonomy and request-cluster categories. Three ingested examples:
   - [How Australia Uses Claude](../sources/how-australia-uses-claude.md) (2026-03-31) — geographic slice built on the **Feb 2026 1M-conversation sample**; introduces the headline cross-country metric, the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md): per-capita Claude.ai usage relative to working-age population.
   - [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md) (2026-03-24) — temporal and user-attribute slice of the **same Feb 2026 1M-conversation sample**; introduces the [learning-curves](../concepts/learning-curves.md) tenure-success correlation, model-selection-by-task evidence (Opus +4pp coding / −7pp tutoring), and a Nov 2025 → Feb 2026 diversification trend (top-10 tasks 24% → 19% of traffic; personal use 35% → 42%).
   - [India Country Brief](../sources/india-brief-economic-index.md) (2026-02-16) — second ingested AEI country brief, but built on a **separate, earlier ~1M-conversation sample** (Nov 13–20, 2025; India = 58,098 conversations). India's 5.8% global Claude.ai share + 101st-of-116 per-capita rank is the wiki's first ingested empirical anchor for the **large-country, low-per-capita-rank, geographically-clustered** adoption profile — complementing the small-country-high-AUI Australia profile.

> Background (not from sources): Earlier AEI reports going back to February 2025 (still in `tasks.md`, not yet ingested) appear to rely on conversation-derived measurements similar to these two reports. The April 2026 survey announcement is the first ingested source describing the survey-based methodology, and the March 2026 reports are the first ingested sources describing the conversation-derived methodology.

### Published findings

- **First survey-based analysis: 80,508 respondents (Dec 2025).** [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) reports mean self-rated productivity of 5.1/7 with only 3% reporting negative or neutral effects, alongside ~20% of respondents expressing displacement concern. Concern correlates with [observed exposure](../concepts/observed-exposure.md) (% of job tasks using Claude): each +10pp in exposure → +1.3pp in perceived job threat; the relationship between speedup and perceived threat is U-shaped ([81k-economics](../sources/81k-economics.md)).
- **First ingested country brief: Australia.** [How Australia Uses Claude](../sources/how-australia-uses-claude.md) (Feb 2026 sample, 1M conversations) reports Australia at **AUI ≈ 4.1** — 7th globally and roughly 4× per-capita adoption — with a use-case mix typical of wealthy English-speaking economies (46% work / 7% coursework / 47% personal). Within Australia, NSW and Victoria carry adoption (AUI ~1.19–1.20) and high-GSP WA/NT lag — workforce composition, not aggregate state income, explains the dispersion. Coding share is 13.5% vs. 16.8% globally; Australia compensates with management/administrative work where Anglosphere peers compensate with educational tasks ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Second ingested country brief: India.** [India Country Brief](../sources/india-brief-economic-index.md) (Nov 13–20 2025 sample, ~1M conversations globally; India = 58,098) reports India at **5.8% of global Claude.ai use (2nd, behind US) but 101st of 116 countries on per-capita adoption** — an absolute-vs-per-capita inversion that the brief reads as concentrated-not-broad adoption. Adoption clusters in IT-sector states (Maharashtra 15.5%, Tamil Nadu 13.2%, Karnataka 12.7%, Delhi 10.5% — together >50% of India traffic) and in software-related tasks (**45.2% of India's classified usage — the highest country share globally**, ahead of Vietnam at 42.1%). Use-case mix is work-skewed (51.3% work / 20.9% coursework / 27.8% personal vs. 46% / 19.3% / 34.7% globally), AI autonomy is higher (3.60/5 vs. 3.38), the productivity multiplier is higher (15× vs. 12×), and India ranks in the **global top 10% on AI-response sophistication**. Authors flag "per-capita AI adoption is strongly correlated with per-capita income" as the structural barrier to broader adoption beyond IT hubs ([india-brief-economic-index](../sources/india-brief-economic-index.md)).
- **First ingested objective-outcome paper: Labor market impacts of AI.** [Massenkoff and McCrory (2026)](../sources/labor-market-impacts.md) defines the [observed exposure](../concepts/observed-exposure.md) metric (the same metric the 81k-economics report later adopts as its primary independent variable) by combining Claude.ai task-usage data from the AEI with O*NET task inventories and Eloundou et al. (2023) theoretical capability scores. The paper's empirical contribution is the first **objective** labor-market read: difference-in-differences on CPS unemployment 2016–2026 shows the high- vs. low-exposure unemployment gap is statistically indistinguishable from zero post-ChatGPT (~1pp ballpark detectability), but observed exposure tracks BLS-projected occupational growth in a way Eloundou et al.'s theoretical β does not (+10pp observed → −0.6pp BLS-projected 2024–2034 growth). Tentative young-worker channel: workers aged 22–25 in high-exposure occupations show ~14% relative drop in job-finding rate post-ChatGPT, "barely statistically significant." This pairs with the 81k-economics survey-side finding (~20% express displacement concern, +10pp exposure → +1.3pp perceived job threat) to expose a **subjective–objective gap** the AEI is now positioned to track over time ([labor-market-impacts](../sources/labor-market-impacts.md)).
- **First ingested temporal/user-attribute report: Learning curves.** [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md) (same Feb 2026 1M-conversation sample) documents three new findings on the same data the Australia brief geocoded: (i) **diversification** — top-10 tasks fell from 24% (Nov 2025) → 19% (Feb 2026) of Claude.ai traffic; personal use rose from 35% → 42%; average task value fell from $49.30 → $47.90 hourly-wage equivalent; (ii) **model selection by task** — Opus is used 4pp more than average for coding and 7pp less than average for tutoring on Claude.ai; (iii) **[learning-curves](../concepts/learning-curves.md) tenure–success correlation** — users with ≥6 months of tenure show a 10pp higher conversation success rate, surviving fixed-effect controls for specific tasks and country, which the authors interpret as learning-by-doing (caveated by selection, survivorship, and cohort confounds the panel cannot yet separate). Geography: per-person usage in the top five US states fell from 30% → 24% (US convergence); top-20-country share rose 45% → 48% (slight cross-country concentration). Skill-biased technological change is flagged as a forward-looking distributional concern ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).

### Stated rationale

- Traditional metrics like employment rates and wage trends "track what has already happened, often with meaningful delay" and are insufficient for forecasting an ongoing AI transition; first-hand accounts can "surface change before it shows up in aggregate labor market data" ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).
- Monthly cadence with rotating samples is meant to track how worker views shift as AI capabilities evolve ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).
- The [81k-economics](../sources/81k-economics.md) analysis operationalizes this rationale: the 20% displacement-concern share would not be visible in aggregate employment-rate or wage-trend data and is described by the authors as "a strong signal in itself" given voluntary, personal-account-only sampling ([81k-economics](../sources/81k-economics.md)).

### Institutional placement

- Named in [The Anthropic Institute](the-anthropic-institute.md)'s published agenda as the headline tool for the Economic Diffusion pillar ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## Sources

- [Announcing the Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md)
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md)
- [How Australia Uses Claude: Findings from the Anthropic Economic Index](../sources/how-australia-uses-claude.md)
- [India Country Brief: The Anthropic Economic Index](../sources/india-brief-economic-index.md)
- [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md)
- [Labor market impacts of AI: A new measure and early evidence](../sources/labor-market-impacts.md)
- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md)

## Related

- Topic: [Economic Research](../topics/economic-research.md)
- Topic: [Policy](../topics/policy.md)
- Concept: [Anthropic AI Usage Index](../concepts/anthropic-ai-usage-index.md)
- Concept: [Learning curves](../concepts/learning-curves.md)
- Concept: [Observed exposure](../concepts/observed-exposure.md)
- Entity: [The Anthropic Institute](the-anthropic-institute.md)
- Entity: [Anthropic Interviewer](anthropic-interviewer.md)
- Entity: [Claude](claude.md)
