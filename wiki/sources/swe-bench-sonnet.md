---
type: source
title: Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet
slug: swe-bench-sonnet
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/swe-bench-sonnet
published: 2024-10-30
fetched: 2026-05-10
category: Product
authors: Erik Schluntz (primary); Simon Biggs, Dawn Drain, Eric Christiansen, Shauna Kravec, Felipe Rosso, Nova DasSarma, Ven Chandrasekaran (acknowledged contributors)
sources: [swe-bench-sonnet]
tags: [agents, swe-bench, aci, tools, claude-3-5-sonnet, product]
---

# Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet

## TL;DR

The "new" [Claude](../entities/claude.md) 3.5 Sonnet (released October 22, 2024) reaches **49% on [SWE-bench](https://www.swebench.com/) Verified**, beating the previous state-of-the-art **45%** and Anthropic's own prior Claude 3.5 Sonnet at **33%** ([swe-bench-sonnet](swe-bench-sonnet.md)). The article is the **direct empirical predecessor** to [Building Effective Agents](building-effective-agents.md) — same primary author (Erik Schluntz), same SWE-bench solver, and the source of the "**we spent more time optimizing tools than the overall prompt**" headline that [building-effective-agents](building-effective-agents.md) (~7 weeks later) elevates into the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) design discipline. Two-tool minimalist scaffold (a `bash` tool and an `str_replace_editor` edit tool), absolute-filepath argument shape (the canonical poka-yoke example), and a five-step suggested-approach prompt — the concrete artifacts behind the later prescriptive essay.

## Key claims

- **Headline.** Claude 3.5 Sonnet (new) reaches **49% on SWE-bench Verified**, vs. previous SOTA 45%, Claude 3.5 Sonnet (old) 33%, and Claude 3 Opus 22% — Anthropic's first ingested benchmark-anchored claim that Claude is the frontier model on real-world software-engineering work ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Minimalist scaffold.** "Give as much control as possible to the language model itself, and keep the scaffolding minimal." Two tools (bash + str_replace_editor), one prompt with five suggested steps, and no enforced execution order — predecessor of the *start simple* editorial line in [Building Effective Agents](building-effective-agents.md) ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **ACI lessons originate here.** Detailed tool descriptions (escape sequences, persistent state, background processes for `bash`; line-number-free string-replacement editing for `str_replace_editor`) and **enforced absolute filepaths** are the concrete origin of the **poka-yoke** prescription [Building Effective Agents](building-effective-agents.md) later generalizes ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Self-correction and exploration.** Updated 3.5 Sonnet "demonstrates enhanced self-correction and capacity to attempt multiple solution strategies rather than repeating failures" — the agentic-behavior delta the per-attempt jump (33% → 49%) tracks ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Behavioral envelope.** Successful task completions span **12 to 100+ turns**; many tasks consume **>100k tokens** — the operational cost the later [Building Effective Agents](building-effective-agents.md) editorial line ("agentic systems often trade latency and cost for better task performance") generalizes ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Open invitation.** "We feel confident that developers building with the new Claude 3.5 Sonnet will quickly find new, better ways to improve SWE-bench scores" — predecessor of the *give the model API access, not a framework* posture in [Building Effective Agents](building-effective-agents.md) ([swe-bench-sonnet](swe-bench-sonnet.md)).

## Methods / setup

### Benchmark

- **SWE-bench Verified** — 500-problem, human-verified subset of SWE-bench, drawn from real GitHub issues in popular Python repositories. Each task: one repository state + one issue + the maintainers' merged PR's unit tests as the grader. The model sees the issue + the repo, not the tests ([swe-bench-sonnet](swe-bench-sonnet.md)).
- Scaffolding foundation: **SWE-Agent framework** ([swe-bench-sonnet](swe-bench-sonnet.md)).

### Two tools

1. **`bash` tool** — executes shell commands. Tool description emphasizes escape sequences, persistent state across calls, and background-process handling — language chosen to preempt model misunderstandings rather than to constrain capability ([swe-bench-sonnet](swe-bench-sonnet.md)).
2. **`str_replace_editor`** — file viewing, creation, and modification via **string replacement requiring exact matches**, not line numbers. The line-number-free design is an explicit choice after experimentation: "string replacement method chosen for reliability" ([swe-bench-sonnet](swe-bench-sonnet.md)).

### Prompt

Five sequential suggested steps (explore, reproduce, edit, verify, consider edge cases) presented as guidance rather than enforced control flow — the model decides the actual order. The prompt also encourages extended-reasoning outputs before tool calls ([swe-bench-sonnet](swe-bench-sonnet.md)).

### Argument-shape discipline (the "poka-yoke" canonical example)

Tools require **absolute filepaths**. The article reports this as the change that eliminated a recurring class of model errors that documentation alone could not fix — directory confusion under the `bash` tool's persistent-state model. [Building Effective Agents](building-effective-agents.md) (2024-12-19) cites *this exact discipline* as the canonical poka-yoke example for the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) ([swe-bench-sonnet](swe-bench-sonnet.md)).

## Findings

### Headline scoreboard

| Model | SWE-bench Verified |
|---|---|
| Claude 3.5 Sonnet (new, Oct 22 2024) | **49%** |
| Previous SOTA (non-Anthropic) | 45% |
| Claude 3.5 Sonnet (old) | 33% |
| Claude 3 Opus | 22% |

The 33% → 49% jump on the same scaffold isolates the model-side capability delta of the new Sonnet ([swe-bench-sonnet](swe-bench-sonnet.md)).

### Behavior

- Tasks span **12 to 100+ turns**; resource-intensive runs exceed **100k tokens** ([swe-bench-sonnet](swe-bench-sonnet.md)).
- The model demonstrates **persistence** in finding workarounds despite environmental complexity, and self-corrects across multiple solution strategies on the same task ([swe-bench-sonnet](swe-bench-sonnet.md)).

## Open questions / limitations

- **Cost and duration.** Many tasks require >100k tokens and extended inference time — the *latency-and-cost* tradeoff [Building Effective Agents](building-effective-agents.md) elevates into a categorical caveat about agentic systems ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Grading complexity.** Environment-setup issues and duplicate patch-application bugs in the harness affected accuracy measurement at the margin ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Hidden-test problem.** The model perceives success without visibility into the actual grading tests; some "passing" solutions solve the issue at the wrong abstraction level ([swe-bench-sonnet](swe-bench-sonnet.md)).
- **Multimodal gap.** No filesystem image viewing and no URL reference support — particularly visible on Matplotlib tasks where debugging requires looking at rendered output. Anthropic flags this as a hallucination-risk vector and a candidate area for scaffolding improvement ([swe-bench-sonnet](swe-bench-sonnet.md)).

## Connections

- **[Building Effective Agents](building-effective-agents.md) (2024-12-19, ~7 weeks later)** — same primary author (Erik Schluntz). The "**we spent more time optimizing tools than the overall prompt**" headline cited there *comes from* the work reported here. The **absolute-filepath / poka-yoke** example, the **two-tool minimalism** posture, and the **start-simple** editorial line are all generalizations of this article's concrete choices. This source is the **empirical predecessor** to the foundational practitioner essay; [building-effective-agents](building-effective-agents.md) is the prescriptive distillation.
- **[Agent-computer interface (ACI)](../concepts/agent-computer-interface.md)** — the design discipline named in [building-effective-agents](building-effective-agents.md). This article's tool descriptions, argument-shape discipline (absolute filepaths), and format choices (string-replacement editing rather than line-number editing) are the concrete artifacts that the ACI prescriptions describe in the abstract.
- **[AI agents](../concepts/agents.md) — workflow ↔ agent distinction.** This article's solver is a **full agent** in the [building-effective-agents](building-effective-agents.md) sense (LLM-directed control flow, environmental ground truth via tool results, stopping condition = LLM decides "done"). The 12–100+ turn range is the wiki's first ingested empirical envelope on a single-task agent loop.
- **[Claude](../entities/claude.md)** — first ingested public benchmark anchor on Claude 3.5 Sonnet (new) on a real-world software-engineering capability eval. Predates the [Anthropic Economic Index](../entities/anthropic-economic-index.md) software-development cuts — [impact-software-development](impact-software-development.md) (2025-04-28) — by ~6 months.
- **[Evaluations](../topics/evaluations.md) — SWE-bench Verified as an eval instrument.** [A Statistical Approach to Model Evaluations](statistical-approach-to-model-evals.md) (2024-11-19, ~3 weeks later) is the methodological frame that would caveat any benchmark-comparison reading of the 49% vs. 45% gap (SEM, paired-difference testing, power analysis on 500 questions).
- **Capability arc to current cybersecurity benchmarks.** [Building AI for cyber defenders](building-ai-cyber-defenders.md) (2025-10-03) reports Claude Sonnet 4.5 doubling Cybench from 35.9% six months prior to 76.5% — the cybersecurity-domain analog of the same agentic-coding capability climb this article opens on Python-software work.
- **Long-running specialization.** [Long-running Claude for scientific computing](long-running-claude.md) (2026-03-23) and the [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md) (2026-02-18) finding that 99.9th-percentile [Claude](../entities/claude.md) Code turn duration nearly doubled from <25 min (Oct 2025) to >45 min (Jan 2026) are the multi-day generalization of this article's 12–100+-turn single-task envelope. See [long-running agents](../concepts/long-running-agents.md).
