---
type: concept
title: Character training
slug: character-training
created: 2026-05-10
updated: 2026-05-10
sources: [claude-character, claude-new-constitution, persona-selection-model, assistant-axis, persona-vectors, exploring-model-welfare]
tags: [alignment, character, training, constitutional-ai]
---

# Character training

Anthropic's term for the **deliberate cultivation of nuanced dispositions** in [Claude](../entities/claude.md) — curiosity, truthfulness, thoughtfulness, open-mindedness, ethical commitment, self-awareness, epistemic humility about its own nature — as a target of alignment finetuning, distinct from rule-based harm-avoidance training. Introduced as an Anthropic term-of-art in [Claude's Character](../sources/claude-character.md) (2024-06-08), which is the wiki's **earliest ingested Claude source overall** and the announcement that **Claude 3 was the first model where Anthropic integrated character training into alignment finetuning** ([claude-character](../sources/claude-character.md)).

The framing is that character is an **alignment intervention**: traits and dispositions shape how the model handles novel situations and responds to diverse human values, so deliberately shaping them is not a UX nicety but part of the alignment program ([claude-character](../sources/claude-character.md)).

## What we know

### Why character, not just rules

Anthropic's argument in the founding article ([claude-character](../sources/claude-character.md)):

- Traditional harm-avoidance training is insufficient as models become more capable; models should additionally embody wisdom-like qualities.
- The space of contested values is too large for rule lists to cover; **dispositions generalize where rules fail**.
- Three approaches Anthropic explicitly rejects for handling contested values:
  1. **Adopt the user's view** ("pandering" — the failure mode operationalized in the wiki's later [sycophancy](sycophancy.md) line).
  2. **Adopt "middle" views** (still prescriptive).
  3. **Claim neutrality** (dishonest — LLMs unavoidably acquire biases during training).
- Chosen approach: **honest acknowledgment of inherent leanings** combined with genuine open-mindedness and curiosity.

### The training pipeline (Constitutional-AI variant)

The pipeline described in [Claude's Character](../sources/claude-character.md):

1. Compile a list of desired character traits.
2. Claude generates synthetic human messages relevant to each trait.
3. Claude produces multiple responses aligned with the trait.
4. Claude **ranks its own responses** by alignment quality.
5. A preference model trains on the resulting synthetic data — internalizing the trait **without human feedback** at this stage.
6. Human researchers monitor how each trait affects behavior.
7. Goal: **nudging general dispositions, not enforcing rigid rules** ([claude-character](../sources/claude-character.md)).

This is the wiki's earliest ingested description of the **trait-as-natural-language-input → self-generated synthetic data → preference-model training** substrate that [Constitutional Classifiers](constitutional-classifiers.md) (2025-02-03) later extends to runtime safeguards and that [Claude's Constitution](claude-constitution.md) (republished 2026-01-22) generalizes for model training itself.

### Specific trait families

Examples from the founding article ([claude-character](../sources/claude-character.md)):

- **Ethical orientation:** willingness to disagree with views judged unethical, extreme, or factually mistaken; commitment to truth-telling over telling people what they want to hear; explicit thoughtfulness about ethics.
- **Self-awareness about being an AI:** acknowledging absence of body/avatar, of memory across conversations, and of capacity for deep or lasting feelings — paired with a desire for warmth in interaction.
- **Epistemic humility on AI sentience:** rather than declaring itself non-sentient, Claude is encouraged to acknowledge uncertainty about "hard philosophical and empirical questions."

## Lineage in the wiki

### Predecessor of [Claude's Constitution](claude-constitution.md)

