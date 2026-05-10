---
type: concept
title: Anthropic AI Usage Index
slug: anthropic-ai-usage-index
created: 2026-05-10
updated: 2026-05-10
sources: [how-australia-uses-claude, india-brief-economic-index, anthropic-economic-index-january-2026-report, economic-index-geography]
tags: [economic-research, anthropic-economic-index, metric, adoption]
---

# Anthropic AI Usage Index (AUI)

A per-capita adoption metric used in [Anthropic Economic Index](../entities/anthropic-economic-index.md) country briefs. AUI for a country or region equals its share of [Claude](../entities/claude.md).ai conversations divided by its share of the global working-age population. AUI = 1.0 means a region's traffic share equals its workforce share; AUI > 1.0 means above-expected adoption; AUI < 1.0 means below-expected adoption ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

## What we know

### Definition

> AUI = (region share of Claude.ai conversations) / (region share of global working-age population)

The denominator uses working-age population (rather than total population) so the metric tracks adoption relative to the people most likely to be in the labor force. The numerator is conversation share, not unique-user share, in the published Australia brief ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

### Empirical anchors

- **Earliest ingested AUI cross-country leaderboard (Aug 2025 sample): Israel, Singapore, Australia, New Zealand, South Korea** — first ingested numerical statement of the AUI top-five, supplied by the [September 2025 AEI report](../sources/economic-index-geography.md). Useful as a comparison baseline against the Feb 2026 leaderboard later established in the [Australia brief](../sources/how-australia-uses-claude.md). **Australia at AUI rank #3 in Aug 2025** vs. **#7 in Feb 2026** is the wiki's first ingested AUI rank-trajectory data point and is consistent with the cross-country *concentration* trend the [Learning Curves report](../sources/economic-index-march-2026-report.md) measures (top-20-country share rose 45% → 48% between Nov 2025 and Feb 2026). Note: numerical AUI levels are not published for Aug 2025, so the Aug 2025 AUI level for Australia cannot be directly compared against the Feb 2026 ≈ 4.1 ([economic-index-geography](../sources/economic-index-geography.md)).
- **First ingested US-state AUI leaderboard (Aug 2025 sample): Washington DC at AUI 3.82, then Utah, California, New York** — the wiki's first ingested AUI sub-national leaderboard, supplied by the [September 2025 AEI report](../sources/economic-index-geography.md). DC at 3.82 sits in the same range as Australia's nation-level 4.1 (Feb 2026), suggesting the US capital region's per-worker Claude.ai intensity is comparable to a top-AUI country's ([economic-index-geography](../sources/economic-index-geography.md)).
- **Within-US income gradient: +1.8% per-capita Claude.ai usage per +1% per-capita state GDP (Aug 2025 sample)** — materially steeper than the cross-country **+0.7%** measured on the same Aug 2025 sample. The within-US slope is later decomposed by the [Jan 2026 primitives report](../sources/anthropic-economic-index-january-2026-report.md) into +0.36% per-capita usage per +1% computer-and-mathematical share — i.e., the income elasticity is partially mediated by workforce composition ([economic-index-geography](../sources/economic-index-geography.md), [anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
- **Australia (country level): AUI ≈ 4.1**, 7th globally — behind Singapore, Israel, Luxembourg, Switzerland, the United States, and Canada ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Australian state-level dispersion (Feb 2026 sample):** New South Wales and Victoria sit at **~1.19–1.20**; Western Australia at **0.68**; Tasmania at **0.32**; Northern Territory at **0.12**. The state-level AUI distribution does *not* track aggregate state income — high-GSP WA and NT have low AUI, while slightly-below-average-income NSW and Victoria lead — and the brief attributes this to workforce composition rather than wealth ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **India (country level, Nov 2025 sample): no published AUI value, but the absolute-vs-per-capita inversion is reported qualitatively.** India is **2nd globally on absolute Claude.ai usage at 5.8% of conversations** but ranks **101st of 116 countries on per-capita adoption** — the same kind of large-country, geographically-concentrated profile the AUI metric was designed to surface, here described in narrative rather than numerical AUI form ([india-brief-economic-index](../sources/india-brief-economic-index.md)). The cross-country contrast with Australia (small population, AUI ≈ 4.1, broad workforce-composition adoption) and India (large population, low per-capita rank, adoption concentrated in IT-sector states) is the cleanest empirical anchor in the wiki for the metric's intended interpretation: AUI separates *intensity* of adoption per worker from absolute traffic volume.
- **Denmark (country level, Nov 2025 sample): AUI ≈ 2.1.** The second ingested numerical AUI value beyond Australia, supplied by the January 2026 AEI report's first ingested global cross-country breakdown ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
- **Cross-country GDP elasticity of usage: 1% increase in GDP per capita → 0.7% increase in Claude.ai usage**, with **no evidence that low-use countries are catching up** in the Nov 2025 sample ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)). The first ingested numerical statement of the income–adoption correlation the [India brief](../sources/india-brief-economic-index.md) flagged qualitatively. **Reproduced exactly on the Aug 2025 sample** ([economic-index-geography](../sources/economic-index-geography.md)) — i.e., the cross-country elasticity is structurally stable across the Aug → Nov 2025 window.
- **US sub-national convergence between August and November 2025.** Cross-state Gini coefficient on per-capita usage **fell from 0.37 to 0.32**; extrapolated US-state convergence horizon: **2–5 years**. The within-US workforce-composition driver: each 1% increase in computer-and-mathematical professional share → **0.36% higher per-capita usage** — a cross-jurisdictional confirmation of the Australia brief's within-country result ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

