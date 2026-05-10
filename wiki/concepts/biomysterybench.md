---
type: concept
title: BioMysteryBench
slug: biomysterybench
created: 2026-05-10
updated: 2026-05-10
sources: [biomysterybench]
tags: [science, benchmark, bioinformatics, evaluation]
---

# BioMysteryBench

A 99-question bioinformatics benchmark built by Anthropic to evaluate [Claude](../entities/claude.md) on real scientific tasks with objective ground-truth answers, designed around three challenges that make scientific evaluation hard: multiple valid methodologies, subjective decisions over noisy data, and the existence of problems unsolved by humans ([biomysterybench](../sources/biomysterybench.md)).

## What we know

### Design

- **99 questions across bioinformatics fields**, designed by domain experts ([biomysterybench](../sources/biomysterybench.md)).
- **Objective ground-truth answers** drawn from experimental or clinical findings ([biomysterybench](../sources/biomysterybench.md)).
- **Method-agnostic grading** — only the final answer is scored, not the path to it ([biomysterybench](../sources/biomysterybench.md)).
- **Tool access in evaluation.** Models can use canonical bioinformatics tools (NCBI, Ensembl) and install more via pip/conda ([biomysterybench](../sources/biomysterybench.md)).
- **Difficulty stratification.** A human expert panel attempted every question; problems split into 76 human-solvable and 23 human-difficult ([biomysterybench](../sources/biomysterybench.md)).

### Example task types

Identifying human organs from single-cell RNA-seq datasets; determining knocked-out genes from RNA-seq comparisons; identifying parentage from whole-genome sequencing; classifying ChIP-seq samples versus controls; cell-type identification from histone modification peaks ([biomysterybench](../sources/biomysterybench.md)).

### Reported results

- **Claude Opus 4.6 = 77.4%** on the 76-problem human-solvable subset ([biomysterybench](../sources/biomysterybench.md)).
- **Claude Mythos Preview = 30%** on the 23-problem human-difficult subset (problems the expert panel could not solve) ([biomysterybench](../sources/biomysterybench.md)).
- **Reliability split.** Opus 4.6 solved 86% of human-solvable problems ≥4/5 times, but only 44% of human-difficult problems ≥4/5 times — Anthropic characterizes the latter as "brittle reasoning paths rather than reliably reproducible solutions" ([biomysterybench](../sources/biomysterybench.md)).
- **Solid improvement across generations** is the qualitative summary Anthropic offers across the Claude versions tested ([biomysterybench](../sources/biomysterybench.md)).

### Observed problem-solving strategies

The article describes two strategies Claude used on hard problems ([biomysterybench](../sources/biomysterybench.md)):

- **"Know-it-all"** — leveraging a broad knowledge base ("structural biology, molecular profiles, and meta-analysis from hundreds of thousands of papers") to attack problems requiring meta-analysis or database synthesis.
- **"Knowing when you don't know"** — trying multiple approaches when uncertain and choosing the answer multiple approaches converged on.

### Position relative to other benchmarks

The article situates BioMysteryBench against three families of evaluations ([biomysterybench](../sources/biomysterybench.md)):

- **Knowledge-focused:** MMLU-Pro, GPQA, LAB-Bench
- **Advanced reasoning:** FrontierScience, Humanity's Last Exam
- **Workflow-oriented:** BLADE, BixBench, SciGym
- **Concurrent:** CompBioBench (Genentech and Roche), reporting Opus 4.6 = 81% overall and 69% on the hardest subset — converging with BioMysteryBench's findings.

### Limitations

- For problems neither humans nor models have solved, "we can never be fully certain whether they're impossible or just extraordinarily difficult" ([biomysterybench](../sources/biomysterybench.md)).
- Brittleness on hard problems (44% solved ≥4/5 times) is the main reproducibility caveat ([biomysterybench](../sources/biomysterybench.md)).

### Resources

- Dataset published on Hugging Face ([biomysterybench](../sources/biomysterybench.md)).
- Additional context at claude.com/lifesciences ([biomysterybench](../sources/biomysterybench.md)).

## Sources

- [Evaluating Claude's bioinformatics research capabilities with BioMysteryBench](../sources/biomysterybench.md)

## Related

- Topic: [Science](../topics/science.md)
- Entity: [Claude](../entities/claude.md)
