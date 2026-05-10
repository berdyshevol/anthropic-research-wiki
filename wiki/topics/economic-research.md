---
type: topic
title: Economic Research
slug: economic-research
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-survey-announcement, 81k-economics, how-australia-uses-claude]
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

Earlier Anthropic Economic Index reports going back to February 2025 are also pending ingest, and the Massenkoff and McCrory (2026) labor-market-impacts paper that defines [observed exposure](../concepts/observed-exposure.md) is also pending.

### A second AEI measurement stream: country briefs from Claude.ai conversation samples

The April 2026 survey instrument is one of two complementary AEI measurement streams. The second is **country briefs built on conversation-derived measurement** — sampled Claude.ai conversations classified by O*NET task taxonomy and request-cluster categories. The first ingested example is [How Australia Uses Claude](../sources/how-australia-uses-claude.md) (2026-03-31), which introduces the wiki's canonical reference for the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md): per-capita Claude.ai usage relative to working-age population.

Empirical anchors from the Australia brief:

- **Per-capita adoption is highly skewed.** Australia's AUI is **4.1** (7th globally) — Claude.ai traffic is roughly 4× what its share of the global working-age population would predict ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Within-country adoption does not track aggregate state income.** NSW and Victoria carry Australia's adoption (AUI ≈ 1.19–1.20); high-GSP WA and NT sit far below 1.0. Workforce *composition* explains more than aggregate state wealth ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Coding under-representation in Anglosphere markets.** Australia's coding share of Claude.ai traffic is **13.5%** vs. **16.8%** globally — a roughly Anglosphere-typical gap that Australia compensates for with management/administrative work, while peers (US, UK, Canada, NZ, Ireland) compensate with educational tasks ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

The two streams (survey-derived and conversation-derived) together cover the same underlying population but with different measurement properties: survey responses carry self-report and selection bias; conversation samples carry classifier and platform-mix bias. They are designed to be read together.

## Sources contributing to this topic

- [How Australia Uses Claude: Findings from the Anthropic Economic Index](../sources/how-australia-uses-claude.md) — 2026-03-31 — first ingested AEI country brief; introduces the Anthropic AI Usage Index and shows that within-country adoption tracks workforce composition rather than aggregate state income.
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) — 2026-04-22 — first published analysis using Anthropic Economic Index Survey data; 80,508 respondents on productivity, displacement concern, and observed-exposure cross-cuts.
- [Announcing the Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) — 2026-04-22 — launch of the monthly first-hand survey instrument administered via Anthropic Interviewer.

## Related concepts

- [Anthropic AI Usage Index](../concepts/anthropic-ai-usage-index.md) — per-capita Claude.ai usage relative to working-age population; canonical AEI cross-country/region adoption metric.
- [Observed exposure](../concepts/observed-exposure.md) — % of a worker's job tasks for which Claude is used; primary independent variable in the 81k-economics analysis.

## Related entities

- [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- [Anthropic Interviewer](../entities/anthropic-interviewer.md)
- [The Anthropic Institute](../entities/the-anthropic-institute.md)
- [Claude](../entities/claude.md)
