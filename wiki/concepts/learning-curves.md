---
type: concept
title: Learning curves (in AI use)
slug: learning-curves
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-march-2026-report, anthropic-economic-index-january-2026-report]
tags: [economic-research, anthropic-economic-index, learning-by-doing, tenure, skill-biased-technological-change]
---

# Learning curves (in AI use)

The empirical pattern that **users get more out of [Claude](../entities/claude.md) the longer they have been using it**, observed within the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program's conversation-derived stream. The headline operationalization in the wiki is the **tenure–success correlation**: users with ≥6 months on Claude.ai have a **10% higher conversation success rate** than newer users, even after controlling for task type and country ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).

## What we know

### Operational definition

- **Tenure proxy.** "High tenure" = account ≥ 6 months on Claude.ai; "low tenure" = below that threshold ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **Success measure.** Conversation success rates measured in the same 1-million-conversation Feb 2026 Claude.ai sample used by the broader [March 2026 AEI report](../sources/economic-index-march-2026-report.md).
- **Identification strategy.** Regression with **fixed effects for specific tasks** and **controls for country**. The tenure–success gap survives both — i.e., it is not an artifact of high-tenure users picking easier task types or being concentrated in countries where Claude works better ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).

### What the pattern is *consistent with*

- **Learning-by-doing.** Users develop better task framing, better prompt structure, better expectations, and better model-selection habits over time. The model-selection-by-task evidence (Opus +4pp on coding, −7pp on tutoring) in the same report is one mechanism this hypothesis predicts ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).
- **Composition shift.** Long-tenure users may have simply migrated their hardest tasks elsewhere; the report's coding-migration finding (claude.ai → API) is a same-sample reminder that platform-mix shifts can produce within-platform pattern changes that look like user-level learning.

### What the authors flag as confounds

The report explicitly does not yet claim a clean causal identification of learning-by-doing. Three confounds are named:

1. **Selection bias** among early adopters — the people who showed up early may simply be better-equipped to extract value from AI, not learners who got better.
2. **Survivorship bias** — users for whom the platform did not work churned out of the panel, so the high-tenure pool is positively selected on outcomes.
3. **Cohort effects** — early-cohort and late-cohort users encounter Claude at different model versions, in different price/feature regimes, and with different external information environments.

The authors note that the panel will eventually allow cleaner separation: "over time, we will be able to more cleanly isolate cohort and survivorship bias from learning-by-doing" ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)).

### Distributional concern: skill-biased technological change

The report frames the tenure–success result alongside a broader concern that "early adopters with high-skill tasks have more successful interactions with Claude than later, less technical adopters" ([economic-index-march-2026-report](../sources/economic-index-march-2026-report.md)). If success returns compound with tenure, the gap between sophisticated early adopters and mass-market late adopters is a candidate mechanism for AI-driven inequality even within a single technology.

### Position within the AEI taxonomy

Learning curves and the tenure–success measure are not separately named in the January 2026 AEI report's six [economic primitives](economic-primitives.md), but they are downstream of the **task success** primitive: the +10pp tenure–success gap is an aggregation of the per-conversation success primitive across users grouped by account age. The primitives report supplies the Nov 2025 baseline (top-10 task share 24%; personal use 35%; etc.) that the [Learning Curves report](../sources/economic-index-march-2026-report.md) compares its Feb 2026 sample against ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

## Relationship to other AEI metrics

- **Companion to [observed exposure](observed-exposure.md).** Both are intensity-of-use measures, but observed exposure is **survey-derived** (self-reported share of job tasks routed through Claude) and learning curves / tenure are **conversation-derived** (behavioral). They correlate with different outcomes — observed exposure with self-rated productivity *and* displacement concern; tenure with within-platform conversation success.
- **Distinct from [Anthropic AI Usage Index](anthropic-ai-usage-index.md).** AUI measures *spatial* concentration of adoption (share of conversations relative to share of working-age population, by country/region). Learning curves measure *temporal* depth of adoption (success returns to time on platform).

## Sources

- [Anthropic Economic Index report: Learning curves](../sources/economic-index-march-2026-report.md)
- [Anthropic Economic Index: New building blocks for understanding AI use](../sources/anthropic-economic-index-january-2026-report.md) — supplies the Nov 2025 baseline against which the tenure–success cut is benchmarked, and locates tenure–success downstream of the **task success** primitive.

## Related

- Concept: [Anthropic AI Usage Index](anthropic-ai-usage-index.md) — companion conversation-derived AEI metric (spatial concentration vs. temporal depth)
- Concept: [Observed exposure](observed-exposure.md) — companion AEI intensity measure, but survey-derived
- Concept: [Economic primitives](economic-primitives.md) — the **task success** primitive is the per-conversation input that learning curves aggregate over.
- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Claude](../entities/claude.md)
- Topic: [Economic Research](../topics/economic-research.md)
