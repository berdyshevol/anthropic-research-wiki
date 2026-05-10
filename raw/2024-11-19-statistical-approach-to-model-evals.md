---
url: https://www.anthropic.com/research/statistical-approach-to-model-evals
title: A Statistical Approach to Model Evaluations
published: 2024-11-19
fetched: 2026-05-10
category: Evaluations
authors: not listed
---

# A Statistical Approach to Model Evaluations

**Publication Date:** November 19, 2024
**Source:** Anthropic Research

## Summary

This paper addresses a critical gap in AI research: determining whether
performance differences between models on benchmarks reflect genuine
capability differences or result from random variation in question selection.
The authors propose statistical methods for reporting evaluation results more
rigorously.

## Core question

Does an observed performance difference between two models on a benchmark
reflect a genuine capability gap, or could it be the result of random chance
in which questions were selected for the eval? The paper draws on statistical
theory and experimental design to give recommendations for reporting eval
results scientifically.

## Section headings

1. Recommendation #1: Use the Central Limit Theorem
2. Recommendation #2: Cluster standard errors
3. Recommendation #3: Reduce variance within questions
4. Recommendation #4: Analyze paired differences
5. Recommendation #5: Use power analysis
6. Conclusion

## Recommendation #1 — Use the Central Limit Theorem

Researchers should focus on the *theoretical average across all possible
questions* rather than the observed average on a specific benchmark. Under
the Central Limit Theorem, mean values from random samples follow a normal
distribution with a standard deviation called the standard error of the mean
(SEM). Researchers should report SEM alongside eval scores and use it to
quantify differences between models. A 95% confidence interval is calculated
as `1.96 × SEM` from the mean score.

## Recommendation #2 — Cluster standard errors

Many evaluations contain grouped related questions — for example, multiple
questions about the same passage in reading-comprehension tasks. Benchmarks
with this pattern include **DROP, QuAC, RACE, and SQuAD**. Non-independent
question selection causes naive standard error calculations to underestimate
uncertainty. The paper recommends *clustering* standard errors on the
randomization unit (e.g. the passage). The authors found that clustered
standard errors on popular evals "can be over three times as large as naive
standard errors."

## Recommendation #3 — Reduce variance within questions

Variance reduction occurs through decomposing model scores into mean
components and random components (Law of Total Variance). For
chain-of-thought reasoning evaluations, resample answers multiple times and
average at the question level. For non-chain-of-thought tasks, use the
next-token probabilities from the language model as question scores. The
**Inspect** framework correctly implements this via its `epochs` parameter.

## Recommendation #4 — Analyze paired differences

Eval scores only have meaning in relation to each other. The paper recommends
*paired-difference* tests over two-sample tests because shared question lists
allow elimination of question difficulty variance. The Pearson correlation
coefficient between frontier model scores typically ranges "between 0.3 and
0.7," indicating substantial overlap in which questions both models answer
correctly or incorrectly. Pairing therefore provides "a 'free' variance
reduction technique" suited for model comparisons.

## Recommendation #5 — Use power analysis

Statistical power represents the ability to detect actual differences between
models. Power analysis shows the mathematical relationship between
observation count, statistical power, false positive rate, and effect size.
Researchers should formulate hypotheses (e.g. "Model A outperforms Model B by
3 percentage points") and calculate required question counts. This helps
determine optimal resampling frequencies, acceptable subsample sizes, and
whether particular model pairs warrant evaluation at all.

## Conclusion

Statistics provides measurement tools for noisy conditions. Though only one
aspect of a developing science of evaluations, statistical rigor remains
critical for empirical research. The paper's recommendations aim to help
researchers "calculate, interpret, and communicate eval numbers with greater
precision and clarity," while encouraging broader exploration of experimental
design techniques.

## Named benchmarks

- MMLU
- DROP
- QuAC
- RACE
- SQuAD

## Named tools / frameworks

- Inspect (UK AISI evals framework; `epochs` parameter implements
  resample-and-average per question)

## Core concepts introduced

- Standard Error of the Mean (SEM)
- Central Limit Theorem (CLT) applied to eval scoring
- Clustered standard errors
- Law of Total Variance
- Variance reduction via resampling / next-token probabilities
- Paired-difference test (vs. two-sample test)
- Pearson correlation coefficient between model score vectors
- Statistical power, effect size, power analysis
