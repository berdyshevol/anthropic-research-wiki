---
type: concept
title: Long-running agents
slug: long-running-agents
created: 2026-05-10
updated: 2026-05-10
sources: [long-running-claude, introducing-anthropic-science]
tags: [agents, scientific-computing, workflow]
---

# Long-running agents

A specialization of [AI agents](agents.md) where the workload is *multi-day* rather than per-conversation. The agent works on one project across many sessions, with persistent state carried in repository artifacts (a stable plan document, a running changelog, version-controlled code), and the success criterion is typically a numerical match against a reference oracle rather than user satisfaction in a single chat.

## What we know

### Worked example: scientific computing (CLAX)

[Long-running Claude for scientific computing](../sources/long-running-claude.md) is the wiki's first detailed worked example. [Claude](../entities/claude.md) Opus 4.6, driven by Claude Code inside `tmux` on an HPC cluster, autonomously built a differentiable cosmological Boltzmann solver ("CLAX") in JAX over a few days, reaching **sub-percent agreement** against the reference CLASS C implementation (target: 0.1% — the level CLASS and CAMB typically agree to). The author estimates the same work would normally take "months to years of researcher-time" ([long-running-claude](../sources/long-running-claude.md)).

### Operational scaffolding

Five named patterns from the CLAX run:

- **Stable plan document** (`CLAUDE.md`) — encodes the project plan and design decisions across sessions.
- **Persistent changelog** (`CHANGELOG.md`) — agent-written log of completed tasks, failed approaches, and current accuracy benchmarks. The mechanism by which state survives session boundaries.
- **Reference oracle in tests** — continuous unit tests comparing the agent's output against an authoritative existing implementation; run automatically before commits.
- **Git coordination** — commits after every meaningful unit of work.
- **Iteration wrapper to defeat premature completion** — the **Ralph loop** (run with `max-iterations 20`) plus a **GSD ("Get-Shit-Done") pattern** prompt explicitly designed to mitigate "agentic laziness," the tendency of agents to declare a task finished when it isn't ([long-running-claude](../sources/long-running-claude.md)).

Compute scaffolding for the same run: 48-hour SLURM allocations on H100-32 GPUs, with the agent loop running inside `tmux` so it survives disconnections ([long-running-claude](../sources/long-running-claude.md)).

### Mapping to the four-layer agent architecture

The CLAX run is a clean instantiation of the [four-layer agent architecture](agents.md):

- **Model:** [Claude](../entities/claude.md) Opus 4.6.
- **Harness:** Claude Code + Ralph loop + `CLAUDE.md` plan + GSD prompt.
- **Tools:** JAX, SLURM, git, the CLASS C source as oracle.
- **Environment:** `tmux` session on an H100-32 HPC cluster ([long-running-claude](../sources/long-running-claude.md)).

### Cross-reference: the C compiler project

[Long-running Claude for scientific computing](../sources/long-running-claude.md) explicitly cites Anthropic's internal **C compiler project** — building a Linux-kernel-capable C compiler over roughly **2,000 sessions** — as another instance of the same pattern at a longer horizon. Not separately ingested in this wiki.

### Editorial frame

[Introducing our Science Blog](../sources/introducing-anthropic-science.md), the Science Blog announcement co-published on the same day, forward-references the CLAX piece as "a tutorial on orchestrating long-running tasks for scientific computation," embedding the long-running-agents pattern into Anthropic's broader "AI as cognition, still in beta" frame for AI-in-science ([introducing-anthropic-science](../sources/introducing-anthropic-science.md)).

### Suitability

Anthropic's stated suitability criteria for the pattern (from the CLAX piece):

- Tasks should be **well-scoped** with clear success criteria.
- A **reference oracle** is most effective — code conversion, reimplementation, and debugging-against-reference are highlighted as ideal cases.
- **Non-domain experts** can supervise specialized work given the right scaffolding ([long-running-claude](../sources/long-running-claude.md)).

## Open questions

- **Generalization beyond reference-oracle tasks.** The wiki's worked example succeeded because "match CLASS to 0.1%" is an unambiguous oracle. It is open whether the same workflow generalizes to scientific work without such an oracle ([long-running-claude](../sources/long-running-claude.md)).
- **Domain-expertise gap.** Agents make elementary domain mistakes (e.g., gauge conventions in CLAX) a domain expert would catch instantly; how this scales without an expert in the loop is unclear ([long-running-claude](../sources/long-running-claude.md)).
- **Agentic laziness.** Premature completion claims required explicit mitigation. Whether future models will need the Ralph-loop / GSD scaffolding intrinsically is open ([long-running-claude](../sources/long-running-claude.md)).
- **Test coverage gaps.** Without explicit prompting, the agent under-tested. Treated as a recurring failure mode rather than a one-off ([long-running-claude](../sources/long-running-claude.md)).

## Sources

- [Long-running Claude for scientific computing](../sources/long-running-claude.md) — worked example: CLAX, sub-percent vs. CLASS in a few days; the five named scaffolding patterns; the four-layer mapping; suitability criteria; the C compiler project as a cross-reference.
- [Introducing our Science Blog](../sources/introducing-anthropic-science.md) — editorial framing; forward-references the CLAX piece as a long-running-tasks tutorial.

## Related

- Concept: [AI agents](agents.md) — the broader four-layer architecture this is a multi-day specialization of.
- Topic: [Science](../topics/science.md) — the venue where the worked example sits.
- Entity: [Claude](../entities/claude.md) — Opus 4.6 is the model in the worked example.
