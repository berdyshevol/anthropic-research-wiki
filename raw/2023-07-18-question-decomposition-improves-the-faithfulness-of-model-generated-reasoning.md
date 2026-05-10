---
url: https://www.anthropic.com/research/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning
title: Question Decomposition Improves the Faithfulness of Model-Generated Reasoning
published: 2023-07-18
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page
---

# Question Decomposition Improves the Faithfulness of Model-Generated Reasoning

**Publication Date:** July 18, 2023

**Authors:** Not specified in the article-page content fetched on 2026-05-10.

## Abstract / framing

The paper addresses how to verify the correctness and safety of LLM behavior by improving the **faithfulness** of model-generated reasoning. Rather than relying on Chain-of-Thought (CoT) prompting alone, the researchers propose **decomposing questions into subquestions** to increase reasoning faithfulness while maintaining comparable performance on question-answering tasks.

## Main claims

- Chain-of-Thought reasoning may not faithfully reflect a model's actual reasoning process. (This is the load-bearing prior result the paper builds on; see the companion paper "Measuring Faithfulness in Chain-of-Thought Reasoning," same date.)
- **Question decomposition** — breaking complex questions into simpler subquestions answered separately — improves reasoning faithfulness over CoT methods.
- The decomposition approach achieves "strong performance on question-answering tasks, sometimes approaching that of CoT."
- The decomposition approach "greatly increase[s] the faithfulness of model-generated reasoning over CoT, while still achieving some of the performance gains of CoT."

## Methods / experimental setup

- Decomposition-based prompting techniques (breaking the original question into a series of subquestions, each answered independently).
- Evaluation using "recently-proposed faithfulness metrics" — i.e., the CoT-perturbation faithfulness instruments introduced in the companion paper "Measuring Faithfulness in Chain-of-Thought Reasoning" (2023-07-18).
- Comparison against Chain-of-Thought baseline methods.
- Question-answering task benchmarks (specific dataset names not surfaced on the article page).

## Findings

- The decomposition approach "greatly increases the faithfulness of model-generated reasoning over CoT."
- Performance on question-answering tasks "sometimes approach[es] that of CoT" — i.e., the decomposition approach trades a small amount of capability for substantially more faithful reasoning, but the trade-off is not catastrophic.
- The reasoning surface produced by decomposition is more interpretable and more amenable to verification than free-form CoT.

## Open questions / limitations

- "Continued improvements may lead to reasoning that enables us to verify the correctness and safety of LLM behavior." — i.e., the paper frames decomposition as one step in a longer program, not a complete solution.
- Specific task-level numerical results, model identifiers, and dataset names are deferred to a companion arXiv paper not part of this raw clip.
- The trade-off between faithfulness gains and capability loss is acknowledged ("sometimes approaching that of CoT") but not quantified on the article page.

## Named concepts / techniques

- **Chain-of-Thought (CoT)** prompting — the baseline against which decomposition is compared.
- **Question decomposition** — the intervention introduced by this paper: break a complex question into subquestions, answer each separately, then combine.
- **Step-by-step reasoning** — the broader category.
- **Faithfulness metrics** — the evaluation framework, recently proposed (cf. the same-date companion paper).

## Related papers (cross-references from the article page)

- The article page on anthropic.com at fetch time (2026-05-10) cross-links to forward companion work including "Teaching Claude why" and "Natural Language Autoencoders" — i.e., the page is re-rendered with current forward links into the 2026-05-08 and 2026-05-07 ingested sources.
- The same-date sibling paper "Measuring Faithfulness in Chain-of-Thought Reasoning" is the **measurement-side** companion to this **intervention-side** paper: the former introduces the faithfulness instrument, the latter uses it to show that decomposition wins on faithfulness vs. plain CoT.

## Notes on this clip

The Anthropic article page surfaces the qualitative framing and the headline finding (decomposition increases faithfulness while preserving some of CoT's performance gain), but does not enumerate per-task numbers, specific model identifiers, or dataset names. Those are deferred to a companion arXiv paper (the joint Anthropic + collaborator preprint) that is not part of this raw collection.
