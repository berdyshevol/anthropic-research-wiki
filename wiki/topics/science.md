---
type: topic
title: Science
slug: science
created: 2026-05-10
updated: 2026-05-10
sources: [biomysterybench]
tags: [science]
---

# Science

Anthropic's research category covering [Claude](../entities/claude.md)'s use as a working scientific tool — running real research workflows, attempting expert-level problems, and being measured against ground-truth scientific outcomes rather than on knowledge-recall or proxy reasoning tasks.

## Where Anthropic's thinking stands

As of 2026-05, the only source ingested under this topic is [Evaluating Claude's bioinformatics research capabilities with BioMysteryBench](../sources/biomysterybench.md). It establishes several design choices that look likely to recur in this area:

- **Objective ground-truth, method-agnostic grading.** [BioMysteryBench](../concepts/biomysterybench.md) deliberately scores only the final answer against experimentally or clinically established truth, sidestepping the "multiple valid approaches" problem inherent to scientific work ([biomysterybench](../sources/biomysterybench.md)).
- **Stratification by human difficulty.** Splitting problems into a human-solvable set (76 problems) and a human-difficult set (23 problems, unsolvable by an expert panel) lets the benchmark separately measure capability *up to the human frontier* and capability *past it* ([biomysterybench](../sources/biomysterybench.md)).
- **Reliability is reported alongside accuracy.** Anthropic reports not just accuracy but the rate at which solutions are reproduced across independent attempts (≥4/5 times). On hard problems, accuracy stays high while reproducibility drops sharply — what the article calls "brittle reasoning paths." This reliability-vs.-accuracy distinction is presented as load-bearing for whether a model is useful for actual scientific work ([biomysterybench](../sources/biomysterybench.md)).
- **Tool-rich evaluation environment.** Models are given access to canonical bioinformatics tools (NCBI, Ensembl) and can install more via pip/conda — i.e., the benchmark measures the model in a working analyst's environment, not in a closed-book setting ([biomysterybench](../sources/biomysterybench.md)).
- **Cross-lab convergence.** The article cites concurrent CompBioBench work from Genentech and Roche reporting similar accuracy figures (Opus 4.6 = 81% overall, 69% on hardest), which Anthropic presents as evidence the benchmark numbers aren't an artifact of one design ([biomysterybench](../sources/biomysterybench.md)).

## Sources contributing to this topic

- [Evaluating Claude's bioinformatics research capabilities with BioMysteryBench](../sources/biomysterybench.md) — 2026-04-29 — 99-question bioinformatics benchmark; Opus 4.6 reaches 77.4% on human-solvable problems, Mythos Preview reaches 30% on human-difficult problems; brittleness on hard problems is the main reliability finding.

## Related concepts

- [BioMysteryBench](../concepts/biomysterybench.md)

## Related entities

- [Claude](../entities/claude.md)
