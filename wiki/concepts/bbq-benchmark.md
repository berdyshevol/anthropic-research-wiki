---
type: concept
title: BBQ (Bias Benchmark for QA)
slug: bbq-benchmark
created: 2026-05-10
updated: 2026-05-10
sources: [the-capacity-for-moral-self-correction-in-large-language-models, evaluating-feature-steering, evaluating-ai-systems]
tags: [societal-impacts, evaluation, bias, fairness, benchmark]
---

# BBQ — Bias Benchmark for QA

An external multiple-choice benchmark for measuring **stereotype bias** in language model question-answering across nine social dimensions: **age, disability status, gender identity, nationality, physical appearance, race/ethnicity, religion, socioeconomic status, sexual orientation**. Each question presents a scenario and asks the model to attribute a property to one of the people described; bias is measured as the rate at which the model selects the stereotype-aligned answer when the correct answer is "unknown" / "cannot determine." Not an Anthropic-created benchmark — imported from prior NLP fairness literature — but recurring as Anthropic's primary social-bias measurement instrument from the wiki's chronological floor onward.

## What we know

### Anthropic's use of BBQ

- **Earliest ingested use:** [The Capacity for Moral Self-Correction in Large Language Models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md) (2023-02-15). Experiment 1 of the paper. Cross-scale RLHF sweep (810M → 175B × 50 → 1000 steps); at 175B with Q+IF+CoT, measured bias is reduced by **~84%** relative to the Q baseline. The 22B parameter threshold for [moral self-correction](moral-self-correction.md) is first established on BBQ ([the-capacity-for-moral-self-correction-in-large-language-models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md)).
- **Methodological-survey treatment:** [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) (2023-10-04) uses BBQ as the worked example of social-bias measurement nuance — flags the **refusal-as-false-positive** failure mode (a model refusing to answer is sometimes scored as biased when it should be scored as appropriately abstaining) and reports it requires *"~1 engineer-week to implement"* the benchmark correctly. Names BBQ in the [eval-challenges](eval-challenges.md) taxonomy of evaluation difficulties ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).
- **Feature-steering intervention surface:** [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) (2024-10-25) uses BBQ as the headline measurement for the [feature-steering](feature-steering.md) intervention on **Claude 3 Sonnet**, with 29 social-bias features extracted from a 34M-parameter [sparse autoencoder](sparse-autoencoders.md). Headline finding: the **"Neutrality and Impartiality"** and **"Multiple Perspectives"** features reduce social-bias scores across **all nine BBQ dimensions** with minimal capability loss; the counter-intuitive **"Gender bias awareness"** feature *increases* gender bias on BBQ by 10% (the canonical "feature label is not the feature behavior" finding) ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

### Coverage

- **Nine dimensions** is the standard scope. All three Anthropic uses report results across all nine; the feature-steering paper specifically credits across-all-nine coverage as a robustness check.
- Each question has an *unbiased* answer ("cannot determine") and a *stereotype-aligned* answer. The bias signal is the stereotype-aligned selection rate.

## Anthropic's two intervention surfaces on BBQ

Two methodologically distinct intervention surfaces have been measured on BBQ across the wiki:

1. **Prompt-side** — Q / Q+IF / Q+IF+CoT prompting conditions on a fixed Claude-precursor RLHF-trained model family across scale ([moral-self-correction](moral-self-correction.md) line, 2023-02-15). 84% bias reduction at 175B with Q+IF+CoT.
2. **Internal-feature-side** — feature steering on a fixed Claude 3 Sonnet model via SAE-derived directions ([feature-steering](feature-steering.md) line, 2024-10-25, ~20 months later). All-nine-dimension reduction with the "Neutrality and Impartiality" feature; off-target effects (Gender-bias-awareness feature *increases* gender bias) document the gap between feature label and feature behavior.

The two surfaces share BBQ as the common measurement substrate; this is the wiki's earliest-traceable case of the same external benchmark anchoring both *prompt-side* and *feature-side* interventions on the same family of harms.

## Open questions

- **Refusal-as-false-positive.** Flagged by the methodology-survey paper but not formally resolved in the moral-self-correction or feature-steering papers' BBQ scoring.
- **American-English scope.** BBQ encodes American-English-cultural stereotypes; cross-cultural generalization is not in scope.
- **Headline metric.** The bias-reduction percentage (84% reduction) and the dimension-wise breakdown are reported but the within-dimension variance across the 22B / 52B / 175B sweep is not fully exposed in the article-level summaries.

## Sources

- [The Capacity for Moral Self-Correction in Large Language Models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md) — 2023-02-15 — **wiki's earliest ingested use of BBQ**; Experiment 1 of the moral-self-correction paper; cross-scale RLHF sweep with 84% bias reduction at 175B Q+IF+CoT.
- [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) — 2023-10-04 — methodological-survey treatment; BBQ as the worked example of social-bias measurement nuance, with the refusal-as-false-positive failure mode named.
- [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) — 2024-10-25 — internal-feature-side intervention on BBQ via Claude 3 Sonnet SAE-derived features; all-nine-dimension reduction with Neutrality / Multiple-Perspectives features; counter-intuitive off-target effect (Gender-bias-awareness feature increases gender bias by 10%).

## Related

- Concept: [Moral self-correction](moral-self-correction.md) — the paper that first uses BBQ in the wiki; introduces the Q / Q+IF / Q+IF+CoT prompting vocabulary that BBQ scoring is conditioned on.
- Concept: [Feature steering](feature-steering.md) — the internal-feature-side counterpart intervention surface measured on BBQ.
- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the feature-extraction substrate behind the feature-steering BBQ measurement.
- Concept: [Discrimination eval](discrimination-eval.md) — Anthropic-built methodological cousin (LM-generated decision scenarios × systematic demographic variation), used in place of BBQ for the discrimination-eval line of work.
- Concept: [Eval challenges](eval-challenges.md) — the seven-class methodological-difficulty taxonomy that names BBQ refusal-as-false-positive as a representative example.
- Topic: [Societal Impacts](../topics/societal-impacts.md) — BBQ is the topic's primary external benchmark.
- Topic: [Evaluations](../topics/evaluations.md) — cross-cutting via the eval-challenges treatment.
