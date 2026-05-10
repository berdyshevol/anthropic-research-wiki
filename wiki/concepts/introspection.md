---
type: concept
title: Introspection (in language models)
slug: introspection
created: 2026-05-10
updated: 2026-05-10
sources: [introspection]
tags: [interpretability, introspection, self-report, concept-injection]
---

# Introspection (in language models)

Anthropic's working operationalization of "introspection" in a large language model: the ability to **monitor and verbally report on its own internal representations**. The framing is explicitly about **access consciousness** in the analytic-philosophy sense — information available for reasoning and verbal report — and disclaims any conclusion about phenomenal consciousness ([introspection](../sources/introspection.md)).

In Anthropic's [Claude](../entities/claude.md) models the capability exists but is "highly unreliable and limited in scope" — Claude Opus 4.1 reports a covertly injected concept correctly only **~20%** of the time, and most demonstrations fail outright ([introspection](../sources/introspection.md)).

## What we know

### The core experimental primitive: concept injection

The paper's main probe is **concept injection** — locate an interpretability-derived activation pattern representing a specific concept (e.g., "all caps"), inject it into an unrelated context, and ask the model to report what it notices. The critical measurement is whether the model flags the anomaly *before* mentioning the concept verbally, distinguishing internal anomaly detection from output-pattern matching ([introspection](../sources/introspection.md)).

This re-uses the same activation-manipulation primitive as named-direction work like [emotion vectors](emotion-vectors.md) and the [Assistant Axis](assistant-axis.md). The difference is the dependent variable: those papers measure *behavioral* effects of steering (blackmail rate, harmful-compliance rate); the introspection probe measures whether the model's *own self-report* tracks the injection.

### Three experimental setups

- **Concept injection.** Inject a concept's activation pattern in an unrelated context; ask whether the model notices and what it notices ([introspection](../sources/introspection.md)).
- **Prefilled-output detection.** Force the model to produce a nonsensical word, then ask whether the output was intentional. Researchers retroactively inject a concept's activation at earlier positions and observe whether the model's *intentionality judgment* shifts — evidence the model is consulting an internal "intention" representation rather than just comparing prompt to output ([introspection](../sources/introspection.md)).
- **Internal-representation control.** Instruct or incentivize the model to think about a concept; measure activation differences between "think about X" and "don't think about X." Both conditions produce measurable differences ([introspection](../sources/introspection.md)).

### Key findings

- **~20% success on concept identification** on [Claude](../entities/claude.md) Opus 4.1 — most attempts fail ([introspection](../sources/introspection.md)).
- **Pre-articulation detection.** In some cases the model recognizes the injection before mentioning the concept in its output — the report appears grounded in an internal anomaly signal rather than retrospective rationalization ([introspection](../sources/introspection.md)).
- **Intentionality judgment shifts under retroactive injection.** Models update their judgment about whether a prefilled output was intentional when the concept's activation is injected earlier — evidence of consulting internal representations rather than only the produced text ([introspection](../sources/introspection.md)).
- **Top-down control.** Activation differences are measurable between "think about X" and "don't think about X" conditions, under both explicit instructions and incentive structures ([introspection](../sources/introspection.md)).
- **Highly sensitive to injection strength.** Too weak → no detection; too strong → hallucinated concept everywhere ([introspection](../sources/introspection.md)).

### Capability scaling

- **Stronger models do better.** Capability scales with model sophistication; Opus 4 / 4.1 lead Anthropic's tested family ([introspection](../sources/introspection.md)).
- **Post-training is required.** Base pretrained models do worse than instruction-tuned variants ([introspection](../sources/introspection.md)).
- **"Helpful-only" post-training variants outperform standard post-training** on these tasks ([introspection](../sources/introspection.md)).

### Failure modes

- Missed detections.
- Hallucinated concepts when injection strength is too high.
- Confabulation — plausible-sounding self-reports that may not reflect any internal state.
- High context-dependence and inconsistency across runs ([introspection](../sources/introspection.md)).

## What this is *not*

- **Not a claim about consciousness.** The paper explicitly disclaims phenomenal-consciousness inferences; the operational target is access consciousness — information available for verbal report ([introspection](../sources/introspection.md)).
- **Not human-level introspection.** Anthropic explicitly states "we do not have evidence that current models can introspect in the same way, or to the same extent, that humans do" ([introspection](../sources/introspection.md)).
- **Not a verified mechanism.** Candidate hypotheses (activation-pattern anomaly detection; attention-mechanism comparison of intended vs. actual outputs) are speculative — the underlying circuits are not localized ([introspection](../sources/introspection.md)).

## Open questions

- **Mechanism.** What circuits actually generate introspective reports? ([introspection](../sources/introspection.md))
- **Validation.** How to cleanly distinguish genuine introspection from confabulation that happens to produce the right answer? ([introspection](../sources/introspection.md))
- **Generalization.** Do the same patterns hold for non-Claude models? ([introspection](../sources/introspection.md))
- **Scaling explanation.** Why Opus 4/4.1 outperform other variants is not fully explained ([introspection](../sources/introspection.md)).
- **Concept-vector semantics.** Precise semantic content of the injected representations remains uncertain — inherited from prior activation-steering work.

## Sources

- [Signs of introspection in large language models](../sources/introspection.md)

## Related

- Topic: [Interpretability](../topics/interpretability.md)
- Concept: [Emotion vectors](emotion-vectors.md) — same activation-manipulation primitive; behavioral dependent variable instead of self-report.
- Concept: [Assistant Axis](assistant-axis.md) — sibling named-direction work; steering as causal probe.
- Concept: [Natural language autoencoders](natural-language-autoencoders.md) — sibling probe of hidden internal state, reading activations from *outside*; introspection asks the model to read them from *inside*.
- Entity: [Claude](../entities/claude.md)
