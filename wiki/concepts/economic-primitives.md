---
type: concept
title: Economic primitives
slug: economic-primitives
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-economic-index-january-2026-report]
tags: [economic-research, anthropic-economic-index, taxonomy, measurement, primitives]
---

# Economic primitives

The set of **per-conversation, classifier-derived measures** that the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program uses to characterize how [Claude](../entities/claude.md) is used. Introduced as a unified taxonomy in the January 15, 2026 report ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)) — five new primitives are added there to the prior reports' single primitive (task category), for six total. Each primitive is calculated by a Claude classifier at the per-conversation level on the Nov 13–20, 2025 1M-conversation Claude.ai sample (and the parallel 1M API sample), and validated for **directional accuracy** rather than per-conversation precision.

## What we know

### The six primitives

1. **Task category** — request-cluster classification (the original AEI primitive; carried over from earlier conversation-derived AEI reports). The task taxonomy that powers the "top 10 tasks = 24% of Claude.ai" and "modifying software to correct errors = 6% of Claude.ai / 10% of API" findings ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
2. **Task complexity** — three-axis: estimated human completion time without AI; estimated human + AI collaboration time; multitasking within the conversation. Underwrites the 12× speedup at college-level tasks / 9× speedup at high-school-level tasks finding ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
3. **Human and AI skills** — years of education required to *understand* the prompt and the response, scored separately; user's independent capability to complete the task without AI. The Claude-covered tasks-vs-economy education gradient (14.4 yr vs. 13.2 yr) is built on this primitive ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
4. **Use case** — professional / educational / personal classification per conversation. Underwrites the 46% / 19% / 35% Claude.ai split and the 74%-work API split, plus the cross-country use-case findings ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
5. **AI autonomy** — 1–5 scale of how much decision-making the user delegates to Claude. Same metric the [India brief](../sources/india-brief-economic-index.md) reports at 3.60 vs. 3.38 globally, but now formalized as one of the named primitives.
6. **Task success** — Claude's own assessment of whether the task was completed successfully. Powers the success-rate-weighted [Effective AI Coverage](#effective-ai-coverage) metric and the complexity–success tradeoff (45–70% success across the complexity range) ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

### What primitives are *not*

- **Not human ratings.** Each primitive "deviates somewhat from human ratings" at the per-conversation level. The authors explicitly choose **directional accuracy at scale** over precision per case ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
- **Not exposure measures.** [Observed exposure](observed-exposure.md) from [Massenkoff and McCrory](../sources/labor-market-impacts.md) is a *worker-occupation*-level construct (% of an occupation's tasks for which Claude is used), built on top of O*NET task inventories. Primitives are *conversation-level* — they describe individual interactions, not worker exposure aggregates.
- **Not [learning curves](learning-curves.md).** Learning curves measure tenure–success correlation across users; the success primitive is the per-conversation input to that aggregation but is not itself a learning measure.
- **Not [AUI](anthropic-ai-usage-index.md).** AUI is a per-region adoption metric. Primitives describe what happens *inside* the conversations that AUI counts.

### External validation

Per the report ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)):

- **Time-estimate primitive** correlates with measured software-engineering task durations.
- **Education primitive** correlates with BLS occupational education data at **r > 0.92**.
- **Success primitive** patterns align with METR's 2–5 hour AI task-horizon benchmarks.

### Effective AI Coverage

A second-order metric built from primitives: **success-rate-weighted, time-adjusted task coverage**. The headline AEI value is **36% average task coverage at ~67% success rate**; data-entry keyers and database architects show the highest effective coverage. Effective AI Coverage extends [observed exposure](observed-exposure.md) by adding the success dimension that primitives make per-conversation-available ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

### Why this matters

The primitives shift the AEI's conversation-derived stream from **descriptive task-category aggregates** (top 10 tasks, software vs. tutoring) toward **structural measurements of the labor input that AI is substituting for**. Concretely, this is what the primitives unlock that prior reports did not:

- **Per-occupation deskilling vs. upskilling predictions.** Technical writers and travel agents are predicted to deskill (lose higher-skill planning tasks); real-estate managers are predicted to upskill (lose bookkeeping). This requires the education primitive split between Claude-covered and Claude-not-covered tasks within an occupation ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
- **Macro labor-productivity-growth estimates.** The 1.0–1.2 pp/yr (success-adjusted) and 0.6–0.9 pp/yr (CES σ = 0.5 task-complementarity) estimates require the joint distribution of complexity, success, and use-case primitives that classifying every conversation makes available ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).
- **Augmentation vs. automation tracking.** The autonomy primitive (1–5) is what lets the report measure the **48% → 52% augmented shift between August and November 2025** as a continuous quantity rather than a coarse mode ([anthropic-economic-index-january-2026-report](../sources/anthropic-economic-index-january-2026-report.md)).

## Sources

- [Anthropic Economic Index: New building blocks for understanding AI use](../sources/anthropic-economic-index-january-2026-report.md) — defining source.

## Related

- Concept: [Anthropic AI Usage Index](anthropic-ai-usage-index.md) — per-region adoption metric; primitives describe what happens inside the conversations AUI counts.
- Concept: [Observed exposure](observed-exposure.md) — worker-occupation-level exposure measure; primitives' Effective AI Coverage extends it with a success dimension.
- Concept: [Learning curves](learning-curves.md) — tenure–success correlation; uses the success primitive as input.
- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Claude](../entities/claude.md)
- Topic: [Economic Research](../topics/economic-research.md)
