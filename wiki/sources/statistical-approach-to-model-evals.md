---
type: source
title: A Statistical Approach to Model Evaluations
slug: statistical-approach-to-model-evals
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/statistical-approach-to-model-evals
published: 2024-11-19
category: Evaluations
authors: not listed
sources: [statistical-approach-to-model-evals]
tags: [evaluations, methodology, statistics]
---

# A Statistical Approach to Model Evaluations

## TL;DR

The wiki's earliest ingested *Evaluations*-topic source, and the earliest
ingested source overall (predates [Clio](clio.md), 2024-12-12, by ~3 weeks).
Anthropic argues that observed differences between models on benchmarks are
often within the noise floor of random question selection, and proposes five
statistical recommendations for reporting eval results: (1) report standard
errors of the mean under the Central Limit Theorem, (2) cluster standard
errors when questions are grouped (DROP, QuAC, RACE, SQuAD), (3) reduce
within-question variance via resampling for chain-of-thought tasks or
next-token probabilities for non-CoT, (4) use **paired-difference** rather
than two-sample tests because frontier-model score correlations of 0.3–0.7
provide a "free" variance reduction, and (5) run **power analysis** to size
question counts to a target effect size.

## Key claims

- **Eval scores are sample averages, not population averages.** Researchers
  should report *theoretical average across all possible questions*, with the
  Central Limit Theorem giving a normal sampling distribution and the
  standard error of the mean (SEM) as its standard deviation; 95% CI =
  `1.96 × SEM` ([statistical-approach-to-model-evals](statistical-approach-to-model-evals.md)).
- **Naive standard errors understate uncertainty when questions are
  non-independent.** On reading-comprehension benchmarks where multiple
  questions share a passage (DROP, QuAC, RACE, SQuAD), clustered standard
  errors "can be over three times as large as naive standard errors"
  ([statistical-approach-to-model-evals](statistical-approach-to-model-evals.md)).
- **Within-question variance can be reduced** by resampling answers when
  evaluations involve chain-of-thought reasoning, or by reading off
  next-token probabilities for non-CoT evals; the UK AISI **Inspect**
  framework's `epochs` parameter is cited as a correct implementation
  ([statistical-approach-to-model-evals](statistical-approach-to-model-evals.md)).
- **Paired-difference tests beat two-sample tests for model comparison.**
  Pearson correlation between frontier model score vectors typically falls
  "between 0.3 and 0.7," meaning models tend to find the same questions easy
  or hard — pairing eliminates question-difficulty variance and provides
  a "'free' variance reduction technique"
  ([statistical-approach-to-model-evals](statistical-approach-to-model-evals.md)).
- **Power analysis should set question counts.** Researchers should specify
  a hypothesis ("Model A outperforms Model B by 3 percentage points") and
  derive the question count, resample frequency, and subsample size that
  achieve a desired statistical power for that effect size
  ([statistical-approach-to-model-evals](statistical-approach-to-model-evals.md)).

## Methods / setup

This is a methodology recommendation paper, not an empirical study. It draws
on standard statistical theory (Central Limit Theorem, Law of Total
Variance, paired-difference *t*-test, power analysis, clustered standard
errors) and applies it to LLM benchmark scoring. The named worked-example
benchmarks are MMLU, DROP, QuAC, RACE, and SQuAD; the named
implementation-correct framework is **Inspect** (UK AISI's evals framework,
`epochs` parameter).

## Findings

The article does not report novel empirical findings. The headline numerical
result is the **>3×** ratio between clustered and naive standard errors on
popular reading-comprehension evals, and the **0.3–0.7** range of
between-frontier-model score correlations that motivates paired testing.

## Open questions / limitations

- The article frames itself as "only one aspect of a developing science of
  evaluations"; it does not address eval design, contamination, validity,
  or construct overlap, only the analysis step.
- Power analysis pre-supposes a known effect size; the article does not
  prescribe how to choose effect sizes for novel evals.
- Variance reduction via next-token probabilities is implicitly limited to
  multiple-choice or short-answer evals where token logits map cleanly onto
  scoring; the article does not discuss extension to free-form generation
  with rubric scoring.

## Connections

- **Earliest ingested Evaluations-topic source.** Anchors the new
  [Evaluations](../topics/evaluations.md) topic page.
- **Eval-methodology framework for the wiki's later benchmark-shaped
  sources.** The recommendations apply directly to:
  - [Forecasting rare language model behaviors](forecasting-rare-behaviors.md)
    (2025-02-25), which extrapolates *right-tail* risk under power-law fits
    from small evaluation budgets — a methodologically adjacent problem to
    the mean-comparison setting this paper addresses.
  - [SHADE-Arena: Evaluating sabotage and monitoring in LLM agents](shade-arena-sabotage-monitoring.md)
    (2025-06-16), a 17-task benchmark across 14 frontier models where the
    paired-comparison and power-analysis prescriptions directly bear on
    interpreting <30% headline success rates.
  - [Evaluating Claude's bioinformatics research capabilities with
    BioMysteryBench](biomysterybench.md) (2026-04-29), a 99-question
    benchmark — power analysis for small-N evals is the most directly
    relevant of the five recommendations.
  - [Constitutional Classifiers: Defending against universal jailbreaks](constitutional-classifiers.md)
    (2025-02-03) and [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md)
    (2026-01-09), which report jailbreak-success-rate and over-refusal-rate
    deltas across model versions where paired-difference testing is the
    natural inferential frame.
- **UK AISI tooling reference.** The Inspect framework is the same UK AISI
  ([UK AI Security Institute](../entities/uk-ai-security-institute.md))
  whose collaborations with Anthropic later surface in
  [Constitutional Classifiers](constitutional-classifiers.md) (live demo
  partner) and [A small number of samples can poison LLMs of any size](small-samples-poison.md)
  (joint authorship).
- **Concept seed.** The five recommendations together define
  [eval methodology](../concepts/eval-methodology.md) as a wiki concept.
