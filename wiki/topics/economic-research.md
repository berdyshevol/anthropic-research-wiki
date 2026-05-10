---
type: topic
title: Economic Research
slug: economic-research
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-survey-announcement, 81k-economics, how-australia-uses-claude, economic-index-march-2026-report, labor-market-impacts, india-brief-economic-index]
tags: [economic-research]
---

# Economic Research

Anthropic's research category covering AI's effects on the economy: labor markets, productivity, adoption diffusion, and the institutional/measurement infrastructure for tracking those effects in something close to real time. The flagship measurement program is the [Anthropic Economic Index](../entities/anthropic-economic-index.md), and the headline tool for the **Economic Diffusion** pillar of [The Anthropic Institute](../entities/the-anthropic-institute.md) is the **Anthropic Economic Index Survey**, launched 2026-04-22 ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).

## Where Anthropic's thinking stands

As of 2026-05, the operating premise of Anthropic's economic-research work is that **the existing quantitative labor-market record is too slow** for the AI transition: employment rates and wage trends "track what has already happened, often with meaningful delay" ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). The corrective is structured first-hand reporting from people working with the technology — sampled via banners on [claude.ai](../entities/claude.md), Cowork, and email — administered through [Anthropic Interviewer](../entities/anthropic-interviewer.md) on a monthly cadence with rotating samples.

The survey is positioned as the instrument that fills the **Economic Diffusion** pillar of TAI's published agenda — adoption patterns, firm-level effects, labor market impacts, and whether AI diffusion can be modulated sector-by-sector ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

The first published analysis using the new survey instrument is [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) — 80,508 December 2025 respondents — which establishes a few empirical anchors for the topic:

- **Productivity gains are large in self-report.** Mean rating 5.1/7 ("substantially more productive"); only 3% report negative or neutral effects ([81k-economics](../sources/81k-economics.md)).
- **Productivity is mostly *scope expansion*, not just *speed*.** 48% of users mentioning productivity effects cited new capabilities; 40% cited speed; quality and cost were less common ([81k-economics](../sources/81k-economics.md)).
- **Displacement concern is a meaningful minority signal.** ~20% of respondents express displacement concern; the share is "a strong signal in itself" given the survey's voluntary, personal-account-only sampling ([81k-economics](../sources/81k-economics.md)).
- **[Observed exposure](../concepts/observed-exposure.md) co-varies with both productivity gains *and* displacement concern.** Each +10pp in exposure → +1.3pp in perceived job threat; top-quartile exposure occupations worry about displacement ~3× more than the bottom ([81k-economics](../sources/81k-economics.md)).
- **Career stage matters.** Early-career workers report higher displacement concern and lower personal-benefit capture (60% vs. 80% for senior professionals) ([81k-economics](../sources/81k-economics.md)).
- **Productivity-vs-threat relationship is U-shaped on speedup.** Workers reporting *slowdowns* (often creative professionals) feared both personal friction and field-wide displacement, alongside the rest of the distribution where threat perception rises with speedup ([81k-economics](../sources/81k-economics.md)).

Earlier Anthropic Economic Index reports going back to February 2025 are still pending ingest. The Massenkoff and McCrory (2026) [Labor market impacts of AI: A new measure and early evidence](../sources/labor-market-impacts.md) paper that defines [observed exposure](../concepts/observed-exposure.md) is **now ingested** and supplies the first objective-outcome counterpart to the survey-based [81k-economics](../sources/81k-economics.md) findings: difference-in-differences on CPS unemployment 2016–2026 shows the high- vs. low-exposure unemployment gap is statistically indistinguishable from zero since November 2022 (framework can detect ~1pp differential as a "ballpark estimate"), and observed exposure tracks BLS-projected occupational growth in a way Eloundou et al.'s theoretical β does not (+10pp observed exposure → −0.6pp BLS-projected 2024–2034 employment growth). A tentative young-worker channel — workers aged 22–25 in high-exposure occupations show ~14% relative drop in job-finding rate post-ChatGPT, "barely statistically significant" — is the only candidate displacement signal in the paper. The combined picture is a **subjective–objective gap**: the AEI Survey shows ~20% of respondents express displacement concern with concern rising sharply with exposure, while CPS labor-market data over the same window shows no detectable unemployment divergence ([labor-market-impacts](../sources/labor-market-impacts.md), [81k-economics](../sources/81k-economics.md)).

