---
type: concept
title: Eval methodology (statistical)
slug: eval-methodology
created: 2026-05-10
updated: 2026-05-10
sources: [statistical-approach-to-model-evals]
tags: [evaluations, statistics, methodology]
---

# Eval methodology (statistical)

The bundle of statistical practices Anthropic recommends for reporting and
comparing model-evaluation results, introduced in
[A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
(2024-11-19). The motivating problem: observed performance differences
between models on a benchmark frequently fall within the noise floor of
random question selection, and naive reporting hides this.

This is the **statistical-quantitative** layer of evaluation methodology.
The chronologically prior **qualitative-survey** layer — Anthropic's
seven-class taxonomy of structural difficulties in AI evaluation, framed as
a governance bottleneck — was introduced ~13 months earlier in
[Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md)
(2023-10-04, the wiki's earliest ingested source overall) and lives at
[Eval challenges](eval-challenges.md).

## The five recommendations

1. **Use the Central Limit Theorem.** Report the standard error of the mean
   (SEM) alongside the eval score. Under the CLT, mean values from random
   samples follow a normal distribution with standard deviation = SEM; the
   95% confidence interval is `1.96 × SEM` from the mean
   ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).
2. **Cluster standard errors when questions are non-independent.** For
   benchmarks where multiple questions share a passage or randomization
   unit (DROP, QuAC, RACE, SQuAD), cluster the standard errors on that
   unit; naive standard errors can be >3× too small
   ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).
3. **Reduce within-question variance.** Decompose model scores into mean
   and random components (Law of Total Variance). For chain-of-thought
   evals, resample answers and average per question; for non-CoT evals,
   use next-token probabilities as the question score. The UK AISI
   **Inspect** framework's `epochs` parameter implements the resample-and-
   average pattern correctly
   ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).
4. **Pair model comparisons over shared questions.** Pearson correlations
   between frontier-model score vectors typically run 0.3–0.7 — paired-
   difference tests therefore eliminate question-difficulty variance and
   provide a "'free' variance reduction technique" over two-sample tests
   ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).
5. **Use power analysis.** State a hypothesis ("Model A outperforms Model
   B by 3 percentage points"), then derive question count, resample
   frequency, and subsample size from the relationship between observation
   count, statistical power, false-positive rate, and effect size
   ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).

## Sources

- [A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
  — 2024-11-19 — founding source; five-recommendation framework.

## Related

- [Eval challenges](eval-challenges.md) — the qualitative-survey companion
  layer; chronologically prior (2023-10-04, ~13 months before this concept's
  founding source).
- [Evaluations](../topics/evaluations.md) — topic page.
- [UK AI Security Institute](../entities/uk-ai-security-institute.md) —
  maintainer of the Inspect framework cited in recommendation 3.
- Benchmark-shaped sources where these practices apply directly:
  [Forecasting rare language model behaviors](../sources/forecasting-rare-behaviors.md),
  [SHADE-Arena](../sources/shade-arena-sabotage-monitoring.md),
  [BioMysteryBench](../sources/biomysterybench.md),
  [Constitutional Classifiers](../sources/constitutional-classifiers.md),
  [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md).
