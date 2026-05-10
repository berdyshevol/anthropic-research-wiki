---
type: source
title: "Language Models (Mostly) Know What They Know"
slug: language-models-mostly-know-what-they-know
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/language-models-mostly-know-what-they-know
published: 2022-07-11
category: Alignment
authors: not listed on the article page (companion arXiv preprint 2207.05221)
sources: [language-models-mostly-know-what-they-know]
tags: [alignment, honesty, calibration, self-evaluation]
---

# Language Models (Mostly) Know What They Know

The Anthropic /research/ landing page summarizes a companion paper at [arXiv 2207.05221](https://arxiv.org/abs/2207.05221). Authors are not listed on the landing page itself.

## TL;DR

Studies whether large language models can accurately assess the validity of their own claims and predict which questions they can answer correctly. Introduces two self-evaluation primitives — **P(True)** (probability that a proposed answer is correct) and **P(IK)** (probability the model knows the answer, predicted without reference to a specific candidate) — and reports that **larger models are well-calibrated** on diverse multiple-choice and true/false questions when properly formatted, that **P(True) shows encouraging calibration across multiple task types**, and that **P(IK) generalizes across tasks only partially**. Framed as "groundwork for training more honest models, and for investigating how honesty generalizes to cases where models are trained on objectives other than the imitation of human writing."

## Key claims

- **Calibration scales with model size on diverse multiple-choice and true/false questions**, when questions are properly formatted.
- **P(True)** — the model's probability that a proposed answer is correct — is calibrated and useful across multiple task types.
- **P(IK)** — "probability that I know the answer" — can be trained without reference to a specific proposed answer, and partially generalizes across tasks.
- **P(IK) probabilities increase appropriately when relevant source materials or hints are provided.**
- **Self-evaluation improves when models review multiple samples before validation** rather than committing to a single proposed answer.
- The research is framed explicitly as **groundwork for training more honest models** and for investigating how honesty generalizes under non-imitation training objectives ([language-models-mostly-know-what-they-know](language-models-mostly-know-what-they-know.md)).

## Methods / setup

- **Calibration measurement** on diverse multiple-choice and true/false questions; "properly formatted" prompts as a precondition.
- **P(True) measurement** on open-ended sampling tasks: models propose answers, then evaluate the probability that each proposed answer is correct.
- **P(IK) training**: training the model to predict a confidence score *without* reference to a specific proposed answer — i.e., asking the model how likely it would be to know the answer, rather than how likely a specific answer is to be correct.
- **Scaling analysis**: behavior as a function of model size, on the Claude-precursor Anthropic model family used in 2022.
- **Multi-sample self-evaluation**: letting the model see several candidate completions before producing a P(True) judgement.

(Specific model identifiers and per-task numerical breakdowns are deferred to the companion arXiv paper; the article-page surface communicates the qualitative shape only.)

## Findings

- **Encouraging performance and calibration for P(True) across multiple task types.**
- **P(IK) calibration is partial on new tasks** — models can be trained to predict their own knowledge but generalization across tasks is incomplete.
- **Self-evaluation improves with multi-sample inspection** — reviewing several samples before validating outperforms single-pass validation.
- **P(IK) is responsive to relevant context** — provision of source materials and hints raises P(IK) appropriately.

## Open questions / limitations

- **P(IK) generalization across tasks is partial, not complete** — flagged on the landing page as a constraint on present-day self-knowledge.
- **How honesty generalizes under non-imitation training objectives** is named as the open follow-up direction: *"groundwork for training more honest models, and for investigating how honesty generalizes to cases where models are trained on objectives other than the imitation of human writing."*
- **Article-page surface is qualitative** — companion arXiv paper carries quantitative per-task and per-scale results; this wiki entry summarizes the landing-page shape only.

## Connections

- **Wiki's new earliest ingested Alignment-topic source** (no longer the wiki's earliest ingested source overall — that is now [Softmax Linear Units](softmax-linear-units.md), 2022-06-17, Interpretability, **24 days earlier**, the Elhage-et-al. architectural-interpretability-intervention paper that introduces the **superposition hypothesis** as a working framework ~3 months before its formal naming in *Toy Models of Superposition*). Predates the prior overall floor [Red Teaming Language Models to Reduce Harms](red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) (2022-08-22, Societal Impacts) by **42 days**; predates the prior Alignment-topic floor [Measuring Progress on Scalable Oversight for Large Language Models](measuring-progress-on-scalable-oversight-for-large-language-models.md) (2022-11-04) by **~3.8 months**; predates the prior Interpretability-topic floor [Toy Models of Superposition](toy-models-of-superposition.md) (2022-09-14) by **65 days**; predates the founding [Constitutional AI: Harmlessness from AI Feedback](constitutional-ai-harmlessness-from-ai-feedback.md) (2022-12-15) by **~5.1 months**; predates [Discovering Language Model Behaviors with Model-Written Evaluations](discovering-language-model-behaviors-with-model-written-evaluations.md) (2022-12-19) by **~5.3 months**.
- **Founding ingested wiki source on [self-evaluation](../concepts/self-evaluation.md)** as a load-bearing alignment-relevant property — the P(True) / P(IK) vocabulary the rest of the wiki's honesty / calibration line later draws from. The **chain-of-thought-faithfulness** line ([measuring-faithfulness-in-chain-of-thought-reasoning](measuring-faithfulness-in-chain-of-thought-reasoning.md), 2023-07-18, ~12 months later) measures a related but distinct property — whether *the stated reasoning* faithfully reflects the model's actual decision process — rather than whether the model knows the probability its answer is correct; the two threads converge on the broader question of **honest reporting of internal state**, which the [introspection](../concepts/introspection.md) line ([introspection](../sources/introspection.md), 2025-10-29, ~3.3 years later) names directly.
- **Predates the founding [Constitutional AI](../concepts/constitutional-ai.md) paper by ~5 months** and the founding [Model-Written Evaluations](../concepts/model-written-evaluations.md) paper by ~5.3 months — i.e., the **self-evaluation primitives are introduced before the constitutional-AI training method and before the LM-generated evaluation pipeline** the rest of the topic builds on.
- **Same-author-cohort sibling of the early 2022 Anthropic alignment papers** (the article does not list authors on the landing page; the companion arXiv 2207.05221 paper is the source-of-record).
- Predecessor of the broader **honesty research program** that recurs across [Claude's Character](claude-character.md) (2024-06-08; "honesty" as a Claude trait), [Claude's Constitution](../concepts/claude-constitution.md) ("broadly ethical (honest, avoiding harm)" as the second of four prioritized properties), and the chain-of-thought-faithfulness / introspection / alignment-audit measurement lines.

> Background (not from sources): the paper is widely cited in the external literature as the founding "P(True) / P(IK)" reference and is one of the load-bearing predecessors of later **selective-prediction** and **uncertainty-quantification** lines in LLM research. The wiki summary above stays inside what the Anthropic landing page reports.
