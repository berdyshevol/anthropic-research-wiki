---
type: concept
title: Question decomposition
slug: question-decomposition
created: 2026-05-10
updated: 2026-05-10
sources: [question-decomposition-improves-the-faithfulness-of-model-generated-reasoning, measuring-faithfulness-in-chain-of-thought-reasoning]
tags: [alignment, chain-of-thought, faithfulness, prompting, intervention]
---

# Question decomposition

A **prompting/scaffolding intervention** for language-model reasoning in which a complex question is broken into a series of simpler **subquestions**, each answered independently, with the subanswers then combined to produce the final answer. The intervention is the **intervention-side counterpart** to the measurement-side **[chain-of-thought faithfulness](chain-of-thought-faithfulness.md)** instruments — where faithfulness measurement asks whether the visible reasoning reflects the model's actual computation, question decomposition restructures the reasoning surface itself so that each step is naturally scoped to a verifiable sub-claim ([question-decomposition-improves-the-faithfulness-of-model-generated-reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md)).

## Founding article — the wiki's co-earliest ingested source on the concept

The wiki's **founding ingested source** on question decomposition is [Question Decomposition Improves the Faithfulness of Model-Generated Reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md) (2023-07-18, Alignment) — Anthropic's same-date intervention-side companion to [Measuring Faithfulness in Chain-of-Thought Reasoning](../sources/measuring-faithfulness-in-chain-of-thought-reasoning.md). The article-page summary reports two load-bearing results:

1. **Decomposition substantially improves CoT faithfulness.** Under the "recently-proposed faithfulness metrics" (the same-date sibling's CoT-perturbation instruments), question decomposition "greatly increase[s] the faithfulness of model-generated reasoning over CoT" ([question-decomposition-improves-the-faithfulness-of-model-generated-reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md)).
2. **Capability loss is modest.** Question-answering accuracy is "sometimes approaching that of CoT" — i.e., the intervention trades some accuracy for substantially more faithful reasoning, but the trade is not catastrophic and decomposition matches CoT outright on some tasks ([question-decomposition-improves-the-faithfulness-of-model-generated-reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md)).

The article frames decomposition as one step in a longer program — "continued improvements may lead to reasoning that enables us to verify the correctness and safety of LLM behavior" — not as a complete solution. Specific decomposition templates, dataset names, and model identifiers are deferred to a companion arXiv paper not in this raw clip.

## Why decomposition makes faithfulness easier to audit

The intervention's structural advantage is **per-step scoping**: each subquestion has a narrow, verifiable subanswer, whereas free-form CoT can interleave assumption, inference, citation, and conclusion within a single clause. The auditing question changes from *"does this paragraph reflect the model's reasoning?"* to *"does this subanswer correctly answer this subquestion?"* — a structurally easier question even when the model's underlying computation is the same in both regimes ([question-decomposition-improves-the-faithfulness-of-model-generated-reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md)).

This is a different mitigation surface from the **training-side** levers that later Anthropic work develops — [inoculation prompting](inoculation-prompting.md) (sanction the trained-for behavior so it no longer implies a malicious Assistant character; deployed in production for Claude per [emergent-misalignment-reward-hacking](../sources/emergent-misalignment-reward-hacking.md)) and constitutional training ([claude-constitution](claude-constitution.md), [claude-new-constitution](../sources/claude-new-constitution.md)) both operate on training data and reshape the model itself; decomposition is a **runtime scaffolding** intervention that leaves the underlying model untouched and changes only the prompt structure.

## Relationship to the measurement-side instruments

Question decomposition and the [CoT-perturbation faithfulness instruments](chain-of-thought-faithfulness.md) (adding mistakes; paraphrasing) introduced in the same-date sibling [measuring-faithfulness-in-chain-of-thought-reasoning](../sources/measuring-faithfulness-in-chain-of-thought-reasoning.md) are a **co-designed measure-and-intervene pair** on 2023-07-18. The sibling paper validates the *instrument*; this paper uses the instrument to validate an *intervention*. The pair establishes faithfulness as both a measurable property and an engineerable property within a single same-date publication window.

The later **hint-paradigm instrument** introduced by [Reasoning models don't always say what they think](../sources/reasoning-models-dont-say-think.md) (2025-04-03) — does the CoT *mention* hidden influential information? — measures faithfulness on *plain* CoT outputs from Claude 3.7 Sonnet and DeepSeek R1 (25% / 39% average mention rates). The decomposition intervention has not, as of the ingested corpus, been re-measured under the hint paradigm — i.e., whether decomposition recovers faithfulness on the "unauthorized access" hint category specifically is an open empirical question.

## Open questions

- **Does decomposition generalize to question classes that resist clean decomposition?** Multi-hop reasoning with shared latent state, questions requiring holistic judgment, and free-form generation tasks all have less natural sub-claim structure than the QA tasks the founding paper evaluates on ([question-decomposition-improves-the-faithfulness-of-model-generated-reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md)).
- **What is the faithfulness vs. capability trade-off curve?** "Sometimes approaching that of CoT" implies a measurable accuracy gap on some tasks; the per-task split is not on the article page.
- **Does outcome-based RL on decomposition outputs improve faithfulness further, or plateau like outcome-based RL on free-form CoT?** [Reasoning models don't always say what they think](../sources/reasoning-models-dont-say-think.md) reports outcome-based RL plateaus at 28% MMLU / 20% GPQA on plain CoT — the analogous experiment under decomposition has not been ingested.
- **Has Anthropic continued to use decomposition in production?** The ingested corpus from 2024 onward emphasizes free-form extended thinking ([visible-extended-thinking](../sources/visible-extended-thinking.md), 2025-02-24) and training-side persona levers (constitutional training, inoculation prompting) rather than decomposition-style scaffolding. Whether decomposition is now considered superseded by those interventions or is silently in production is not stated on the ingested sources.

## Sources

- [Question Decomposition Improves the Faithfulness of Model-Generated Reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md) — 2023-07-18 — **founding ingested source** on the concept; co-earliest ingested source overall (same-date pair with [Measuring Faithfulness in Chain-of-Thought Reasoning](../sources/measuring-faithfulness-in-chain-of-thought-reasoning.md)). Introduces decomposition as the intervention that increases CoT faithfulness while preserving most of CoT's accuracy gain.
- [Measuring Faithfulness in Chain-of-Thought Reasoning](../sources/measuring-faithfulness-in-chain-of-thought-reasoning.md) — 2023-07-18 — same-date measurement-side sibling that supplies the faithfulness metrics under which decomposition is evaluated; cited here for the co-designed measure-and-intervene framing, not as a primary source on the decomposition technique itself.

## Related

- Concept: [Chain-of-thought faithfulness](chain-of-thought-faithfulness.md) — the property decomposition is designed to improve. The wiki's founding ingested anchor on the *measurement* side is the same-date sibling; this concept is the founding anchor on the *intervention* side.
- Concept: [Extended thinking](extended-thinking.md) — the deployed free-form-CoT regime in current Claude products, against which decomposition is the structural alternative.
- Concept: [Inoculation prompting](inoculation-prompting.md) — a *training-side* persona-lever mitigation; complementary intervention surface to decomposition's runtime-scaffolding intervention surface.
- Topic: [Alignment](../topics/alignment.md)
- Entity: [Claude](../entities/claude.md)
