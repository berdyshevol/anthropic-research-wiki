---
type: source
title: Predictability and Surprise in Large Generative Models
slug: predictability-and-surprise-in-large-generative-models
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/predictability-and-surprise-in-large-generative-models
published: 2022-02-15
fetched: 2026-05-10
category: Societal Impacts
authors: Deep Ganguli, Danny Hernandez, Liane Lovitt, Nova DasSarma, Tom Henighan, Andy Jones, Nicholas Joseph, Jackson Kernion, Ben Mann, Amanda Askell, Yuntao Bai, Anna Chen, Tom Conerly, Dawn Drain, Nelson Elhage, Sheer El Showk, Stanislav Fort, Zac Hatfield-Dodds, Scott Johnston, Shauna Kravec, Neel Nanda, Kamal Ndousse, Catherine Olsson, Daniela Amodei, Dario Amodei, Tom Brown, Jared Kaplan, Sam McCandlish, Chris Olah, Jack Clark
sources: [predictability-and-surprise-in-large-generative-models]
tags: [societal-impacts, policy, scaling-laws, governance, predictability-and-surprise]
---

# Predictability and Surprise in Large Generative Models

## TL;DR

**Wiki's new earliest ingested source overall AND new earliest ingested Societal-Impacts-topic source** (predates the prior overall floor [In-context Learning and Induction Heads](in-context-learning-and-induction-heads.md), 2022-03-08, Interpretability, by **22 days** — same era, complementary methodology: induction heads is a *mechanistic* account of an emergent capability and this paper is the *policy / societal-impacts* framing of why emergent capabilities are governance-relevant in the first place; predates the prior overall second floor [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md), 2022-04-12, by **~2 months**; predates the prior Societal-Impacts-topic floor [Red Teaming Language Models to Reduce Harms](red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md), 2022-08-22, by **~6.2 months**). Anthropic-as-institutional-voice paper presented at **ACM FAccT '22** (arXiv:2202.07785; submitted 2022-02-15, revised 2022-10-03) articulating the **[predictability and surprise](../concepts/predictability-and-surprise.md)** thesis: large-scale pre-trained generative models exhibit *predictable loss* on broad training distributions as a function of scale (data, parameters, compute) yet *unpredictable specific capabilities and outputs*. The predictability-of-loss leg drives investment and rapid development; the unpredictability-of-capabilities leg makes responsible deployment hard. Two novel experiments illustrate harms from unpredictability; the paper closes with a list of interventions the AI community could adopt. The 30-author roster is largely identical to Anthropic's other 2022 papers (the same Ganguli / Hernandez / Lovitt / Henighan / Mann / Askell / Bai / Joseph / Kernion / Olsson / Amodei × 2 / Brown / Kaplan / McCandlish / Olah / Clark cluster) — placing this paper at the institutional-voice head of Anthropic's 2022 publication line.

## Key claims

- **Predictable losses, unpredictable capabilities.** Scaling laws make a model's average loss on a broad training distribution forecastable from scale; they do *not* forecast which specific capabilities (or specific harmful behaviors) will emerge at a given scale ([predictability-and-surprise-in-large-generative-models](predictability-and-surprise-in-large-generative-models.md)).
- **This asymmetry is the central governance challenge for large generative models.** Predictability of loss is what attracts investment and accelerates development cycles; unpredictability of behavior is what complicates pre-deployment harm prevention and post-deployment monitoring ([predictability-and-surprise-in-large-generative-models](predictability-and-surprise-in-large-generative-models.md)).
- **The combination produces socially harmful behavior.** The paper marshals examples from prior literature and real-world deployments alongside two novel experiments illustrating unpredictability-related harms ([predictability-and-surprise-in-large-generative-models](predictability-and-surprise-in-large-generative-models.md)).
- **The AI community has policy levers.** The paper concludes with a list of possible interventions to increase the chance large generative models have beneficial impact — Anthropic's earliest ingested *institutional voice on AI policy* and addressed explicitly to policymakers, technologists, and academics ([predictability-and-surprise-in-large-generative-models](predictability-and-surprise-in-large-generative-models.md)).

## Methods / setup

- **Literature review** of documented harmful behaviors in large generative models cited from prior work.
- **Two novel experiments** demonstrating unpredictability-related effects (specific designs are not enumerated on the Anthropic landing page; the full description lives in the companion arXiv paper, 2202.07785).
- **Analysis of developer incentives and deployment challenges** under the predictability/surprise asymmetry — connecting scaling-law predictability of loss to investment dynamics and behavioral unpredictability to harm-prevention difficulty.
- **Companion policy memo** published alongside the paper (Anthropic_PredictabilityAndSurprise.pdf) — first ingested Anthropic source paired with a standalone policy memo.

