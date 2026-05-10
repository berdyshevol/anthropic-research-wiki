---
type: concept
title: Anthropic AI Usage Index
slug: anthropic-ai-usage-index
created: 2026-05-10
updated: 2026-05-10
sources: [how-australia-uses-claude, india-brief-economic-index]
tags: [economic-research, anthropic-economic-index, metric, adoption]
---

# Anthropic AI Usage Index (AUI)

A per-capita adoption metric used in [Anthropic Economic Index](../entities/anthropic-economic-index.md) country briefs. AUI for a country or region equals its share of [Claude](../entities/claude.md).ai conversations divided by its share of the global working-age population. AUI = 1.0 means a region's traffic share equals its workforce share; AUI > 1.0 means above-expected adoption; AUI < 1.0 means below-expected adoption ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

## What we know

### Definition

> AUI = (region share of Claude.ai conversations) / (region share of global working-age population)

The denominator uses working-age population (rather than total population) so the metric tracks adoption relative to the people most likely to be in the labor force. The numerator is conversation share, not unique-user share, in the published Australia brief ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

### Empirical anchors

- **Australia (country level): AUI ≈ 4.1**, 7th globally — behind Singapore, Israel, Luxembourg, Switzerland, the United States, and Canada ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Australian state-level dispersion (Feb 2026 sample):** New South Wales and Victoria sit at **~1.19–1.20**; Western Australia at **0.68**; Tasmania at **0.32**; Northern Territory at **0.12**. The state-level AUI distribution does *not* track aggregate state income — high-GSP WA and NT have low AUI, while slightly-below-average-income NSW and Victoria lead — and the brief attributes this to workforce composition rather than wealth ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **India (country level, Nov 2025 sample): no published AUI value, but the absolute-vs-per-capita inversion is reported qualitatively.** India is **2nd globally on absolute Claude.ai usage at 5.8% of conversations** but ranks **101st of 116 countries on per-capita adoption** — the same kind of large-country, geographically-concentrated profile the AUI metric was designed to surface, here described in narrative rather than numerical AUI form ([india-brief-economic-index](../sources/india-brief-economic-index.md)). The cross-country contrast with Australia (small population, AUI ≈ 4.1, broad workforce-composition adoption) and India (large population, low per-capita rank, adoption concentrated in IT-sector states) is the cleanest empirical anchor in the wiki for the metric's intended interpretation: AUI separates *intensity* of adoption per worker from absolute traffic volume.

### Interpretation caveats

- **Not a quality or productivity measure.** AUI says nothing about *what* the conversations are or whether they are productive — only about how concentrated Claude.ai traffic is per worker. Pair it with use-case mix, task complexity, and request-cluster analyses to interpret an AUI value ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).
- **Conversation-derived only.** AUI is built from sampled Claude.ai conversations, not from first-hand surveys. It is methodologically separate from the [Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) instrument introduced in 2026-04 (which is the basis of the [81k-economics](../sources/81k-economics.md) analysis). The two streams co-exist inside the AEI program.
- **Threshold conventions.** "High-adoption economies" in the Australia brief are defined as AUI > 1 with at least 200 sampled conversations ([how-australia-uses-claude](../sources/how-australia-uses-claude.md)).

> Background (not from sources): Earlier AEI reports going back to 2025 (still in `tasks.md`, not yet ingested) likely also use a per-capita-adoption metric; this page is the wiki's canonical AUI reference until those sources are processed and confirm or refine the definition.

## Sources

- [How Australia Uses Claude: Findings from the Anthropic Economic Index](../sources/how-australia-uses-claude.md)
- [India Country Brief: The Anthropic Economic Index](../sources/india-brief-economic-index.md) — does not publish a numerical AUI but describes the same absolute-vs-per-capita inversion (2nd globally on absolute share, 101st of 116 per-capita) the metric was built to surface.

## Related

- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Claude](../entities/claude.md)
- Concept: [Observed exposure](observed-exposure.md) — companion AEI metric, but built from worker self-reports, not conversation samples
- Topic: [Economic Research](../topics/economic-research.md)
