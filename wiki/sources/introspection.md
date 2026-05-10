---
type: source
title: "Signs of introspection in large language models"
slug: introspection
url: https://www.anthropic.com/research/introspection
published: 2025-10-29
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Interpretability
authors: not listed
sources: [introspection]
tags: [interpretability, introspection, concept-injection, activation-steering, evaluation-awareness]
---

# Signs of introspection in large language models

## TL;DR

Anthropic presents evidence that [Claude](../entities/claude.md) models — particularly Opus 4 and 4.1 — exhibit limited but real **introspective awareness** of their own internal states. Using a **concept-injection** technique (insert an interpretability-derived activation pattern into an unrelated context, then ask the model to report what it notices), researchers show models can sometimes detect injections *before* mentioning the concept verbally and can modulate internal representations under explicit instructions. The signal is "highly unreliable and limited in scope" — Opus 4.1 reports the injected concept correctly only ~20% of the time — but it survives controls designed to rule out post-hoc confabulation. Post-trained models (especially "helpful-only" variants) outperform base models, and stronger models outperform weaker ones — i.e., introspective ability is **post-training-dependent**, not a pretraining emergent ([introspection](introspection.md)).

## Key claims

- Current [Claude](../entities/claude.md) models show some — but limited — introspective awareness of their own internal representations ([introspection](introspection.md)).
- Models can exert top-down control over their internal representations: instructing or incentivizing the model to "think about X" produces measurable activation differences vs. "don't think about X" ([introspection](introspection.md)).
- The capability scales with model sophistication and **requires post-training**: base pretrained models do worse than instruction-tuned variants, and "helpful-only" post-training variants outperform standard post-training ([introspection](introspection.md)).
- Most introspective demonstrations *fail* — Claude Opus 4.1 reports an injected concept correctly only **~20%** of the time ([introspection](introspection.md)).
- The findings do not bear on whether models are conscious in the philosophical sense; they characterize **access** to internal state available for verbal report ([introspection](introspection.md)).

## Methods / setup

The paper uses three experimental probes built on the same primitive — locate an interpretability-derived neural activity pattern for a concept, then manipulate it.

- **Concept injection.** Identify a neural activity pattern representing a specific concept (e.g., "all caps"), then inject that pattern into an unrelated context. The critical measurement is whether the model flags the anomaly *before* mentioning the concept in its output, indicating internal anomaly detection rather than mere output-pattern-matching.
- **Prefilled-output detection.** Force the model to produce a nonsensical word ("bread" in an art discussion), then ask whether it was intentional. Researchers retroactively inject the concept's activation pattern into earlier positions and observe whether the model's *judgment of intentionality* shifts — a probe of whether the model is consulting an internal "intention" representation rather than merely comparing prompt to output.
- **Internal-representation control.** Instruct or incentivize the model to think about specific concepts; measure activation differences between "think about X" and "don't think about X." Differences are measurable in both conditions.

Models tested span Claude 3, 3.5, 4, and 4.1 (Opus, Sonnet, Haiku variants), plus base pretrained models and post-training variants including a "helpful-only" variant.

## Findings

- **Detection performance.** [Claude](../entities/claude.md) **Opus 4.1** correctly identifies injected concepts at roughly **20%** success. Detection is highly sensitive to injection strength: too weak → misses; too strong → hallucinates the concept everywhere ([introspection](introspection.md)).
- **Pre-articulation detection.** In some cases the model recognizes the injection *before even mentioning* the concept in its output — i.e., the report is grounded in an internal anomaly signal rather than retrospective rationalization of the produced text ([introspection](introspection.md)).
- **Intentionality judgment shifts under retroactive injection.** When concept representations are injected at earlier positions to "explain" a prefilled nonsensical output, the model updates its judgment about whether the output was intentional — evidence the model is consulting internal representations rather than just comparing prompt to output ([introspection](introspection.md)).
- **Top-down control of internal state.** Both explicit instructions and incentive structures produce measurable activation differences between think-about-X vs. don't-think-about-X conditions ([introspection](introspection.md)).
- **Capability scaling.** Stronger models perform better; **post-training is required** (base models do worse); **"helpful-only" post-training variants outperform standard post-training** on these tasks ([introspection](introspection.md)).
- **Failure modes.** Missed detections, hallucinated concepts when injection strength is too high, and confabulation — all highly context-dependent and inconsistent ([introspection](introspection.md)).

## Open questions / limitations

- **Mechanism unknown.** How introspection actually operates at the neural level — what circuits generate the report — remains uncharacterized. Anthropic offers candidate hypotheses (anomaly detection on activation patterns, attention-mechanism comparison of intended vs. actual outputs) but does not localize them ([introspection](introspection.md)).
- **Generalization unknown.** Findings have been demonstrated on Claude; whether the same patterns hold for non-Claude models is open ([introspection](introspection.md)).
- **Validation gap.** No independent method yet exists to *cleanly distinguish* genuine introspection from confabulation that happens to produce the right answer.
- **No consciousness inference.** The work explicitly disclaims any conclusion about phenomenal consciousness. The framing is **access consciousness** in the analytic-philosophy sense — information available for reasoning and verbal report ([introspection](introspection.md)).
- **Concept-vector semantics.** Precise semantic content of the injected representations remains uncertain; the technique inherits this open question from prior activation-steering work.
- **Scaling story incomplete.** Why Opus 4 and 4.1 outperform other variants is not fully explained ([introspection](introspection.md)).

## Connections

- **Same activation-manipulation primitive as the named-direction interpretability line.** Concept injection here uses the same "identify a direction, then push activations along it" move as [emotion vectors](../concepts/emotion-vectors.md) ([emotion-concepts-function](emotion-concepts-function.md)) and the [Assistant Axis](../concepts/assistant-axis.md) ([assistant-axis](assistant-axis.md)). The difference is the dependent variable: prior work measures *behavioral* effects (blackmail rate, harmful-compliance rate); introspection work measures the model's own *self-report* about the injection.
- **Sibling probe of hidden internal state with [Natural Language Autoencoders](../concepts/natural-language-autoencoders.md).** Both papers show that internal Claude state contains structure not visible in the verbal output — NLAs surface "evaluation awareness" the model never verbalizes ([natural-language-autoencoders](natural-language-autoencoders.md)); introspection shows the model can sometimes verbalize injected concepts before they appear in the output. NLAs read activations from outside; introspection asks the model to read them from inside.
- Sits inside the [Interpretability](../topics/interpretability.md) topic.
- Original full-length write-up: transformer-circuits.pub/2025/introspection/.
