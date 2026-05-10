---
url: https://www.anthropic.com/research/Evaluating-Claude-For-Bioinformatics-With-BioMysteryBench
title: Evaluating Claude's bioinformatics research capabilities with BioMysteryBench
published: 2026-04-29
fetched: 2026-05-09
category: Science
authors: Brianna (researcher on discovery team)
---

# BioMysteryBench: Evaluating Claude's Bioinformatics Capabilities

Anthropic developed BioMysteryBench, a bioinformatics benchmark to evaluate Claude's performance on real-world scientific tasks while addressing fundamental challenges in scientific evaluation.

## Key results

- "Solid improvement across generations."
- On 76 human-solvable problems: **Claude Opus 4.6 = 77.4% accuracy**.
- On 23 human-difficult problems (unsolvable by expert panels): **Claude Mythos Preview = 30% accuracy**.
- Claude Mythos Preview solved problems that domain expert panels could not.

## Critical reliability finding

Problem-solving reliability differs sharply by task difficulty:

- On **human-solvable** tasks: Opus 4.6 solved problems strongly (86% solved ≥4/5 times).
- On **difficult** tasks: this dropped to 44%, indicating many successful solutions were **"brittle reasoning paths rather than reliably reproducible solutions."**

## Benchmark design

99 questions across bioinformatics fields, created by domain experts based on "controlled, objective properties" rather than subjective scientific conclusions.

- Access to canonical bioinformatics tools (NCBI, Ensembl)
- Ability to install additional tools via pip and conda
- Method-agnostic grading focused on final answers
- Objective ground-truth answers from experimental or clinical findings

## Three challenges in scientific evaluation

1. **Multiple valid approaches** — different researchers use legitimate but divergent methodologies
2. **Subjective decisions with variable outcomes** — choices in noisy biological datasets can produce entirely different conclusions
3. **Unsolved human problems** — the most impactful tasks remain unsolved by humans

## Claude's problem-solving strategies

**"Know-it-all"** — Claude leveraged its knowledge base ("information about structural biology, molecular profiles, and meta-analysis from hundreds of thousands of papers") to solve human-difficult problems requiring meta-analyses or database synthesis.

**"Knowing when you don't know"** — When uncertain, Claude tried "multiple different ways of solving the problem and chose the answer that multiple approaches converged on."

## Example tasks

- Identifying human organs from single-cell RNA-seq datasets
- Determining knocked-out genes from RNA-seq comparisons
- Identifying parentage from whole-genome sequencing
- Classifying ChIP-seq samples versus controls
- Cell type identification from histone modification peaks

## Comparison with related benchmarks

- **MMLU-Pro, GPQA, LAB-Bench** — knowledge-focused
- **FrontierScience, Humanity's Last Exam** — advanced reasoning
- **BLADE, BixBench, SciGym** — workflow-oriented
- **CompBioBench** (concurrent work, Genentech and Roche) — converging results: Opus 4.6 = 81% overall, 69% on hardest

## Limitations

"For tasks that neither humans nor models have solved, we can never be fully certain whether they're impossible or just extraordinarily difficult."

## Resources

- BioMysteryBench dataset on Hugging Face
- claude.com/lifesciences for additional information
