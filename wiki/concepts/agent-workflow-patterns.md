---
type: concept
title: Agent workflow patterns
slug: agent-workflow-patterns
created: 2026-05-10
updated: 2026-05-10
sources: [building-effective-agents]
tags: [agents, workflows, patterns, architecture]
---

# Agent workflow patterns

The five named **workflow patterns** introduced in [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19), Anthropic's foundational practitioner essay on LLM-application architecture. Workflows differ from full [agents](agents.md) in that LLMs and tools are orchestrated through *predefined code paths*; agents *dynamically direct their own processes and tool usage*. The same article warns that **"agentic systems often trade latency and cost for better task performance"** and that many applications should not be agentic at all.

## Workflow vs. agent

| | Workflow | Agent |
|---|---|---|
| Control flow | Predefined code paths | LLM-directed |
| Tool use | Orchestrated externally by code | Chosen dynamically by the model |
| Stopping condition | End of the code path | LLM decides (or hits max-iterations / human stop) |
| Best for | Well-defined tasks with predictable structure | Open-ended problems where steps cannot be predicted |

Both inherit the same building block — the **augmented LLM** (LLM + retrieval + tools + memory) — and both are described as "agentic systems" in the article's appendix ([building-effective-agents](../sources/building-effective-agents.md)).

## The five workflow patterns

### 1. Prompt chaining

Decompose a task into a *sequence* of LLM calls, where each call processes the output of the previous one. Use when the task decomposes cleanly into fixed subtasks and accuracy matters more than speed.

- **Example from the source:** generate marketing copy → translate to a different language ([building-effective-agents](../sources/building-effective-agents.md)).

### 2. Routing

Classify the input, then dispatch to a *specialized followup task*. Use when the task has distinct categories that warrant materially different handling, and a classifier model can pick reliably.

- **Example from the source:** customer-service queries split into refunds vs. technical support vs. general questions, each handled by a different downstream prompt or tool ([building-effective-agents](../sources/building-effective-agents.md)).

### 3. Parallelization

Two distinct shapes:

- **Sectioning** — split the task into *independent* subtasks and run them in parallel.
- **Voting** — run the *same* task multiple times in parallel and aggregate (majority vote, ensemble).

Use for speed (sectioning) or higher confidence (voting).

- **Examples from the source:** [guardrails](prompt-injection.md) screening, code-vulnerability review, content evaluation ([building-effective-agents](../sources/building-effective-agents.md)).

### 4. Orchestrator-workers

A central orchestrator LLM dynamically *decomposes* a task and delegates pieces to worker LLMs. Distinct from parallelization in that the subtasks are not predefined — the orchestrator decides what to spawn at runtime.

- **Example from the source:** coding products that make changes across multiple files, where which files to touch is decided per task ([building-effective-agents](../sources/building-effective-agents.md)).
- **Wiki precedent:** [Automated Alignment Researchers](../sources/automated-alignment-researchers.md) is an orchestrator-workers pattern at the *research-process* level — nine [Claude](../entities/claude.md) Opus 4.6 worker instances coordinated through a sandbox plus shared-finding forum.

### 5. Evaluator-optimizer

One LLM produces a response; another LLM critiques it; the first iterates. Use when a clear evaluation rubric exists and iterative refinement helps the output.

- **Example from the source:** literary translation requiring multiple refinement rounds ([building-effective-agents](../sources/building-effective-agents.md)).

## When to escalate to a full agent

[Building Effective Agents](../sources/building-effective-agents.md) reserves *full agents* for "open-ended problems where it's difficult or impossible to predict the required number of steps, and where you can't hardcode a fixed path." Agents need:

- **Ground-truth feedback from the environment** at each step (tool-call results, code execution).
- **Stopping conditions** to maintain control (max iterations, human approval gates).
- **Transparency** — surfaced planning steps so the user can intervene.

The decision rule across the wiki's ingested case studies tracks this guidance:

- Workflow regime — predictable structure, fixed code paths: e.g., classifier-based [Constitutional Classifiers](../sources/constitutional-classifiers.md) cascades and the [next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md) cascade are *parallelization*-style guardrails-screening pipelines.
- Agent regime — open-ended steps, repository-scale state: [Long-running Claude for scientific computing](../sources/long-running-claude.md) (CLAX in JAX) and [Vibe physics](../sources/vibe-physics.md) (a published arXiv paper) are *agent* runs in the article's sense, both with persistent state, ground-truth feedback (CLASS oracle / human-expert review), and explicit stopping conditions; see [long-running agents](long-running-agents.md).

## Editorial guidance

Three operational priors from [Building Effective Agents](../sources/building-effective-agents.md):

1. **Start simple.** "Find the simplest solution possible, and only increase complexity when needed." Many applications need none of these patterns.
2. **Prefer composition over frameworks.** "Start by using LLM APIs directly. Many patterns can be implemented in a few lines of code." Frameworks (Claude Agent SDK, Strands Agents SDK, Rivet, Vellum) "make it easy to get started but can also create extra layers of abstraction that obscure the underlying prompts and responses, making them harder to debug."
3. **Trade off explicitly.** Agentic systems trade latency and cost for task performance — don't pick an agent when a workflow will do.

## Sources

- [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19) — foundational source; defines workflow vs. agent, names all five patterns, prescribes the augmented-LLM building block.

## Related

- Concept: [AI agents](agents.md) — the dynamic-control-flow side of the workflow-vs-agent distinction.
- Concept: [Long-running agents](long-running-agents.md) — multi-day specialization of the full-agent regime.
- Concept: [Agent-computer interface](agent-computer-interface.md) — the tool-design discipline applied across all of these patterns.
- Concept: [Automated Alignment Researchers](automated-alignment-researchers.md) — orchestrator-workers worked example.
- Source: [Trustworthy agents in practice](../sources/trustworthy-agents.md) — governance superstructure on top of these patterns.
