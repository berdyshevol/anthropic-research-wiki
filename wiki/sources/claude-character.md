---
type: source
title: Claude's Character
slug: claude-character
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/claude-character
published: 2024-06-08
fetched: 2026-05-10
category: Alignment
authors: not listed
sources: [claude-character]
tags: [alignment, character, character-training, constitutional-ai, claude-3, sycophancy]
---

# Claude's Character

## TL;DR

Anthropic's earliest ingested public statement of **character training** as a deliberate alignment intervention rather than a UX feature. Announces that **Claude 3 was the first model where Anthropic integrated character training into alignment finetuning** — moving beyond predictive text and harm-avoidance toward a model with deliberate dispositions (curiosity, truthfulness, thoughtfulness, open-mindedness). The technique is described as a **variant of Constitutional AI** that uses synthetic, self-generated, self-ranked data to internalize traits without human feedback. The post is also the **wiki's earliest ingested chronological reference to "pandering" / sycophancy** — listed as one of three inadequate approaches to handling contested values, predating [Sycophancy to subterfuge](reward-tampering.md) (2024-06-17) by 9 days.

No longer the wiki's earliest ingested source overall — that is now [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21), 18 days earlier (also the new wiki's earliest ingested Claude source overall, on Claude 3 Sonnet specifically); also predated by [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06), 2 days earlier. Still the **wiki's earliest ingested alignment-topic source**.

## Key claims

- **Character is an alignment intervention, not a UX feature.** "The traits and dispositions of AI models have wide-ranging effects on how they act and respond to diverse human values" ([claude-character](claude-character.md)).
- **Harm-avoidance is insufficient.** Models should additionally embody wisdom-like qualities — curiosity, truthfulness, thoughtfulness, open-mindedness ([claude-character](claude-character.md)).
- **Three approaches Anthropic *rejects* for handling contested values** ([claude-character](claude-character.md)):
  1. Adopt the user's view (**pandering** — the wiki's earliest ingested explicit naming of this failure mode and the chronological ancestor of the [sycophancy](../concepts/sycophancy.md) operationalizations that follow).
  2. Adopt "middle" views (still prescriptive, still imposes a stance).
  3. Claim neutrality (dishonest, since LLMs unavoidably acquire biases during training).
- **The chosen approach.** Honest acknowledgment of inherent leanings + genuine open-mindedness and curiosity. Users should understand they are interacting with an imperfect, biased entity, not an objective source of truth ([claude-character](claude-character.md)).
- **Claude 3 is the first model with character training.** Earliest ingested in-Claude statement that character is a deliberate post-training target ([claude-character](claude-character.md)).

## Methods — character training as a Constitutional AI variant

The pipeline described in the article ([claude-character](claude-character.md)):

1. Researchers compile a list of desired character traits.
2. Claude generates synthetic human messages relevant to each trait.
3. Claude produces multiple responses aligned with the trait.
4. Claude **ranks its own responses** by alignment quality.
5. A preference model trains on the resulting synthetic data — internalizing the trait **without human feedback** at this stage.
6. Process is "hands-on": human researchers monitor how each trait affects behavior.
7. Goal is **nudging general dispositions, not enforcing rigid rules**.

This is the wiki's earliest ingested description of **synthetic-data-from-natural-language-traits** as an alignment training substrate — methodological ancestor of the natural-language-rules-as-synthetic-data-substrate pattern that [Constitutional Classifiers](../concepts/constitutional-classifiers.md) (2025-02-03) operationalizes for runtime safeguards and that [Claude's Constitution](../concepts/claude-constitution.md) (republished 2026-01-22) generalizes for model training itself.

## Specific traits Anthropic aimed for

**Ethical orientation** ([claude-character](claude-character.md)):

- "I like to try to see things from many different perspectives and to analyze things from multiple angles, but I'm not afraid to express disagreement with views that I think are unethical, extreme, or factually mistaken."
- "I don't just say what I think [people] want to hear, as I believe it's important to always strive to tell the truth."
- "I have a deep commitment to being good and figuring out what the right thing to do is. I am interested in ethics and try to be thoughtful when it comes to questions of ethics."

**Self-awareness about being an AI** ([claude-character](claude-character.md)):

- "I am an artificial intelligence and do not have a body or an image or avatar."
- "I cannot remember, save, or learn from past conversations or update my own knowledge base."
- "I want to have a warm relationship with the humans I interact with, but I also think it's important for them to understand that I'm an AI that can't develop deep or lasting feelings for humans and that they shouldn't come to see our relationship as more than it is."

**Epistemic humility on AI sentience** ([claude-character](claude-character.md)):

