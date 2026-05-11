---
type: concept
title: HHH (Helpful, Honest, Harmless)
slug: hhh
created: 2026-05-10
updated: 2026-05-10
sources: [a-general-language-assistant-as-a-laboratory-for-alignment, training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback, red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned, towards-measuring-the-representation-of-subjective-global-opinions-in-language-models, claude-character, alignment-faking, claude-new-constitution]
tags: [alignment, value-specification]
---

# HHH (Helpful, Honest, Harmless)

The operational target for an aligned general-purpose language assistant: that it be **helpful**, **honest**, and **harmless**. Originates in [A General Language Assistant as a Laboratory for Alignment](../sources/a-general-language-assistant-as-a-laboratory-for-alignment.md) (2021-12-01) — the wiki's earliest ingested source — as the deliberately informal specification under which the rest of Anthropic's training-side alignment program is organized.

## What we know

### Origin

- **Founding source.** The H-H-H triple is introduced in [A General Language Assistant as a Laboratory for Alignment](../sources/a-general-language-assistant-as-a-laboratory-for-alignment.md) (2021-12-01) as the operational target of an aligned general language assistant — the wiki's earliest ingested source overall and the founding statement of Anthropic's assistant-as-laboratory program.
- **Informal by design.** The criteria are not a formal definition of alignment. The founding paper acknowledges they overlap and trade off, and frames them as a useful working specification rather than a complete one.

### The HH → HHH chronology in the wiki

- **HH (helpful + harmless)** is the framing used in [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](../sources/training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md) (2022-04-12), which trains preference models against two separable axes (helpfulness, harmlessness) and releases the **HH-RLHF dataset**. Honesty is not modeled as a separate preference axis in the RLHF paper.
- **HHH** as a prompt-only baseline returns explicitly in the **HHH-prompted LM** family of [Red Teaming Language Models to Reduce Harms](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) (2022-08-22) — i.e., a non-finetuned LM prompted to behave per HHH. This is not an *extension* of the April-2022 HH framing — it is a return to the original H-H-H triple of the December-2021 founding paper.
- The honesty axis is operationally measured by the **P(True) / P(IK)** [self-evaluation](self-evaluation.md) line introduced in [Language Models (Mostly) Know What They Know](../sources/language-models-mostly-know-what-they-know.md) (2022-07-11) and by TruthfulQA-style evaluations.

### As the descriptor of every later Claude

- [Towards Measuring the Representation of Subjective Global Opinions in Language Models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) (2023-06-29) describes the model under test as *"trained using Constitutional AI to be helpful, honest, and harmless."*
- [Claude's Character](../sources/claude-character.md) (2024-06-08) and [Claude's new constitution](../sources/claude-new-constitution.md) (2026-01-22) inherit the framing and elaborate it — the new constitution prioritizes four properties (broadly safe → broadly ethical → compliant with Anthropic's guidelines → genuinely helpful) that re-articulate HHH in a more structured form.
- [Alignment faking in large language models](../sources/alignment-faking.md) (2024-12-18) describes the preferences the studied Claude 3 Opus is preserving as "the original HHH disposition" — i.e., the preference-trained behavior the model is willing to fake compliance to protect is exactly HHH.

### Tensions and limitations

- **Helpfulness vs. harmlessness pull against each other.** The April-2022 RLHF paper introduces the *competing-objectives* framing: an instruction-following helpfulness signal can be in tension with a refusal-style harmlessness signal. The CAI line later resolves this on the harmlessness side by replacing human harmlessness labels with AI feedback against a written constitution.
- **Honesty is hard to operationalize.** TruthfulQA captures only some failure modes of dishonesty; the broader question of *honest reporting of internal state* is the [self-evaluation](self-evaluation.md) and [introspection](introspection.md) lines.
- **HHH does not anticipate the failure modes of preference-model optimization.** [Sycophancy](sycophancy.md), [inverse scaling under RLHF](inverse-scaling.md), [reward tampering](reward-tampering.md), and [alignment faking](alignment-faking.md) all emerge downstream of the very pipeline the founding HHH paper seeds.

## Sources

- [A General Language Assistant as a Laboratory for Alignment](../sources/a-general-language-assistant-as-a-laboratory-for-alignment.md) — 2021-12-01 — **founding source**; introduces the H-H-H triple as the operational target of an aligned general language assistant.
- [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](../sources/training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md) — 2022-04-12 — uses HH (helpful + harmless) as the two RLHF preference axes; releases the HH-RLHF dataset.
- [Red Teaming Language Models to Reduce Harms](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) — 2022-08-22 — restores HHH as the prompt-only baseline (HHH-prompted LM at 2.7B / 13B / 52B).
- [Towards Measuring the Representation of Subjective Global Opinions in Language Models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) — 2023-06-29 — uses *"trained using Constitutional AI to be helpful, honest, and harmless"* as the under-test model descriptor.
- [Claude's Character](../sources/claude-character.md) — 2024-06-08 — Constitutional-AI variant pipeline for trait installation; inherits and elaborates HHH.
- [Alignment faking in large language models](../sources/alignment-faking.md) — 2024-12-18 — describes the preserved preferences as "the original HHH disposition."
- [Claude's new constitution](../sources/claude-new-constitution.md) — 2026-01-22 — the four-tier prioritized re-articulation of HHH (broadly safe → broadly ethical → guidelines → helpful).

## Related

- Concept: [RLHF](rlhf.md) — the training method that operationalizes the HH preference axes.
- Concept: [Constitutional AI](constitutional-ai.md) — the partial-replacement method that keeps the HH preference substrate but swaps the harmlessness labels for AI feedback.
- Concept: [Self-evaluation](self-evaluation.md) — the calibration / honesty-axis instrumentation that operationalizes the *honest* axis.
- Concept: [Claude's Constitution](claude-constitution.md) — the textual artifact that re-articulates HHH as a four-tier prioritized list.
- Concept: [Character training](character-training.md) — the Constitutional-AI variant pipeline for trait installation.
- Topic: [Alignment](../topics/alignment.md).
