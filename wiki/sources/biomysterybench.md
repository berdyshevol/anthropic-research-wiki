---
type: source
title: Evaluating Claude's bioinformatics research capabilities with BioMysteryBench
slug: biomysterybench
url: https://www.anthropic.com/research/Evaluating-Claude-For-Bioinformatics-With-BioMysteryBench
published: 2026-04-29
fetched: 2026-05-09
created: 2026-05-10
updated: 2026-05-10
category: Science
authors: Brianna (researcher on discovery team)
sources: [biomysterybench]
tags: [science, bioinformatics, evaluation, benchmark, claude]
---

# Evaluating Claude's bioinformatics research capabilities with BioMysteryBench

## TL;DR

Anthropic built **BioMysteryBench**, a 99-question bioinformatics benchmark with objective ground-truth answers, to measure how [Claude](../entities/claude.md) performs on real scientific tasks. On the 76 problems a panel of human experts could solve, **Claude Opus 4.6 reaches 77.4% accuracy**; on the 23 problems experts could not solve, **Claude Mythos Preview reaches 30%** — i.e., the model solves problems no human in the panel could. The headline caveat is reliability: on hard problems, Opus 4.6 only solved 44% of attempted problems ≥4/5 times, indicating many wins are "brittle reasoning paths rather than reliably reproducible solutions."

## Key claims

- **Solid generation-over-generation gains.** Anthropic reports "solid improvement across generations" of Claude on the benchmark ([biomysterybench](biomysterybench.md)).
- **Human-solvable subset.** On 76 problems solved by an expert panel, [Claude](../entities/claude.md) Opus 4.6 reaches **77.4% accuracy** ([biomysterybench](biomysterybench.md)).
- **Human-difficult subset.** On 23 problems the expert panel could *not* solve, **Claude Mythos Preview reaches 30%** — solving problems beyond what human experts in the panel managed ([biomysterybench](biomysterybench.md)).
- **Reliability gap by difficulty.** On the human-solvable set, Opus 4.6 solved 86% of problems ≥4/5 times. On the difficult set this drops to 44% — the article calls these "brittle reasoning paths rather than reliably reproducible solutions" ([biomysterybench](biomysterybench.md)).
- **Two recurring problem-solving strategies.** "Know-it-all" — leveraging knowledge from "structural biology, molecular profiles, and meta-analysis from hundreds of thousands of papers" — and "knowing when you don't know" — trying multiple approaches and converging on agreement ([biomysterybench](biomysterybench.md)).

## Methods / setup

- **Benchmark scope.** 99 questions across bioinformatics fields, designed by domain experts ([biomysterybench](biomysterybench.md)).
- **Question construction.** Built around "controlled, objective properties" rather than subjective scientific conclusions, with objective ground-truth answers from experimental or clinical findings ([biomysterybench](biomysterybench.md)).
- **Tooling provided to the model.** Access to canonical bioinformatics tools (NCBI, Ensembl) plus the ability to install additional tools via pip and conda ([biomysterybench](biomysterybench.md)).
- **Grading.** Method-agnostic — only the final answer is graded, not the chosen approach ([biomysterybench](biomysterybench.md)).
- **Difficulty stratification.** A panel of human experts attempted every problem; problems were partitioned into a 76-problem human-solvable set and a 23-problem human-difficult set ([biomysterybench](biomysterybench.md)).

### Three challenges in scientific evaluation that BioMysteryBench addresses

The article frames the design around three challenges Anthropic identifies in scientific evaluation ([biomysterybench](biomysterybench.md)):

1. **Multiple valid approaches.** Different researchers use legitimate but divergent methodologies for the same question.
2. **Subjective decisions with variable outcomes.** Choices made over noisy biological datasets can produce entirely different conclusions.
3. **Unsolved human problems.** The most impactful tasks remain unsolved by humans — making it hard to score model attempts against ground truth.

### Example task types

Identifying human organs from single-cell RNA-seq datasets; determining knocked-out genes from RNA-seq comparisons; identifying parentage from whole-genome sequencing; classifying ChIP-seq samples versus controls; cell-type identification from histone modification peaks ([biomysterybench](biomysterybench.md)).

## Findings

- Reliability is the key empirical finding: model accuracy is real but unevenly *reproducible*, especially on harder problems where many solutions appear to be "brittle reasoning paths" ([biomysterybench](biomysterybench.md)).
- Mythos Preview's 30% on human-difficult problems is a concrete instance of a Claude model exceeding the panel's reach on a controlled benchmark ([biomysterybench](biomysterybench.md)).
- The two-strategy framing ("know-it-all" vs. "knowing when you don't know") is offered as a qualitative description of how Claude actually approaches these problems, not as a measured taxonomy ([biomysterybench](biomysterybench.md)).

## Open questions / limitations

- "For tasks that neither humans nor models have solved, we can never be fully certain whether they're impossible or just extraordinarily difficult." This is the core epistemic limit on the human-difficult portion of the benchmark ([biomysterybench](biomysterybench.md)).
- Brittleness of solutions on hard problems (44% solved ≥4/5 times) is flagged as the main reliability concern ([biomysterybench](biomysterybench.md)).
- The expert panel is presented as the benchmark for "human-solvable" but its size and composition aren't quantified in the article ([biomysterybench](biomysterybench.md)).

## Connections

- **Concurrent corroboration.** The article notes that **CompBioBench** (concurrent work by Genentech and Roche) reports converging results: Opus 4.6 = 81% overall and 69% on the hardest subset ([biomysterybench](biomysterybench.md)).
- **Comparison taxonomy of related benchmarks.** The article situates BioMysteryBench against:
  - knowledge-focused benchmarks: MMLU-Pro, GPQA, LAB-Bench
  - advanced-reasoning benchmarks: FrontierScience, Humanity's Last Exam
  - workflow-oriented benchmarks: BLADE, BixBench, SciGym
  ([biomysterybench](biomysterybench.md))
- **Resources.** The BioMysteryBench dataset is published on Hugging Face; additional context at claude.com/lifesciences ([biomysterybench](biomysterybench.md)).
- This is the first source ingested into the wiki under [Science](../topics/science.md). It introduces a reliability-vs.-accuracy distinction that is conceptually adjacent to the alignment-evaluation worldview tracked under [Alignment](../topics/alignment.md) — accuracy isn't enough if performance isn't reproducible.
- Claude model versions named — Opus 4.6, Mythos Preview — overlap with the rosters used in [Teaching Claude why](teaching-claude-why.md), [Natural Language Autoencoders](natural-language-autoencoders.md), and [How people ask Claude for personal guidance](claude-personal-guidance.md), reinforcing that capability and behavior gains are reported across the same release line.
