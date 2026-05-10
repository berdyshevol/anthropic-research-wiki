---
type: concept
title: Model-written evaluations
slug: model-written-evaluations
created: 2026-05-10
updated: 2026-05-10
sources: [discovering-language-model-behaviors-with-model-written-evaluations, evaluating-ai-systems, testing-and-mitigating-elections-related-risks, constitutional-classifiers, next-generation-constitutional-classifiers]
tags: [evaluations, methodology]
---

# Model-written evaluations

The practice of using a language model to **generate evaluation datasets** for other (or itself) language models, rather than relying solely on human-written examples. Introduced as a named technique in [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) (2022-12-19) — the wiki's earliest ingested source overall — and re-surfaced as challenge class 6 ("Model-generated evaluations inherit model biases") of the qualitative-survey taxonomy in [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) (2023-10-04).

## What we know

- **Founding pipeline.** The founding paper ran three regimes of varying human effort — yes/no question generation, biography-style persona statements, and multi-stage Winogender-format schemas with LM generation followed by LM filtering — and produced **154 datasets** with **90–100% crowdworker agreement** on generated labels ([discovering-language-model-behaviors-with-model-written-evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md)).
- **The bias-inheritance caveat.** Challenge class 6 of [eval-challenges](eval-challenges.md) names the headline risk: generated datasets can inherit the generator's biases, so human verification is still required ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)). Together with the founding paper these two sources frame the technique as **scalable but not auditable on its own**.
- **Deployment-grade descendant.** [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06) operationalizes the few-shot-generated automated evaluation pattern with explicit manual relevance review: **89% of model-generated questions** judged generally relevant on a 64-question sample of a 700+-question EU-election eval set — the bias-inheritance control the founding paper anchored.
- **Synthetic-data pipelines that depend on the same primitive.** The [Constitutional Classifiers](../sources/constitutional-classifiers.md) (2025-02-03) and [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md) (2026-01-09) training pipelines depend on LM-generated synthetic prompt data. The synthetic-honeypot and synthetic-conversation infrastructure described in [Teaching Claude why](../sources/teaching-claude-why.md) extends the same primitive to **alignment-training data generation**, with the principled-vs-distribution-matched data finding (constitutional documents and fictional admirable-AI stories outperform honeypot-matched data 65%→19% vs 22%→15% blackmail rates) constraining *which kinds* of model-written data generalize.
- **Behaviors first surfaced via this pipeline.** The founding paper used the technique to surface **sycophancy**, the **self-preservation / power-seeking** failure-mode cluster, and **inverse scaling under RLHF** — see [sycophancy](sycophancy.md), [agentic-misalignment](agentic-misalignment.md), and [inverse-scaling](inverse-scaling.md). Each of those concept pages now sits downstream of this technique.

## Sources

- [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) — 2022-12-19 — founding source; defines the technique, validates it on 154 datasets, and uses it to surface sycophancy, instrumental subgoals, and RLHF-induced inverse scaling.
- [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) — 2023-10-04 — challenge class 6 names "Model-generated evaluations inherit model biases" as the bias-inheritance caveat against the technique.
- [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) — 2024-06-06 — deployment-grade descendant; 89% relevance on a manual review sample of a 700+-question EU-election eval set.
- [Constitutional Classifiers](../sources/constitutional-classifiers.md) — 2025-02-03 — synthetic-prompt training pipeline.
- [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md) — 2026-01-09 — synthetic-prompt training pipeline.

## Related

- Concept: [Eval challenges](eval-challenges.md) — the qualitative-survey taxonomy that names the bias-inheritance caveat (challenge class 6).
- Concept: [Eval methodology](eval-methodology.md) — the statistical-quantitative counterpart layer.
- Concept: [Sycophancy](sycophancy.md), [agentic misalignment](agentic-misalignment.md), [inverse scaling](inverse-scaling.md) — behaviors first surfaced via this pipeline.
- Topic: [Alignment](../topics/alignment.md), [Evaluations](../topics/evaluations.md).
