---
type: topic
title: Science
slug: science
created: 2026-05-10
updated: 2026-05-10
sources: [biomysterybench, introducing-anthropic-science, long-running-claude]
tags: [science]
---

# Science

Anthropic's research category covering [Claude](../entities/claude.md)'s use as a working scientific tool — running real research workflows, attempting expert-level problems, and being measured against ground-truth scientific outcomes rather than on knowledge-recall or proxy reasoning tasks.

## Where Anthropic's thinking stands

As of 2026-05, three sources contribute to this topic. They split into a **measurement artifact**, a **framing artifact**, and a **workflow artifact**:

- **Measurement** — [Evaluating Claude's bioinformatics research capabilities with BioMysteryBench](../sources/biomysterybench.md): an Anthropic-built 99-question bioinformatics benchmark, with objective ground-truth answers, tool access (NCBI, Ensembl, pip/conda), and difficulty stratification by what an expert panel could solve.
- **Framing** — [Introducing our Science Blog](../sources/introducing-anthropic-science.md): editorial announcement of a dedicated Science Blog with three streams (Features, Workflows, Field Notes), framing AI as transitioning from computational tasks to "parts of *cognition*," and explicitly naming hallucination, [sycophancy](../concepts/sycophancy.md), and brittle behavior on otherwise-trivial problems as live failure modes ([introducing-anthropic-science](../sources/introducing-anthropic-science.md)).
- **Workflow** — [Long-running Claude for scientific computing](../sources/long-running-claude.md): worked case study in which [Claude](../entities/claude.md) Opus 4.6, scaffolded by Claude Code inside `tmux` on an HPC cluster, autonomously implemented a differentiable cosmological Boltzmann solver ("CLAX") in JAX over a few days, reaching sub-percent agreement against the reference CLASS C codebase used by Planck and the Simons Observatory. The first ingested example of [long-running agents](../concepts/long-running-agents.md) doing real scientific work end to end.

Together, these establish several design choices that look likely to recur in this area:

- **Objective ground-truth, method-agnostic grading.** [BioMysteryBench](../concepts/biomysterybench.md) deliberately scores only the final answer against experimentally or clinically established truth, sidestepping the "multiple valid approaches" problem inherent to scientific work ([biomysterybench](../sources/biomysterybench.md)).
- **Stratification by human difficulty.** Splitting problems into a human-solvable set (76 problems) and a human-difficult set (23 problems, unsolvable by an expert panel) lets the benchmark separately measure capability *up to the human frontier* and capability *past it* ([biomysterybench](../sources/biomysterybench.md)).
- **Reliability is reported alongside accuracy.** Anthropic reports not just accuracy but the rate at which solutions are reproduced across independent attempts (≥4/5 times). On hard problems, accuracy stays high while reproducibility drops sharply — what the article calls "brittle reasoning paths." This reliability-vs.-accuracy distinction is presented as load-bearing for whether a model is useful for actual scientific work ([biomysterybench](../sources/biomysterybench.md)).
- **Tool-rich evaluation environment.** Models are given access to canonical bioinformatics tools (NCBI, Ensembl) and can install more via pip/conda — i.e., the benchmark measures the model in a working analyst's environment, not in a closed-book setting ([biomysterybench](../sources/biomysterybench.md)).
- **Cross-lab convergence.** The article cites concurrent CompBioBench work from Genentech and Roche reporting similar accuracy figures (Opus 4.6 = 81% overall, 69% on hardest), which Anthropic presents as evidence the benchmark numbers aren't an artifact of one design ([biomysterybench](../sources/biomysterybench.md)).
- **Framing: "AI as cognition, still in beta."** The Science Blog announcement positions AI's contribution to science as moving from computational tasks to "parts of *cognition*" while explicitly conceding that current models remain "in many ways, still in beta" — capable of superhuman scientific work in some workflows but also of hallucination, sycophancy, and brittleness on problems "a domain practitioner would find trivial" ([introducing-anthropic-science](../sources/introducing-anthropic-science.md)).
- **Open institutional questions.** The Science Blog explicitly flags three open questions it will pursue: what scientific **apprenticeship** becomes when AI shoulders much execution; how **trust in scientific literature** is maintained as AI's authoring role expands; and what **"scientist"** means when execution constraints ease ([introducing-anthropic-science](../sources/introducing-anthropic-science.md)).
- **Long-horizon agentic coding for scientific work.** Multi-day agentic runs scaffolded by a stable plan document (`CLAUDE.md`), a persistent changelog, a reference test oracle, git-coordinated commits, and an iteration wrapper (the "Ralph loop") plus an explicit GSD prompt to mitigate "agentic laziness" can collapse "months to years of researcher-time" into "a few days" on tasks with a clean numerical oracle. The CLAX run reached sub-percent agreement against CLASS in days; the resulting solver is **not production-grade outside well-tested regimes**, and the agent burned hours on domain-elementary mistakes (gauge conventions) that a cosmologist would have caught instantly ([long-running-claude](../sources/long-running-claude.md)). See [long-running agents](../concepts/long-running-agents.md).

## Sources contributing to this topic

- [Long-running Claude for scientific computing](../sources/long-running-claude.md) — 2026-03-23 — Workflow case study: Claude Opus 4.6 builds a differentiable cosmological Boltzmann solver ("CLAX") in JAX over a few days, reaching sub-percent agreement vs. the reference CLASS C codebase, scaffolded by Claude Code inside `tmux` on an HPC cluster with the Ralph loop, a persistent CHANGELOG, and a continuous test oracle.
- [Introducing our Science Blog](../sources/introducing-anthropic-science.md) — 2026-03-23 — Editorial announcement of Anthropic's Science Blog (Features / Workflows / Field Notes); frames AI as moving from computation to cognition, flags hallucination + sycophancy + brittleness as current failure modes, and names apprenticeship, literature trust, and the redefinition of "scientist" as open questions.
- [Evaluating Claude's bioinformatics research capabilities with BioMysteryBench](../sources/biomysterybench.md) — 2026-04-29 — 99-question bioinformatics benchmark; Opus 4.6 reaches 77.4% on human-solvable problems, Mythos Preview reaches 30% on human-difficult problems; brittleness on hard problems is the main reliability finding.

## Related concepts

- [BioMysteryBench](../concepts/biomysterybench.md)
- [Long-running agents](../concepts/long-running-agents.md) — multi-day agentic coding scaffolded for reference-oracle scientific tasks; the worked example sits in this topic.
- [AI agents](../concepts/agents.md) — the four-layer architecture instantiated by the CLAX run.
- [Sycophancy](../concepts/sycophancy.md) — listed by the Science Blog as a current failure mode for AI-in-science alongside hallucination and brittleness.

## Related entities

- [Claude](../entities/claude.md)
