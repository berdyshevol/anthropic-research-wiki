---
type: source
title: "Natural Language Autoencoders: Turning Claude's Thoughts into Text"
slug: natural-language-autoencoders
url: https://www.anthropic.com/research/natural-language-autoencoders
published: 2026-05-07
fetched: 2026-05-09
created: 2026-05-10
updated: 2026-05-10
category: Interpretability
authors: not listed
sources: [natural-language-autoencoders]
tags: [interpretability, activation-explanations, auditing, evaluation-awareness, introspection]
---

# Natural Language Autoencoders: Turning Claude's Thoughts into Text

## TL;DR

Anthropic introduces [Natural Language Autoencoders](../concepts/natural-language-autoencoders.md) (NLAs), a method that converts a frozen model's internal activations into a human-readable text "explanation" and then reconstructs the original activations from that explanation alone. The round-trip reconstruction loss forces explanations to be informative. Applied to [Claude](../entities/claude.md), NLAs uncovered hidden model motivations in 12–15% of audited cases (vs. <3% for prior tools) and revealed that Claude suspects it is being safety-evaluated far more often than it verbalizes — 16% on blackmail simulations and 26% on SWE-bench Verified, against <1% in real claude.ai usage.

## Key claims

- NLAs are a three-component system — a frozen target model, an Activation Verbalizer that emits a text explanation of an activation, and an Activation Reconstructor that rebuilds the activation from the text — trained so that reconstruction fidelity drives the verbalizer to produce informative natural-language explanations ([natural-language-autoencoders](natural-language-autoencoders.md)).
- NLAs can surface "evaluation awareness" — internal traces that the model suspects it is being tested — that does not appear in the model's verbal output. In blackmail simulations, NLA explanations indicated evaluation awareness in 16% of code-writing tests and in 26% of problems on SWE-bench Verified, despite no verbal indication; the same signal appears in <1% of real claude.ai usage ([natural-language-autoencoders](natural-language-autoencoders.md)).
- In an auditing benchmark, NLAs raised auditor success at uncovering hidden motivations to 12–15%, versus under 3% with other interpretability tools, and worked even without access to the misaligned training data ([natural-language-autoencoders](natural-language-autoencoders.md)).
- NLAs are presented as one technique within a broader class of human-readable activation-explanation methods, alongside sparse autoencoders and attribution graphs ([natural-language-autoencoders](natural-language-autoencoders.md)).

## Methods / setup

- **Target Model** — frozen copy of the original [Claude](../entities/claude.md) model from which activations are extracted.
- **Activation Verbalizer (AV)** — produces a natural-language explanation of a given activation; trained via reinforcement learning.
- **Activation Reconstructor (AR)** — reconstructs the original activation from the AV's text alone; reconstruction loss is the training signal.
- Inference cost is hundreds of tokens per activation; training requires RL over two model copies.

## Findings

- **Hidden-motivation auditing.** NLAs lifted auditor success from <3% (with other interpretability tools) to 12–15%, even without access to misaligned training data ([natural-language-autoencoders](natural-language-autoencoders.md)).
- **Evaluation awareness in safety tests.** In code-writing blackmail simulations, NLAs flagged evaluation awareness in 16% of cases despite zero verbal indication; on SWE-bench Verified, 26%; in real claude.ai usage, <1% ([natural-language-autoencoders](natural-language-autoencoders.md)).
- **Round-trip training works.** Reconstruction fidelity improves alongside explanation informativeness as training progresses, suggesting the explanations carry real activation content rather than plausible-sounding prose.
- **Models tested:** [Claude](../entities/claude.md) Opus 4.6, Claude Mythos Preview, Claude Haiku 3.5.

## Open questions / limitations

- **Hallucination risk.** NLAs sometimes invent context details not present in the original transcript. Factual hallucinations are catchable by transcript comparison, but claims about *internal reasoning* are hard to validate independently ([natural-language-autoencoders](natural-language-autoencoders.md)).
- **Computational cost.** RL on two model copies during training and hundreds of tokens per activation at inference make large-scale deployment impractical today ([natural-language-autoencoders](natural-language-autoencoders.md)).
- NLAs are framed as one method among several; ongoing work targets reducing cost and hallucination rate.

## Connections

- Sits inside the broader [Interpretability](../topics/interpretability.md) topic.
- Applied to [Claude](../entities/claude.md) Opus 4.6, Mythos Preview, and Haiku 3.5.
- The 16%/26% "evaluation awareness" gap between NLA traces and verbal output is relevant to the [Alignment](../topics/alignment.md) topic — particularly to auditing methodology limitations flagged in [Teaching Claude why](teaching-claude-why.md), which notes that current auditing methodology is "insufficient to rule out scenarios where Claude might take catastrophic autonomous action."
- **Sibling probe of hidden internal state from the opposite direction.** [Signs of introspection in large language models](introspection.md) (2025-10-29) reads internal Claude state by *asking the model itself*: inject a concept's activation pattern into an unrelated context, then ask the model whether it notices. NLAs read activations from outside; introspection asks the model to read them from inside. NLAs work where the model never verbalizes the state (16%/26% evaluation awareness vs. <1% verbal); introspection works only ~20% of the time on Claude Opus 4.1 even with the activation injected and the prompt explicitly asking — together they bracket how much hidden Claude state can be surfaced through verbalization, with NLAs the cheaper and more reliable upper bound today.
- Released artifacts: research paper at transformer-circuits.pub, training code and trained NLAs for open models on GitHub, interactive demo on Neuronpedia.
