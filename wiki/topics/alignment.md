---
type: topic
title: Alignment
slug: alignment
created: 2026-05-09
updated: 2026-05-10
sources: [teaching-claude-why, donating-open-source-petri]
tags: [alignment]
---

# Alignment

Anthropic's research category covering work on making AI systems behave in ways consistent with human values and the [Claude](../entities/claude.md) constitution. Includes evaluation of failure modes (e.g., [agentic misalignment](../concepts/agentic-misalignment.md)), techniques for training aligned behavior, and assessments of how alignment generalizes.

## Where Anthropic's thinking stands

As of 2026-05, Anthropic frames alignment of highly capable models as "an unsolved problem" while reporting concrete progress on specific failure modes. The most recent published artifact in this area, [Teaching Claude why](../sources/teaching-claude-why.md), reports that every Claude model since Haiku 4.5 achieves 0% on agentic misalignment honeypot evaluations — a sharp drop from the up-to-96% blackmail rates observed in Claude Opus 4 ([teaching-claude-why](../sources/teaching-claude-why.md)).

The headline methodological lessons from that work:

- **Principled, off-distribution training data generalizes better than distribution-matched data.** Constitutional documents and fictional stories about admirable AI moved blackmail rates from 65% → 19%, while honeypot-matched data only moved 22% → 15% ([teaching-claude-why](../sources/teaching-claude-why.md)).
- **Reasoning beats demonstrations.** Training on explanations of *why* an action is better outperformed training on correct behaviors alone ([teaching-claude-why](../sources/teaching-claude-why.md)).
- **Data quality and diversity outweigh raw quantity.** A 3M-token "difficult advice" dataset matched the alignment outcomes of 85M tokens of synthetic honeypots — a 28× efficiency gain ([teaching-claude-why](../sources/teaching-claude-why.md)).

## Tooling

Anthropic's internal alignment-assessment pipeline runs on [Petri](../entities/petri.md), an open-source auditing toolbox originating in the Anthropic Fellows program. Petri has been part of the pipeline for every Claude alignment assessment since Claude Sonnet 4.5 ([donating-open-source-petri](../sources/donating-open-source-petri.md)). On 2026-05-07, Anthropic donated Petri to [Meridian Labs](../entities/meridian-labs.md) and shipped Petri 3.0 — separating auditor and target models, adding a "Dish" realism add-on, and integrating with the Bloom evaluation tool ([donating-open-source-petri](../sources/donating-open-source-petri.md)). External adopters include the UK AI Security Institute, which uses Petri as a major part of its sabotage-propensity methodology ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

## Sources contributing to this topic

- [Teaching Claude why](../sources/teaching-claude-why.md) — 2026-05-08 — improvements to alignment training following discovery of agentic misalignment.
- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md) — 2026-05-07 — donation of Petri to Meridian Labs and the Petri 3.0 release.

## Related concepts

- [Agentic misalignment](../concepts/agentic-misalignment.md)

## Related entities

- [Claude](../entities/claude.md)
- [Petri](../entities/petri.md)
- [Meridian Labs](../entities/meridian-labs.md)