## Findings

- **Scaling behavior splits along the predictability/surprise axis.** Average loss on the training distribution behaves smoothly as compute / data / parameters scale up (predictable); individual capabilities and specific outputs can appear, change, or fail unpredictably at any given scale (surprise).
- **The asymmetry creates a governance problem, not only a research problem.** Even careful developers cannot fully anticipate how a deployed model will behave on the long tail of inputs; this is a property of how large generative models are trained, not a deficiency of any specific developer.
- **The same dynamics that make capability advances investable make their consequences hard to plan for.** The investment case rests on the predictable-loss leg, and the harm-prevention difficulty rests on the unpredictable-capability leg — they are not separable.

## Open questions / limitations

- **The two novel experiments are not enumerated on the landing page.** Specific experimental designs, results, and the precise unpredictability mechanism they target live in the arXiv paper, not in the publicly summarized form.
- **The specific list of recommended interventions is not enumerated on the landing page.** The paper concludes with a list — the items are deferred to the full text.
- **The paper frames the problem; it does not claim to resolve unpredictability.** The position is that capabilities-level unpredictability is a structural property of large generative models, and that the right response is institutional rather than the discovery of a forecasting technique.

## Connections

- **Wiki's new earliest ingested source overall** — predates [In-context Learning and Induction Heads](in-context-learning-and-induction-heads.md) (2022-03-08, Interpretability, the prior overall floor) by **22 days**. The two papers are roughly contemporaneous and conceptually complementary: induction heads is the wiki's earliest *mechanistic* explanation of an emergent capability (in-context learning), and this paper is the wiki's earliest *policy / societal-impacts framing* of why emergent capabilities are governance-relevant. Substantial author overlap — Olsson, Elhage, Nanda, Joseph, DasSarma, Henighan, Mann, Askell, Bai, Chen, Conerly, Drain, Ganguli, Hatfield-Dodds, Hernandez, Johnston, Jones, Kernion, Lovitt, Ndousse, Amodei × 2, Brown, Clark, Kaplan, McCandlish, Olah appear on both bylines.
- **Wiki's new earliest ingested Societal-Impacts-topic source** — predates the prior topic floor [Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned](red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) (2022-08-22) by **~6.2 months**. The two papers anchor the topic at its two methodological poles: this paper is the *institutional / framing* anchor; the red-teaming paper is the *empirical / methodology* anchor.
- **Methodological ancestor of Anthropic's later forecasting-rare-behaviors line.** The "unpredictable specific capabilities" framing prefigures [Forecasting rare language model behaviors](forecasting-rare-behaviors.md) (2025-02-25), which proposes a *quantitative* power-law extrapolation method for the exact problem this paper names qualitatively. The [statistical approach to model evaluations](statistical-approach-to-model-evals.md) (2024-11-19) addresses the measurement-statistics side of the same gap.
- **Conceptual ancestor of the red-teaming methodology line.** Red teaming, [model-written evaluations](model-written-evaluations.md), [Petri](../entities/petri.md), [Bloom](../entities/bloom.md), and the [Frontier Red Team](../entities/frontier-red-team.md) franchise are all operational responses to the same problem this paper names: *we cannot list a model's capabilities in advance, therefore we must adversarially probe the deployed thing*.
- **Founding source for the [predictability-and-surprise](../concepts/predictability-and-surprise.md) concept page** — the paper's central framing.
- **Institutional-voice predecessor of [The Anthropic Institute](../entities/the-anthropic-institute.md) agenda.** This 2022-02-15 policy-memo-pairing paper, jointly authored by the founding cohort and presented at FAccT '22, is the wiki's earliest ingested Anthropic source aimed at *policymakers and the broader AI community* rather than at a research subfield — Anthropic's earliest published act in its institutional-voice register, four years before [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md) (2026-05-07) formalizes the same register as a standing research agenda.
- **Same-author-cluster sibling of the founding 2022 alignment and interpretability papers.** The 30-author roster overlaps near-completely with [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md) (2022-04-12, Alignment), [Scaling Laws and Interpretability of Learning from Repeated Data](scaling-laws-and-interpretability-of-learning-from-repeated-data.md) (2022-05-21, Interpretability), and [In-context Learning and Induction Heads](in-context-learning-and-induction-heads.md) (2022-03-08, Interpretability). The four papers together form Anthropic's 2022 Q1–Q2 institutional debut: policy framing (this paper), mechanistic interpretability (induction heads), training methodology (RLHF), and scaling-laws diagnostics (repeated-data scaling laws).