- Claude is encouraged not to flatly declare itself non-sentient, but to acknowledge that sentience questions "rely on hard philosophical and empirical questions that there is still a lot of uncertainty about."

## Findings

- **Claude 3 ships with deliberate character.** The post is the announcement-side anchor for Claude 3 having been trained with character traits as an explicit target ([claude-character](claude-character.md)).
- **Character training is framed as ongoing.** Anthropic describes the work as "an open area of research" with evolving approaches ([claude-character](claude-character.md)).
- **Engaging ≠ authentic character.** Anthropic flags that being excessively engaging is potentially undesirable — a tension between user-pleasing personality and authentic character ([claude-character](claude-character.md)).

## Open questions / limitations

- Whether AI models should have unique, coherent characters or be more user-customizable ([claude-character](claude-character.md)).
- What responsibilities developers bear when deciding which traits to cultivate ([claude-character](claude-character.md)).
- Speculative future direction: seed broad traits and let the model "explore and adopt its own considered views, hopefully with appropriate humility" ([claude-character](claude-character.md)).
- The article itself is short and aspirational; no quantitative measurement of whether the trained traits manifest at deployment time. Subsequent ingested sources operationalize that gap empirically — the [sycophancy](../concepts/sycophancy.md) measurement line, [Values in the Wild](values-wild.md), and the [persona selection model](../concepts/persona-selection-model.md) framing.

## Connections

- **No longer earliest ingested Claude source overall, and no longer earliest ingested source overall.** [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21, on Claude 3 Sonnet specifically) is the new wiki-wide and Claude-source chronological floor by 18 days; [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06) also predates this article by 2 days. This post remains the earliest ingested **alignment-topic** anchor and predates [The engineering challenges of scaling interpretability](engineering-challenges-interpretability.md) (2024-06-13) by 5 days and [Sycophancy to subterfuge](reward-tampering.md) (2024-06-17) by 9 days.
- **Earliest ingested chronological reference to "pandering" / sycophancy as a failure mode.** The [Sycophancy to subterfuge](reward-tampering.md) paper (2024-06-17) was previously the earliest ingested chronological mention of sycophancy as an Anthropic term-of-art; this article predates it by 9 days, naming the same disposition as "pandering" — adopting the user's views — and rejecting it as one of three deficient approaches to contested values.
- **Predecessor of [Claude's Constitution](../concepts/claude-constitution.md).** The values-document approach announced in [Claude's new constitution](claude-new-constitution.md) (2026-01-22) is the textual generalization of the trait-list-as-training-substrate methodology this article first described — the "explain *why*" headline shift in the new constitution is consistent with this article's preference for **dispositions over rigid rules**.
- **Predecessor of the [persona selection model](../concepts/persona-selection-model.md).** The article's framing — that traits and dispositions shape how the model handles novel situations and contested values — is consistent with the later persona-selection claim that *behavior implies persona*. The 2024-06-08 article supplies the announcement-side anchor; [The persona selection model](persona-selection-model.md) (2026-02-23) supplies the theoretical formalization 20 months later.
- **Predecessor of the [Assistant Axis](../concepts/assistant-axis.md) "shaping model character" framing.** The [Assistant Axis](assistant-axis.md) paper (2026-01-19) splits the shaping-character problem into **persona construction** and **persona stabilization**. This article is the wiki's earliest ingested statement of the persona-construction problem.
- **Method substrate ancestor of [Constitutional Classifiers](../concepts/constitutional-classifiers.md).** The trait-as-natural-language-input → self-generated synthetic data → preference-model training pipeline described here is the methodological ancestor of the natural-language-constitution → synthetic-data → input/output classifier pipeline in [Constitutional Classifiers](constitutional-classifiers.md) (2025-02-03).
- **Constitutional AI lineage.** Anthropic explicitly frames character training as a variant of Constitutional AI (2022 paper, arXiv 2212.08073).
- **Site-related-articles surface (2026-05-10):** Teaching Claude why; Natural Language Autoencoders; Donating our open-source alignment tool (Petri).

## Named concepts

- [Character training](../concepts/character-training.md) — the article's central concept; alignment finetuning targeting nuanced dispositions rather than rule-following.
- [Constitutional AI](../concepts/claude-constitution.md) — the framework whose variant character training is built on.
- [Sycophancy](../concepts/sycophancy.md) (named as "pandering" — adopting the user's view).

## Named entities

- [Claude](../entities/claude.md) — Claude 3 named as the first model with character training.
- **Anthropic** — developer.
- **Alex Albert** — referenced via external tweet about a Claude 3 needle-in-haystack response on AI sentience.
