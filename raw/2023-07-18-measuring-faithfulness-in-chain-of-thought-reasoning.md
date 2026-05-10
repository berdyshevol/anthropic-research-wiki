---
url: https://www.anthropic.com/research/measuring-faithfulness-in-chain-of-thought-reasoning
title: Measuring Faithfulness in Chain-of-Thought Reasoning
published: 2023-07-18
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page
---

# Measuring Faithfulness in Chain-of-Thought Reasoning

**Publication date:** July 18, 2023
**Category:** Alignment Research
**Authors:** Not listed on the article page

## Abstract / TL;DR (as presented on the article page)

The research investigates whether large language models' step-by-step "Chain-of-Thought" (CoT) reasoning truly reflects their actual decision-making process. Through intervention experiments, the researchers find that models vary substantially across tasks in how much they rely on stated CoT reasoning. The performance improvements from CoT do not stem solely from added test-time compute or particular phrasing; moreover, larger, more capable models paradoxically show *less* faithful reasoning on most tested tasks. The article frames CoT faithfulness as conditional — achievable only when model size and task are carefully chosen.

## Quoted load-bearing claims (verbatim from the article page)

- "intervening on the CoT (e.g., by adding mistakes or paraphrasing it)" — the central methodological move.
- "Models show large variation across tasks in how strongly they condition on the CoT when predicting their answer, sometimes relying heavily on the CoT and other times primarily ignoring it."
- "CoT performance gains do not seem to come from CoT's added test-time compute alone or from information encoded via the particular phrasing of the CoT."
- "As models become larger and more capable, they produce less faithful reasoning on most tasks we study."
- "CoT can be faithful if the circumstances such as the model size and task are carefully chosen."

## Key claims and findings (as summarized in the article)

- **Faithfulness is not a given.** The visible step-by-step CoT a model produces may not represent the model's actual reasoning process; the question requires an empirical instrument to answer.
- **Task-dependent reliance.** Models condition on their own CoT with "large variation across tasks" — heavy reliance on some, near-ignoring on others.
- **Mechanism of CoT gain is not just compute or phrasing.** The performance improvements from CoT do not come only from extra test-time compute and do not come only from information encoded in the particular phrasing of the CoT.
- **Inverse scaling on faithfulness.** As models become larger and more capable, faithfulness *decreases* on most tested tasks — i.e., the more capable the model, the less reliably its visible CoT reflects its actual reasoning.
- **Conditional faithfulness.** CoT can be faithful when model size and task are carefully chosen — implying faithfulness is a property of the (model, task) pair rather than a universal property of CoT.

## Methods / setup (as described on the article page)

**Intervention paradigm.** The faithfulness instrument is a CoT-perturbation protocol: the article specifically names two perturbation types —
- **Adding mistakes** to the CoT.
- **Paraphrasing** the CoT.

If the model's prediction *does* change in response to a perturbation that should not affect a faithful reasoner's answer (paraphrase) or that *should* break a faithful reasoner's answer (added mistakes), faithfulness is implicated. The article-page summary asserts the protocol covers multiple model sizes and a range of multiple-choice tasks; specific dataset names and exact model versions are not enumerated on the article page.

**Scope of evaluation.** "Multiple model sizes" and "most tasks we study" — quantitative breakdown of which tasks fall on which side of the faithfulness divide is not given on the article page (the companion arXiv paper, not in the raw collection at ingest time, would carry the per-task numbers).

## Specific results (as presented on the article page)

The article page does not surface specific per-task percentages, model identifiers, or dataset names. The numerical claims that *are* surfaced are:

- Faithfulness varies "across tasks" — not "across all tasks."
- Faithfulness decreases with model scale "on most tasks we study."
- Faithfulness is achievable on *some* (model, task) combinations.

## Open questions / limitations (as flagged on the article page)

- Mechanistic explanation for the inverse-scaling-with-capability pattern is not developed in the article excerpt.
- Specific task/model breakdowns are not given on the article page (the article points to a companion arXiv paper for the full numerical results, but the arXiv paper text is not part of this raw clip).
- Whether faithfulness can be improved by training interventions, and whether harder tasks would yield different faithfulness profiles, are left open by the article.

## Named concepts, products, methods (as mentioned on the article page)

- **Chain-of-Thought (CoT) reasoning** — the visible step-by-step reasoning trace produced by a language model.
- **Faithfulness** — the property of CoT that it reflects the actual reasoning process.
- **Large Language Models (LLMs).**
- **Claude** — Anthropic's product line, mentioned in passing on the article page.

## Connections (as referenced on the article page)

The article page lists companion / related work including (forward-pointing references in Anthropic's later research):

- "Teaching Claude why" — improving alignment training generalization.
- "Natural Language Autoencoders" — translating model thoughts into readable text.

## Notes on this raw clip

- This raw clip is built from the public article-page text only. The full companion arXiv paper (the per-task numerical results, model identifiers, and exact dataset names) is not part of this clip. The wiki source page should treat the article page as the authoritative source of the *qualitative* claims and refrain from asserting numerical details that the article page does not surface.
