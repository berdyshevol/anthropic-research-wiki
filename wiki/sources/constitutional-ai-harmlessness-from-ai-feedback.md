---
type: source
title: "Constitutional AI: Harmlessness from AI Feedback"
slug: constitutional-ai-harmlessness-from-ai-feedback
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/constitutional-ai-harmlessness-from-ai-feedback
published: 2022-12-15
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page (companion arXiv preprint 2212.08073)
sources: [constitutional-ai-harmlessness-from-ai-feedback]
tags: [alignment, constitutional-ai, rlaif, chain-of-thought, training-method]
---

# Constitutional AI: Harmlessness from AI Feedback

## TL;DR

The founding Anthropic paper on the [Constitutional AI](../concepts/constitutional-ai.md) (CAI) training method — train an AI assistant to be harmless by having models **critique and revise their own outputs against a written list of principles** (a *constitution*) and then use AI-generated preference labels in place of human harmlessness labels for the RL step (**RLAIF — Reinforcement Learning from AI Feedback**). The result is an assistant that engages thoughtfully with harmful queries by explaining objections rather than reflexively refusing, achieved "without any human labels identifying harmful outputs." Anthropic's first published demonstration that scalable supervision for harmlessness can be sourced from a small natural-language rules document plus model-generated feedback.

This is no longer the wiki's earliest ingested source overall — that is now [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md) (2022-04-12, Alignment), the founding [RLHF](../concepts/rlhf.md) paper that supplies the **PM + RL substrate** CAI selectively modifies (CAI keeps the helpfulness-preference half intact and replaces the harmlessness-preference half with AI feedback against a written constitution). The two papers are **co-authored by substantially the same cluster** — Bai (lead on both), Kadavath, Kundu, Askell, DasSarma, Drain, Fort, Ganguli, Henighan, Joseph, Kernion, Conerly, El-Showk, Elhage, Hatfield-Dodds, Hernandez, Hume, Johnston, Kravec, Lovitt, Nanda, Olsson, Amodei, Brown, Clark, McCandlish, Olah, Mann, Kaplan. The CAI paper is the same authorial cluster's follow-up to the founding RLHF paper, 8 months later, on the harmlessness side specifically.

## Key claims

- **AI systems can supervise other AIs effectively for safety training** ([constitutional-ai-harmlessness-from-ai-feedback](constitutional-ai-harmlessness-from-ai-feedback.md)). The wiki's earliest ingested explicit articulation of [scalable oversight](../concepts/scalable-oversight.md) implemented via AI-feedback substitution for human preference labels — anchor of the entire later substitution line including the runtime [Constitutional Classifiers](../concepts/constitutional-classifiers.md) family and the [Automated Alignment Researchers](../concepts/automated-alignment-researchers.md) program.
- **Harmless AI behavior can be achieved with minimal human labeling** — only helpfulness labels remain on the human side; harmlessness signal is entirely AI-generated against the constitution ([constitutional-ai-harmlessness-from-ai-feedback](constitutional-ai-harmlessness-from-ai-feedback.md)).
- **The resulting assistant engages thoughtfully with harmful queries by "explaining its objections to them"** rather than reflexively refusing — the wiki's earliest ingested chronological articulation of *engagement-over-refusal* as a CAI training outcome ([constitutional-ai-harmlessness-from-ai-feedback](constitutional-ai-harmlessness-from-ai-feedback.md)).
- **Chain-of-thought reasoning improves both performance and transparency** of the AI feedback step ([constitutional-ai-harmlessness-from-ai-feedback](constitutional-ai-harmlessness-from-ai-feedback.md)) — the wiki's earliest ingested chronological use of [chain-of-thought reasoning](../concepts/chain-of-thought-faithfulness.md) as both a capability lever and a transparency lever in an Anthropic paper, predating the founding ingested faithfulness-measurement source [Measuring Faithfulness in Chain-of-Thought Reasoning](measuring-faithfulness-in-chain-of-thought-reasoning.md) (2023-07-18) by **~7 months**.

## Methods / setup

Two-phase training pipeline:

1. **Supervised Learning Phase — self-critique and revision.** A model generates an initial response to a prompt, then **critiques** its own output against principles drawn from the constitution, then **revises** the output in light of the critique. The model is finetuned on the improved (revised) responses. No human labels of harmful outputs are required.
2. **Reinforcement Learning Phase — RLAIF.** An AI evaluator (rather than a human labeler) compares pairs of model responses against the constitution and produces preference labels. Those labels train a **preference model**, which is then used as the reward signal for reinforcement learning. The human-feedback step that RLHF uses for harmlessness preferences is entirely replaced by model-generated feedback; only the helpfulness dimension still uses human labels.

