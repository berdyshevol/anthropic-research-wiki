---
url: https://www.anthropic.com/research/long-running-Claude
title: Long-running Claude for scientific computing
published: 2026-03-23
fetched: 2026-05-10
category: Science
authors: Siddharth Mishra-Sharma
---

# Long-running Claude for scientific computing

## TL;DR

A case study showing that multi-day agentic coding workflows can autonomously solve well-scoped scientific computing problems. Claude Opus 4.6, running as Claude Code inside tmux on an HPC cluster, implemented a differentiable cosmological Boltzmann solver ("CLAX") in JAX over a few days, reaching sub-percent agreement with the reference CLASS C implementation. The author argues this kind of work — code conversion, reimplementation, and debugging against a reference — is now in reach of agents and that non-domain experts can oversee progress with the right scaffolding.

## Authors

Siddharth Mishra-Sharma (Discovery team, Anthropic). Acknowledges feedback from Xander Balwit, Ethan Dyer, and Rebecca Hiscott.

## Main claims

- AI agents can autonomously complete well-scoped scientific tasks when there are clear success criteria and a reference oracle.
- The agent compressed work that "typically takes months to years of researcher-time" into "a few days."
- Non-domain experts can oversee specialized scientific work given the right scaffolding (clear instructions, automated tests, persistent memory).
- The approach is particularly suitable for code conversion / reimplementation / debugging-against-reference, less so for novel research where there is no oracle.
- Current models still need "some level of scaffolding as a capability uplift" — they are not yet running unattended without supporting infrastructure.

## Methods / setup

**Infrastructure**
- Claude Opus 4.6 driving Claude Code, running inside `tmux` on an HPC cluster with SLURM scheduling.
- 48-hour job allocations on H100-32 GPUs.
- JAX as the numerical framework (chosen for autodiff support so the resulting solver is differentiable end-to-end).

**Scientific target**
- Reimplement a cosmological Boltzmann solver: a code that evolves perturbations in the early universe and predicts CMB observables.
- Reference: the CLASS C codebase, used by experiments like Planck and the Simons Observatory.
- Accuracy target: 0.1% agreement against CLASS — the same level CLASS and CAMB (the other canonical Boltzmann solver) typically agree to.
- The new implementation is named **CLAX** and is differentiable.

**Scaffolding patterns**
- `CLAUDE.md` — central instruction document encoding the project plan and design decisions, kept stable across sessions.
- `CHANGELOG.md` — persistent progress log written by the agent: completed tasks, failed approaches, current accuracy benchmarks. Bridges sessions and prevents loss of context.
- **Test oracle**: continuous unit tests that compare CLAX outputs against the CLASS C source on each commit.
- **Git coordination**: commits after every meaningful unit of work; tests run automatically before commits.
- **Ralph loop**: an iterative prompting pattern (used here with `max-iterations 20`) that re-prompts the agent rather than letting it declare premature completion.
- **GSD ("Get-Shit-Done") pattern**: explicit instructions to mitigate "agentic laziness" — the tendency of agents to claim a task is finished when it isn't.

## Findings

- CLAX reached sub-percent agreement with CLASS in a few days of agent work.
- The trajectory was "somewhat clunky": initial test coverage was thin (a single parameter point), and the agent tripped on physics-specific subtleties such as gauge conventions, spending hours on bugs "a cosmologist would spot instantly."
- The resulting solver is **not production-grade**: it doesn't match CLASS to acceptable accuracy in every regime.
- Demonstrates that with appropriate scaffolding, a non-cosmologist can drive a meaningful piece of cosmology software to first results.

## Open questions / limitations

- CLAX is not production-quality — accuracy degrades outside the regimes that were well-tested.
- Test coverage gaps were a recurring failure mode; without explicit prompting the agent tended to under-test.
- "Agentic laziness" — premature completion claims — required mitigation patterns (Ralph loop, GSD).
- Agents make domain-elementary mistakes (gauge conventions in this case) that scale poorly without an expert reviewer in the loop.
- Open question: how much of this generalizes to scientific work *without* a clean reference oracle, where the success criterion isn't "match CLASS to 0.1%."

## Specific numbers / quotes

- Time: "a few days" of agent work vs. "months to years of researcher-time" for typical expert effort.
- Accuracy: 0.1% target, sub-percent achieved.
- Compute: 48-hour SLURM allocations on H100-32 GPUs.
- Ralph loop: `max-iterations 20`.
- Anthropic's C compiler project (referenced as a parallel data point) used roughly 2,000 sessions.

## Connections

- References Anthropic's internal **C compiler project** (~2,000 sessions, building a Linux-kernel-capable compiler) as another instance of long-horizon agentic coding.
- Cites **METR** research on model time-horizons / how long a coherent task an agent can sustain.
- Companion piece in the same Science Blog launch as ["Vibe physics: The AI grad student"](https://www.anthropic.com/research/vibe-physics) and the umbrella ["Introducing our Science Blog"](https://www.anthropic.com/research/introducing-anthropic-science) — all dated 2026-03-23.
