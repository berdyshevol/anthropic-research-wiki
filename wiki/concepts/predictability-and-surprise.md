---
type: concept
title: Predictability and surprise
slug: predictability-and-surprise
created: 2026-05-10
updated: 2026-05-10
sources: [predictability-and-surprise-in-large-generative-models]
tags: [societal-impacts, policy, scaling-laws, governance]
---

# Predictability and surprise

The thesis that large-scale pre-trained generative models exhibit *predictable* loss on a broad training distribution as a function of scale (data, parameters, compute) while simultaneously exhibiting *unpredictable* specific capabilities and outputs — and that this asymmetry is the central governance challenge posed by the technology.

## Definition

The framing comes from [Predictability and Surprise in Large Generative Models](../sources/predictability-and-surprise-in-large-generative-models.md) (Ganguli et al., 2022-02-15; ACM FAccT '22; arXiv:2202.07785):

- **Predictability:** scaling laws make a model's average loss on a broad pre-training distribution forecastable from scale before training. This is the property that makes large generative models *investable* — bigger models reliably get better on the aggregate metric.
- **Surprise:** the specific capabilities a model will exhibit, and the specific outputs it will produce on the long tail of inputs, are not forecastable from scale. New abilities can appear discontinuously; harmful behaviors can appear without prior signal in the loss curve.

The two properties are not independent. The predictability-of-loss leg is what creates the development incentive; the unpredictability-of-capability leg is what makes responsible deployment hard. Anthropic's framing is that the asymmetry is a structural property of how large generative models are trained, not a deficiency of any individual developer.

## What we know

- **Origin paper.** Introduced in [Predictability and Surprise in Large Generative Models](../sources/predictability-and-surprise-in-large-generative-models.md) (2022-02-15), Anthropic's institutional-voice paper at ACM FAccT '22; the wiki's new earliest ingested source overall.
- **The thesis is a governance claim, not only a research claim.** The paper is addressed explicitly to *policymakers, AI technologists, and academics analyzing generative model development* — Anthropic's earliest ingested source operating in this register.
- **Two novel experiments** in the source paper illustrate harms produced specifically by the unpredictability leg of the asymmetry (specifics deferred to the arXiv companion).
- **The paper concludes with a list of interventions** for the AI community to increase the chance of beneficial impact (specific items deferred to the arXiv companion).

## Operationalizations downstream

The predictability/surprise framing is the conceptual ancestor of every later wiki source that responds to "unpredictable capabilities" by adopting *measure-the-deployed-thing* methodology rather than *forecast-from-scale* methodology:

- [Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) (2022-08-22) — adversarial probing as a way to discover capabilities that scaling laws do not predict.
- [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) (2022-12-19) — LM-authored evaluations as a way to scale capability discovery beyond what hand-authored evaluations cover.
- [Forecasting rare language model behaviors](../sources/forecasting-rare-behaviors.md) (2025-02-25) — quantitative power-law extrapolation that converts the qualitative "unpredictable capabilities" problem into a quantitative deployment-scale forecast.
- [A statistical approach to model evaluations](../sources/statistical-approach-to-model-evals.md) (2024-11-19) — the measurement-statistics side of the same gap: how to draw inferences about deployed behavior from limited evaluation samples.
- The [Petri](../entities/petri.md) and [Bloom](../entities/bloom.md) automated-auditor lines, the [Frontier Red Team](../entities/frontier-red-team.md) franchise, and [Anthropic's red-teaming](red-teaming.md) concept generally — operationalizations of "probe the deployed thing because you cannot list its capabilities in advance."

## Limitations

- The original paper frames the problem and proposes interventions; it does not claim to resolve unpredictability of specific capabilities. Later quantitative work ([rare-behavior-forecasting](rare-behavior-forecasting.md)) partially addresses the gap but does not eliminate it.
- The framing is descriptive and policy-oriented rather than mechanistic. The *mechanistic* counterpart — explaining *why* specific capabilities emerge at specific scales — sits in the [interpretability](../topics/interpretability.md) topic, beginning with [In-context Learning and Induction Heads](../sources/in-context-learning-and-induction-heads.md) (2022-03-08, 22 days later, same author cluster) and continuing through the circuits and SAE-features lines.

## Related

- [Rare behavior forecasting](rare-behavior-forecasting.md) — the quantitative descendant of the unpredictability leg.
- [Red teaming](red-teaming.md) — the operational descendant of "probe what you cannot forecast."
- [Eval methodology](eval-methodology.md), [eval challenges](eval-challenges.md) — the measurement-side response to predictability/surprise.
- [Induction heads](induction-heads.md) — the mechanistic counterpart published 22 days later by the same author cluster.