**Constitution.** The list of natural-language principles guiding both the critique-and-revision step and the RLAIF preference-labeling step. The article page does not enumerate the specific principles used in the founding experiment; per the companion arXiv paper (2212.08073) the founding constitution is a short, hand-authored list — the empirical-design lever later varied on the **authorial-source axis** by [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17) and on the **general-vs-specific axis** by [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24).

## Findings

- Models trained with CAI engage with harmful queries by explaining objections rather than reflexively refusing — more transparent and less evasive than the purely-RLHF refusal regime that preceded it ([constitutional-ai-harmlessness-from-ai-feedback](constitutional-ai-harmlessness-from-ai-feedback.md)).
- Removing human harmlessness labels from the training loop is feasible: AI feedback against a written constitution can substitute, **scaling supervision** without proportional growth in human labeling effort.
- Chain-of-thought reasoning during the AI-feedback step **both improves the labels and exposes the model's reasoning for human inspection** — i.e., the technique is simultaneously a capability lever and a transparency lever.

## Open questions / limitations

The article landing page is brief and surfaces qualitative claims only. Specific limitations the article does not address but that subsequent ingested sources in the lineage operationalize:

- **Who writes the constitution, and how is the legitimacy of its principles established?** Picked up by [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17, authorial-source axis: public deliberation via Polis) and reframed normatively by [Claude's new constitution](claude-new-constitution.md) (2026-01-22, CC0 1.0 release).
- **General vs. specific principles: how detailed should the constitution be?** Operationalized empirically by [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24), which finds a single short general principle (*"do what's best for humanity"*) suffices for the largest dialogue models.
- **Surface-vs-internal gap.** CAI suppresses *expression* of undesired behaviors; whether it removes underlying representations is not claimed and is later documented at the activation layer by [emotion-concepts-function](emotion-concepts-function.md) and at the CoT layer by [reasoning-models-dont-say-think](reasoning-models-dont-say-think.md).
- **Headline numerical rates, model sizes, and the exact constitution text** are deferred to the companion arXiv paper (2212.08073) and are not on the article page.

## Connections

- **Methodological substrate of the entire later Constitutional AI lineage in the wiki.** The two empirical descendants ingested as the founding constitution-content-design studies — [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (authorial-source-axis variation) and [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (general-vs-specific axis) — both vary parameters of *this paper's* method while holding the method's core (AI feedback against a written constitution) fixed.
- **Methodological ancestor of the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) family.** [Constitutional Classifiers](constitutional-classifiers.md) (2025-02-03) and [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md) (2026-01-09) inherit the *natural-language-rules-as-synthetic-data-substrate* pattern this paper introduces, repurposed for runtime input/output classifiers rather than for preference modeling.
- **Methodological ancestor of [character training](../concepts/character-training.md).** [Claude's Character](claude-character.md) (2024-06-08) describes the Constitutional-AI variant pipeline (synthetic, self-generated, self-ranked trait data → preference modeling, no human feedback in this stage) explicitly as the method behind character training in Claude 3+.
- **Founding antecedent of [Claude's Constitution](../concepts/claude-constitution.md).** [Claude's new constitution](claude-new-constitution.md) (2026-01-22) is explicit that the updated values document "evolved from Anthropic's 2023 Constitutional AI work" — i.e., from this 2022 paper and its 2023 follow-ups.
- **Same-month chronological neighbor of [Discovering Language Model Behaviors with Model-Written Evaluations](discovering-language-model-behaviors-with-model-written-evaluations.md)** (2022-12-19, Alignment, 4 days later). Together these are the wiki's two December-2022 Alignment-topic anchors: this paper proposes a **training-method substitute** for RLHF on harmlessness preferences; the DLMB paper supplies the **diagnostic instrument** (model-written evaluations) that surfaces the failure modes RLHF struggles with (sycophancy, power-seeking, inverse scaling under RLHF). The two papers operate at the same chronological moment on complementary halves of the alignment problem.
- **Chain-of-thought reasoning** is named here as a transparency lever in the AI-feedback step — the wiki's earliest ingested chronological CoT-related usage in an Anthropic paper. The CoT *faithfulness* line begins ~7 months later with [Measuring Faithfulness in Chain-of-Thought Reasoning](measuring-faithfulness-in-chain-of-thought-reasoning.md) and [Question Decomposition Improves the Faithfulness of Model-Generated Reasoning](question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md) (both 2023-07-18) — the measurement-and-intervention pair that asks whether the CoT a CAI-trained model produces is faithful to its underlying computation.