### A second AEI measurement stream: country briefs from Claude.ai conversation samples

The April 2026 survey instrument is one of two complementary AEI measurement streams. The second is **country briefs built on conversation-derived measurement** — sampled Claude.ai conversations classified by O*NET task taxonomy and request-cluster categories. Two ingested briefs now anchor this stream from opposite corners of the country-size × per-capita-adoption space: [How Australia Uses Claude](../sources/how-australia-uses-claude.md) (2026-03-31), which introduces the wiki's canonical reference for the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md), and [India Country Brief](../sources/india-brief-economic-index.md) (2026-02-16), the wiki's first ingested *large-country, low-per-capita-rank* anchor.

Empirical anchors from the two briefs:

- **Per-capita adoption is highly skewed.** Australia's AUI is **4.1** (7th globally) — Claude.ai traffic is roughly 4× what its share of the global working-age population would predict ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)). India is the inverse profile: **2nd globally on absolute Claude.ai use (5.8% of conversations) but 101st of 116 countries on per-capita adoption**, with adoption concentrated in four IT-sector states (Maharashtra 15.5%, Tamil Nadu 13.2%, Karnataka 12.7%, Delhi 10.5% — together >50% of India traffic) ([india-brief-economic-index](../sources/india-brief-economic-index.md)).
- **Within-country adoption does not track aggregate state income.** NSW and Victoria carry Australia's adoption (AUI ≈ 1.19–1.20); high-GSP WA and NT sit far below 1.0. Workforce *composition* explains more than aggregate state wealth ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)). The cross-country counterpart is the income/adoption correlation flagged in the India brief: "per-capita AI adoption is strongly correlated with per-capita income" — i.e., income, digital infrastructure, and sector awareness as the structural barriers to broader adoption beyond IT hubs ([india-brief-economic-index](../sources/india-brief-economic-index.md)).
- **Coding share varies by an order of magnitude across the conversation-derived stream.** Australia is at **13.5%** vs. **16.8%** globally — under-represented and compensated with management/admin work where Anglosphere peers compensate with educational tasks ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)). India is at **45.2% — the highest country share globally**, ahead of Vietnam at 42.1% ([india-brief-economic-index](../sources/india-brief-economic-index.md)). Together the two briefs frame software intensity as the cleanest occupational signal in country-level conversation-derived AEI measurement so far.
- **Autonomy delegation does not track per-capita adoption.** Australia and the global mean both sit at **3.38 / 5**; India sits higher at **3.60 / 5** despite ranking 101st per capita — i.e., autonomy delegation appears to be a behavioral attribute of the active user base, not a function of how broadly the country has adopted ([india-brief-economic-index](../sources/india-brief-economic-index.md), [how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

The two streams (survey-derived and conversation-derived) together cover the same underlying population but with different measurement properties: survey responses carry self-report and selection bias; conversation samples carry classifier and platform-mix bias. They are designed to be read together.

The companion conversation-derived report on the same Feb 2026 sample is [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md), which slices the dataset *temporally* (Feb 2026 vs. Nov 2025) and by *user attribute* (tenure, model selection) rather than geographically. Its empirical anchors:

- **Usage is diversifying.** Top-10-task share of Claude.ai traffic fell from **24% → 19%** between November 2025 and February 2026; personal use rose from **35% → 42%**; and average task value (hourly-wage equivalent) declined from **$49.30 → $47.90** as the platform absorbed more lower-wage personal work ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **Coding migrated off Claude.ai onto first-party API workflows** over the same period — a platform-mix shift, not a coding-volume drop ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **Users route by capability.** On Claude.ai, **Opus is used 4pp more than average for coding tasks and 7pp less than average for tutoring** — the first ingested AEI evidence that users actively pick models by task rather than defaulting to Sonnet ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **First behavioral [learning-curves](../concepts/learning-curves.md) signal.** Users with **≥6 months tenure** show a **10% higher conversation success rate** than newer users; the gap survives fixed-effect controls for specific tasks and country, which the authors interpret as learning-by-doing — caveated by selection, survivorship, and cohort confounds the panel cannot yet separate ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **US sub-national convergence; cross-country slight concentration.** Per-person usage in the **top five US states fell from 30% → 24%**; top-20-country share rose **45% → 48%** ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **Skill-biased technological change is flagged as a distributional concern**: "early adopters with high-skill tasks have more successful interactions with Claude than later, less technical adopters" ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).

The Australia brief and Learning Curves report together set the conversation-derived stream's two measurement axes — geographic dispersion (AUI) and temporal/user-attribute dynamics (learning curves, model selection, task diversification) — against the same underlying Feb 2026 1M-conversation sample.

## Sources contributing to this topic

- [India Country Brief: The Anthropic Economic Index](../sources/india-brief-economic-index.md) — 2026-02-16 — second ingested AEI country brief, on a separate Nov 13–20 2025 sample (~1M conversations globally; India = 58,098); India is 2nd globally on absolute Claude.ai use (5.8%) but 101st of 116 per-capita; adoption concentrates in four IT states (Maharashtra/Tamil Nadu/Karnataka/Delhi together >50%) and in software-related tasks (45.2%, highest globally); use-case mix is work-skewed (51.3% / 20.9% / 27.8%) and AI-autonomy is higher than global (3.60 vs. 3.38).
- [Labor market impacts of AI: A new measure and early evidence](../sources/labor-market-impacts.md) — 2026-03-05 — defines [observed exposure](../concepts/observed-exposure.md) and supplies the first objective-outcome cut: no detectable post-ChatGPT divergence in unemployment between high- and low-exposure CPS workers (~1pp ballpark detectability), but a tentative ~14% relative reduction in job-finding rates for workers aged 22–25 in high-exposure occupations.
- [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md) — 2026-03-24 — second ingested conversation-derived AEI report; introduces tenure-success correlation (≥6mo users +10pp success), model-selection-by-task evidence (Opus +4pp coding / −7pp tutoring), and a Nov 2025 → Feb 2026 diversification trend (top-10 task share 24% → 19%; personal use 35% → 42%).
- [How Australia Uses Claude: Findings from the Anthropic Economic Index](../sources/how-australia-uses-claude.md) — 2026-03-31 — first ingested AEI country brief; introduces the Anthropic AI Usage Index and shows that within-country adoption tracks workforce composition rather than aggregate state income.
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) — 2026-04-22 — first published analysis using Anthropic Economic Index Survey data; 80,508 respondents on productivity, displacement concern, and observed-exposure cross-cuts.
- [Announcing the Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) — 2026-04-22 — launch of the monthly first-hand survey instrument administered via Anthropic Interviewer.

## Related concepts

- [Anthropic AI Usage Index](../concepts/anthropic-ai-usage-index.md) — per-capita Claude.ai usage relative to working-age population; canonical AEI cross-country/region adoption metric.
- [Learning curves](../concepts/learning-curves.md) — tenure-success correlation in conversation-derived AEI data; behavioral counterpart to observed exposure.
- [Observed exposure](../concepts/observed-exposure.md) — % of a worker's job tasks for which Claude is used; primary independent variable in the 81k-economics analysis.

## Related entities

- [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- [Anthropic Interviewer](../entities/anthropic-interviewer.md)
- [The Anthropic Institute](../entities/the-anthropic-institute.md)
- [Claude](../entities/claude.md)
