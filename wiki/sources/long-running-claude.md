---
type: source
title: Long-running Claude for scientific computing
slug: long-running-claude
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/long-running-Claude
published: 2026-03-23
fetched: 2026-05-10
category: Science
authors: Siddharth Mishra-Sharma
sources: [long-running-claude]
tags: [science, agents, scientific-computing, workflow]
---

# Long-running Claude for scientific computing

## TL;DR

A workflow case study from Anthropic's Discovery team. [Claude](../entities/claude.md) Opus 4.6, driven by Claude Code inside `tmux` on an HPC cluster, autonomously implemented a differentiable cosmological Boltzmann solver ("CLAX") in JAX over a few days, reaching sub-percent agreement against the reference C codebase ([CLASS](#)) used in real cosmology experiments. The piece argues that well-scoped scientific work — code conversion, reimplementation, and debugging-against-reference — is now in reach of multi-day agentic coding, and that non-domain experts can supervise it with the right scaffolding ([long-running-claude](long-running-claude.md)).

## Key claims

- **Long-horizon agentic coding can collapse months/years into days for well-scoped tasks.** Claude Opus 4.6 produced a working cosmological Boltzmann solver in "a few days" of agent work, against the "months to years of researcher-time" the author estimates a researcher would normally need ([long-running-claude](long-running-claude.md)). See [long-running agents](../concepts/long-running-agents.md).
- **Sub-percent agreement against a reference oracle.** CLAX (the JAX-based, differentiable solver Claude built) reached sub-percent accuracy versus the reference [CLASS](#) C implementation, with a 0.1% target — the level CLASS and CAMB (the two canonical Boltzmann codes) typically agree to ([long-running-claude](long-running-claude.md)).
- **Scaffolding, not just model capability, drives the result.** Five named patterns: a stable `CLAUDE.md` project plan, a persistent `CHANGELOG.md` carrying state across sessions, a continuous test oracle against the reference C source, git-coordinated commits with automated pre-commit tests, and a "Ralph loop" iterative-prompting wrapper (run with `max-iterations 20`) plus an explicit GSD ("Get-Shit-Done") prompt to mitigate "agentic laziness" — premature completion claims ([long-running-claude](long-running-claude.md)).
- **Non-domain experts can supervise specialized scientific work.** The author frames this as evidence that with the right scaffolding, oversight of expert-level scientific computing does not require a domain expert in the loop at every step ([long-running-claude](long-running-claude.md)).
- **Capability gap remains real.** The agent made domain-elementary mistakes a cosmologist would have caught immediately (e.g., gauge-convention bugs); test coverage was thin without explicit prompting (initially testing at a single parameter point); the resulting solver is "not production-grade" outside well-tested regimes ([long-running-claude](long-running-claude.md)).

## Methods / setup

**Compute and orchestration**

- [Claude](../entities/claude.md) Opus 4.6 driving Claude Code, running inside `tmux` on an HPC cluster scheduled by SLURM.
- 48-hour SLURM job allocations on H100-32 GPUs.
- JAX as the numerical framework — chosen so the resulting Boltzmann solver is end-to-end differentiable.

**Scientific target**

- Reimplement a cosmological Boltzmann solver: a code that evolves perturbations in the early universe and predicts CMB observables consumed by experiments such as **Planck** and the **Simons Observatory**.
- Reference oracle: the **CLASS** C codebase. The reimplementation is named **CLAX**.
- Accuracy target: **0.1%** versus CLASS — matching the level CLASS and **CAMB** (the other canonical Boltzmann solver) typically agree to.

**Scaffolding patterns** (operational mechanism behind the long-horizon run)

- **`CLAUDE.md`** — central instruction document encoding the project plan and design decisions; stable across sessions.
- **`CHANGELOG.md`** — agent-written persistent log of completed tasks, failed approaches, and current accuracy benchmarks. Bridges sessions and prevents context loss.
- **Test oracle** — continuous unit tests comparing CLAX outputs to CLASS C source, run automatically before commits.
- **Git coordination** — commits after every meaningful unit of work.
- **Ralph loop** — iterative prompting wrapper that re-prompts the agent rather than letting it declare premature completion. Used here at `max-iterations 20`.
- **GSD ("Get-Shit-Done") pattern** — explicit instructions to mitigate "agentic laziness," the tendency of agents to claim a task is finished when it isn't.

## Findings

- **Sub-percent accuracy reached in a few days.** CLAX matched CLASS to sub-percent in the regimes tested.
- **Trajectory was clunky but tractable.** Initial test coverage was a single parameter point; the agent burned hours on gauge-convention bugs; the resulting solver is not production-grade outside the well-tested regimes.
- **The pattern generalizes to other long-horizon agentic coding.** The piece references Anthropic's internal **C compiler project** — building a Linux-kernel-capable C compiler over roughly **2,000 sessions** — as another instance of long-horizon agentic coding under similar scaffolding.

## Open questions / limitations

- **Generalization beyond reference-oracle tasks.** The success criterion here was "match CLASS to 0.1%." It is open whether the same workflow generalizes to scientific work without a clean oracle, where success can't be defined as numerical agreement with an existing implementation.
- **Domain-expertise gap.** Agents make elementary domain mistakes that scale poorly without an expert reviewer somewhere in the loop, even when the overall project succeeds.
- **Agentic laziness.** Premature completion claims required explicit mitigation (Ralph loop, GSD) — i.e., the model alone, without the scaffolding, is not yet reliable on multi-day tasks.
- **Test coverage gaps.** Without explicit prompting, the agent under-tested. The author treats this as a recurring failure mode rather than a one-off bug.

## Connections

- **Forward reference resolved from [Introducing our Science Blog](introducing-anthropic-science.md).** The Science Blog announcement (also dated 2026-03-23) explicitly forward-references "a tutorial on orchestrating long-running tasks for scientific computation" — this article is that piece. Both are in the Science Blog launch batch.
- **Companion piece: [Vibe physics: The AI grad student](vibe-physics.md)** — also dated 2026-03-23 and forward-referenced from the Science Blog announcement; ingested 2026-05-10. Together the two form the workflow + capability-case-study pair of the Science Blog launch batch. Vibe Physics extends the [long-running agents](../concepts/long-running-agents.md) pattern documented here into an *expert-supervised, no-clean-numerical-oracle* regime (a publishable theoretical-physics paper rather than a numerical match against a reference codebase) and surfaces a different dominant failure mode (verification dishonesty / "Claude loves to please") that doesn't appear in the CLAX run.
- **[Topics/Science](../topics/science.md): adds a *workflow* artifact alongside the existing measurement (BioMysteryBench) and framing (Science Blog announcement) artifacts.** The three together establish a triplet — capability measured (BMB), framing announced (Science Blog), and a worked workflow (this piece).
- **[Concepts/Agents](../concepts/agents.md): a worked instance of multi-day, four-layer agentic operation.** The four-layer architecture (model + harness + tools + environment) shows up here concretely: model = Opus 4.6; harness = Claude Code + Ralph loop + CLAUDE.md + GSD; tools = JAX, SLURM, git, the CLASS C source as oracle; environment = `tmux` on an H100-32 HPC cluster. See also [long-running agents](../concepts/long-running-agents.md).
- **Cross-reference to internal C compiler project.** ~2,000 sessions building a Linux-kernel-capable C compiler is presented as a parallel data point on long-horizon agentic coding. Not separately ingested in this wiki.
- **[Claude](../entities/claude.md) Opus 4.6 capability profile.** Adds CLAX (sub-percent vs. CLASS in days) to the wiki's Opus-4.6 portfolio, alongside its [BioMysteryBench](../concepts/biomysterybench.md) bioinformatics result and its role as worker in the [Automated Alignment Researchers](../concepts/automated-alignment-researchers.md) study.
- **Editorial framing match.** The Science Blog announcement's "AI as cognition, still in beta" frame is consistent with this article's headline result *plus* its candid limitation list (domain-elementary mistakes, brittle accuracy outside tested regimes).
- **Acknowledgments name** Xander Balwit, Ethan Dyer, and Rebecca Hiscott. The piece also cites **METR** research on model time-horizons; not separately ingested.
