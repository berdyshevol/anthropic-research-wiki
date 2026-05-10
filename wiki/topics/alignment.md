---
type: topic
title: Alignment
slug: alignment
created: 2026-05-09
updated: 2026-05-09
sources: [teaching-claude-why]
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

## Sources contributing to this topic

- [Teaching Claude why](../sources/teaching-claude-why.md) — 2026-05-08 — improvements to alignment training following discovery of agentic misalignment.

## Related concepts

- [Agentic misalignment](../concepts/agentic-misalignment.md)

## Related entities

- [Claude](../entities/claude.md)
