---
type: topic
title: Evaluations
slug: evaluations
created: 2026-05-10
updated: 2026-05-10
sources: [statistical-approach-to-model-evals]
tags: [evaluations, methodology, benchmarks]
---

# Evaluations

Methods, benchmarks, and statistical practices for measuring what frontier
language models can and cannot do. New topic, opened by the wiki's first
ingested *Evaluations*-category source — Anthropic's
[A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
(2024-11-19).

## Where the topic stands

Anthropic's first published statement on this topic is methodological rather
than benchmark-introducing: it argues that observed performance differences
between models on benchmarks frequently fall within the noise floor of
random question selection, and that researchers should adopt five
statistical practices when reporting results
([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)):

1. Report the **standard error of the mean (SEM)** alongside scores; treat
   the eval score as a draw from a sampling distribution, not a population
   value.
2. **Cluster standard errors** when questions share a unit of randomization
   (e.g., a passage in DROP / QuAC / RACE / SQuAD); naive standard errors
   can be >3× too small.
3. **Reduce within-question variance** by resampling for chain-of-thought
   evals, or by reading next-token probabilities for non-CoT evals; the UK
   AISI **Inspect** framework's `epochs` parameter is cited as a correct
   implementation.
4. **Pair model comparisons over shared questions.** Frontier-model score
   correlations of 0.3–0.7 mean paired-difference tests buy a "free"
   variance reduction over two-sample tests.
5. **Run power analysis** to size question counts and resample frequencies
   to a target effect size before running the eval.

This topic deliberately covers the *analysis layer* of evals. Benchmark-
introducing or capability-measuring sources continue to be filed under their
home topics (Alignment, Science, Policy, etc.) but the methodological
recommendations here apply across all of them.

## Sources

- [A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
  — 2024-11-19 — five statistical recommendations for reporting eval
  results: CLT/SEM, clustered standard errors, within-question variance
  reduction, paired-difference testing, power analysis.

## Related concepts

- [Eval methodology](../concepts/eval-methodology.md) — the bundle of five
  statistical practices introduced by the founding source.

## Cross-topic touchpoints

The methodology recommended here applies directly to benchmark-shaped
sources elsewhere in the wiki:

- [Forecasting rare language model behaviors](../sources/forecasting-rare-behaviors.md)
  (Alignment) — power-law extrapolation of right-tail risk; methodologically
  adjacent to the mean-comparison setting addressed here.
- [SHADE-Arena](../sources/shade-arena-sabotage-monitoring.md) (Alignment)
  — 17-task agent-sabotage benchmark across 14 frontier models;
  paired-comparison and power-analysis recommendations bear on interpreting
  <30% headline success rates.
- [BioMysteryBench](../sources/biomysterybench.md) (Science) — 99-question
  bioinformatics benchmark; small-N → power analysis is the most directly
  relevant of the five recommendations.
- [Constitutional Classifiers](../sources/constitutional-classifiers.md) and
  [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md)
  (Alignment) — report jailbreak-success-rate and over-refusal-rate deltas
  across model and classifier versions where paired-difference testing is
  the natural inferential frame.