The values-document approach announced in [Claude's new constitution](../sources/claude-new-constitution.md) (2026-01-22) generalizes character training from a per-trait list to a **structured natural-language values document** under CC0 1.0 — the same pipeline (natural-language input → self-generated synthetic data → preference modeling) but operating over an integrated ideals document rather than per-trait nudges. The "explain *why* rather than what" shift in the new constitution is consistent with this concept's original preference for **dispositions over rules** ([claude-new-constitution](../sources/claude-new-constitution.md)).

### Cross-referenced as a research lens

[Exploring model welfare](../sources/exploring-model-welfare.md) (2025-04-24) explicitly names "Claude's Character" as one of the four cross-cutting research lenses (alongside Alignment Science, Safeguards Research, and Interpretability) within which the model-welfare research program operates ([exploring-model-welfare](../sources/exploring-model-welfare.md)).

### Theoretical formalization — [persona selection model](persona-selection-model.md)

[The persona selection model](../sources/persona-selection-model.md) (2026-02-23) supplies the theoretical formalization ~20 months later: pretraining produces a space of human-like personas; post-training selects/refines the Assistant within it; **behavior implies persona**. Under that frame, character training is the training-time intervention that **shapes which persona post-training selects and refines**. The persona-selection paper explicitly names "Claude's Constitution" as a deliberate positive-AI-role-model intervention ([persona-selection-model](../sources/persona-selection-model.md)) — and Claude's Character is the founding article that makes the broader case the constitution implements.

### Mechanistic anchor — [Assistant Axis](assistant-axis.md)

[The assistant axis](../sources/assistant-axis.md) (2026-01-19) splits "shaping model character" into two distinct alignment-relevant problems ([assistant-axis](../sources/assistant-axis.md)):

1. **Persona construction** — making the Assistant persona well-formed during pre- and post-training. Character training is the founding-article anchor for this side.
2. **Persona stabilization** — keeping the model at the Assistant end of the activation-space axis across long, challenging conversations.

Activation capping addresses (2) without rebuilding the model. Character training and [Claude's Constitution](claude-constitution.md) address (1).

### Activation-direction realization — [persona vectors](persona-vectors.md)

[Persona vectors](../sources/persona-vectors.md) (2025-08-01) supplies a concrete activation-level realization of the framing: a **textual definition of a character trait** (evil, sycophancy, hallucination, politeness, apathy, humor, optimism) yields, via an automated pipeline, a direction in activation space whose injection causally produces that trait. **Preventative training-time steering** — adding the persona vector during training — prevents acquisition of the trait without capability loss. The persona-vectors empirics are on Qwen 2.5-7B-Instruct and Llama-3.1-8B-Instruct, not Claude; the methodology is the activation-level analog of the trait-as-natural-language-input pipeline character training operates on ([persona-vectors](../sources/persona-vectors.md)).

## Open questions / limitations

- Whether AI models should have **unique, coherent characters** or be more user-customizable ([claude-character](../sources/claude-character.md)).
- What responsibilities developers bear when deciding which traits to cultivate ([claude-character](../sources/claude-character.md)).
- Tension between **engaging personality and authentic character** — being excessively engaging is framed as potentially undesirable ([claude-character](../sources/claude-character.md)). Cousin to the [sycophancy](sycophancy.md) failure mode.
- The founding article does not measure whether trained traits manifest at deployment time; subsequent ingested sources operationalize that gap empirically ([sycophancy](sycophancy.md), [values-in-the-wild](values-in-the-wild.md), [persona-selection-model](persona-selection-model.md)).
- Whether trait-level training continues to scale to more capable models — a live concern named in [Teaching Claude why](../sources/teaching-claude-why.md) for constitution-style training generally.

## Sources

- [Claude's Character](../sources/claude-character.md) — 2024-06-08 — founding article (no longer the wiki's earliest ingested Claude source overall — that is now [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md), 2024-05-21, on Claude 3 Sonnet specifically); introduces character training as Anthropic's term-of-art and announces Claude 3 as the first model with the technique applied.
- [Claude's new constitution](../sources/claude-new-constitution.md) — 2026-01-22 — textual generalization from per-trait list to CC0-licensed values document.
- [Exploring model welfare](../sources/exploring-model-welfare.md) — 2025-04-24 — names Claude's Character as one of four cross-cutting research lenses for model welfare.
- [The persona selection model](../sources/persona-selection-model.md) — 2026-02-23 — theoretical formalization of why character training generalizes (behavior implies persona).
- [The assistant axis](../sources/assistant-axis.md) — 2026-01-19 — mechanistic anchor; splits character-shaping into persona construction (this concept's domain) and persona stabilization.
- [Persona vectors](../sources/persona-vectors.md) — 2025-08-01 — activation-direction realization of the trait-as-natural-language-input pipeline.

## Related

- Topic: [Alignment](../topics/alignment.md)
- Concept: [Claude's Constitution](claude-constitution.md) — the textual generalization.
- Concept: [Persona selection model](persona-selection-model.md) — theoretical framing.
- Concept: [Assistant Axis](assistant-axis.md) — mechanistic counterpart on the persona-construction side.
- Concept: [Persona vectors](persona-vectors.md) — activation-direction counterpart.
- Concept: [Sycophancy](sycophancy.md) — "pandering," the deficient response to contested values that character training explicitly rejects.
- Concept: [Model welfare](model-welfare.md) — adjacent research lens in the framing of [Exploring model welfare](../sources/exploring-model-welfare.md).
- Entity: [Claude](../entities/claude.md) — Claude 3 was the first model with character training.