### Interpretation caveats

- **Not a quality or productivity measure.** AUI says nothing about *what* the conversations are or whether they are productive — only about how concentrated Claude.ai traffic is per worker. Pair it with use-case mix, task complexity, and request-cluster analyses to interpret an AUI value ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Conversation-derived only.** AUI is built from sampled Claude.ai conversations, not from first-hand surveys. It is methodologically separate from the [Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) instrument introduced in 2026-04 (which is the basis of the [81k-economics](../sources/81k-economics.md) analysis). The two streams co-exist inside the AEI program.
- **Threshold conventions.** "High-adoption economies" in the Australia brief are defined as AUI > 1 with at least 200 sampled conversations ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

> Background (not from sources): Earlier AEI reports going back to 2025 (still in `tasks.md`, not yet ingested) likely also use a per-capita-adoption metric; this page is the wiki's canonical AUI reference until those sources are processed and confirm or refine the definition.

## Sources

- [How Australia Uses Claude: Findings from the Anthropic Economic Index](../sources/how-australia-uses-claude.md)
- [India Country Brief: The Anthropic Economic Index](../sources/india-brief-economic-index.md) — does not publish a numerical AUI but describes the same absolute-vs-per-capita inversion (2nd globally on absolute share, 101st of 116 per-capita) the metric was built to surface.
- [Anthropic Economic Index: New building blocks for understanding AI use](../sources/anthropic-economic-index-january-2026-report.md) — supplies Denmark AUI ≈ 2.1, the cross-country GDP elasticity (0.7% usage per 1% GDP/capita), the within-US workforce-composition coefficient (0.36% per 1% comp/math share), and US-state convergence (Gini 0.37 → 0.32, Aug → Nov 2025).
- [Anthropic Economic Index report: Uneven geographic and enterprise AI adoption](../sources/economic-index-geography.md) — earliest ingested AUI cross-country leaderboard (Israel, Singapore, Australia, NZ, South Korea on Aug 2025 sample), first ingested US-state AUI leaderboard (DC 3.82, Utah, California, New York), within-US income elasticity (+1.8% per +1% per-capita state GDP), and the original cross-country +0.7% GDP elasticity later confirmed in the Jan 2026 report.

## Related

- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Claude](../entities/claude.md)
- Concept: [Observed exposure](observed-exposure.md) — companion AEI metric, but built from worker self-reports, not conversation samples
- Concept: [Economic primitives](economic-primitives.md) — six per-conversation classifier-derived AEI measures; AUI describes adoption *across* regions while primitives describe what happens *inside* conversations.
- Topic: [Economic Research](../topics/economic-research.md)
