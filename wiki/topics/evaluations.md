---
type: topic
title: Evaluations
slug: evaluations
created: 2026-05-10
updated: 2026-05-10
sources: [evaluating-ai-systems, statistical-approach-to-model-evals]
tags: [evaluations, methodology, benchmarks]
---

# Evaluations

Methods, benchmarks, and statistical practices for measuring what frontier
language models can and cannot do. The topic's chronologically earliest
ingested source is now [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md)
(2023-10-04, Ganguli / Schiefer / Favaro / Clark) — filed under
[Policy](policy.md) but functionally the **qualitative-survey** companion
layer to the topic's **statistical-quantitative** layer in
[A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
(2024-11-19, ~13 months later). The topic now has both layers anchored:
qualitative taxonomy of *what makes evaluations hard* in
[Eval challenges](../concepts/eval-challenges.md), and statistical
recommendations for *how to report eval results* in [Eval methodology](../concepts/eval-methodology.md).

## Where the topic stands

The chronologically earliest ingested source on this topic is the
**qualitative methodological survey** [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md)
(2023-10-04), the wiki's **earliest ingested source overall** and the
founding article-side anchor for evaluation as a governance bottleneck. It
introduces a seven-class taxonomy of structural difficulties — multiple-
choice benchmark pathologies (MMLU data leakage, ~5% formatting variance);
social-bias measurement nuance (BBQ refusal-as-false-positive, ~1 engineer-
week to implement); third-party-framework tradeoffs (BIG-bench engineering
overhead, HELM / [Claude](../entities/claude.md) Human-Assistant-format
incompatibility); human-evaluation expense and inconsistency, with the
wiki's earliest ingested explicit statement of the **helpfulness vs.
harmlessness tension**; "more art than science" national-security red-
teaming; model-generated-evaluation bias inheritance; and third-party-audit
collaboration tensions (Anthropic worked with the **Alignment Research
Center (ARC)**) — and four policy recommendations including NIST-coordinated
**AI safety leaderboards** modeled on **FRVT** and **legal safe harbors**
for CBRN risk evaluations ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).
See [Eval challenges](../concepts/eval-challenges.md).

Anthropic's next ingested statement on this topic is **statistical** rather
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

- [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md)
  — 2023-10-04 — Policy — Ganguli / Schiefer / Favaro / Clark —
  **chronologically earliest ingested source on this topic AND wiki's
  earliest ingested source overall** (filed under [Policy](policy.md), but
  functionally the qualitative-survey companion layer to this topic's
  statistical-quantitative layer in
  [statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md)).
  Seven-class taxonomy of evaluation difficulty + four policy
  recommendations (fund evaluation science; prioritize implementing
  existing high-quality evals; NIST-coordinated AI safety leaderboards
  modeled on FRVT; legal safe harbors for CBRN risk evals). See [Eval
  challenges](../concepts/eval-challenges.md).
- [A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md)
  — 2024-11-19 — Evaluations — five statistical recommendations for
  reporting eval results: CLT/SEM, clustered standard errors, within-
  question variance reduction, paired-difference testing, power analysis.
  Statistical-quantitative companion to the qualitative-survey layer in
  [evaluating-ai-systems](../sources/evaluating-ai-systems.md) (2023-10-04,
  ~13 months earlier).

## Related concepts

- [Eval challenges](../concepts/eval-challenges.md) — the qualitative
  seven-class taxonomy of evaluation difficulty introduced by the
  chronologically earliest source on this topic.
- [Eval methodology](../concepts/eval-methodology.md) — the bundle of five
  statistical practices introduced by the topic's *Evaluations*-categorized
  founding source.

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
