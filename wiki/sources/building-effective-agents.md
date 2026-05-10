---
type: source
title: Building Effective Agents
slug: building-effective-agents
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/building-effective-agents
published: 2024-12-19
fetched: 2026-05-10
category: Product
authors: Erik Schluntz, Barry Zhang
sources: [building-effective-agents]
tags: [agents, workflows, mcp, tool-use, product, foundational]
---

# Building Effective Agents

## TL;DR

Anthropic's **foundational** (2024-12-19) public taxonomy of LLM application patterns: a **workflow ↔ agent** distinction, five named **workflow patterns** (prompt chaining, routing, parallelization, orchestrator-workers, evaluator-optimizer), an **augmented LLM** building block (LLM + retrieval + tools + memory), and an **agent-computer interface (ACI)** design discipline. Predates every other ingested [agents](../concepts/agents.md) source — including the [trustworthy-agents](trustworthy-agents.md) framework — by **~16 months**, and supplies the working definitions those later sources implicitly assume. The article's central editorial line is *start simple*: most production successes Anthropic has seen come from "simple, composable patterns rather than complex frameworks," and many applications do not need agents at all.

## Key claims

- The most successful LLM-application implementations in Anthropic's customer engagements use **"simple, composable patterns rather than complex frameworks."**
- Drawing the [agents](../concepts/agents.md) distinction explicitly: **workflows** are systems where LLMs and tools are orchestrated through *predefined code paths*; **agents** are systems where LLMs *dynamically direct their own processes* and tool usage. (Foundational definition; later [trustworthy-agents](trustworthy-agents.md) reframes "models that direct their own processes and tool use autonomously" on top of this distinction.)
- **"Agentic systems often trade latency and cost for better task performance"** — developers must evaluate when this exchange is worth it; many tasks shouldn't be agentic.
- Even when frameworks are appropriate, **start by using LLM APIs directly**: many patterns are "a few lines of code." Frameworks (Claude Agent SDK, Strands Agents SDK, Rivet, Vellum) "make it easy to get started" but can "create extra layers of abstraction that obscure the underlying prompts and responses, making them harder to debug."
- Three core agent design principles: **maintain simplicity**, **prioritize transparency** (explicit planning steps surfaced to the user), and **carefully craft the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md)** through thorough tool documentation.
- The foundational building block is the **augmented LLM**: an LLM equipped with **retrieval, tools, and memory**. Anthropic explicitly cites the [Model Context Protocol](https://modelcontextprotocol.io) (MCP) as one approach for integrating third-party tools — the earliest ingested mention of MCP, which [trustworthy-agents](trustworthy-agents.md) (April 2026) later reports as donated to the Linux Foundation's Agentic AI Foundation.
- Agents work best on **"open-ended problems where it's difficult or impossible to predict the required number of steps,"** and they need **ground-truth feedback from the environment** at each step plus **stopping conditions** to maintain control.
- The team **"spent more time optimizing tools than the overall prompt"** when building Anthropic's [SWE-bench](https://www.swebench.com/) Verified solver — single largest ACI-design lesson in the appendix.

## Methods / setup

This is a *practitioner essay*, not an experimental paper. The patterns are extracted from:

- Working with **dozens of customer teams** building LLM-based applications across industries.
- Anthropic's own internal agent products (coding agents; the [computer use](https://www.anthropic.com/news/3-5-models-and-computer-use) reference implementation).
- Production deployments where Anthropic observed which patterns succeeded and which over-engineered.

No quantitative benchmark is reported in the post itself.

## Findings

### Workflow vs. agent

The post draws a categorical line between two architectures, both of which the appendix groups as "agentic systems":

| | Workflow | Agent |
|---|---|---|
| Control flow | Predefined code paths | LLM-directed |
| Tool use | Orchestrated externally | Chosen dynamically by the model |
| Stopping condition | End of code path | LLM decides (or hits max-iterations / human stop) |
| Best for | Well-defined tasks with predictable structure | Open-ended problems where steps cannot be predicted |

### Five workflow patterns

See [agent-workflow-patterns](../concepts/agent-workflow-patterns.md) for the full treatment. Headline definitions:

1. **Prompt chaining** — sequence LLM calls, each operating on the previous output. Use for tasks that decompose into fixed subtasks.
2. **Routing** — classify input, then dispatch to a specialized followup. Use when distinct categories warrant different handling.
3. **Parallelization** — *sectioning* (split independent subtasks across parallel calls) or *voting* (run the same task multiple times and aggregate). Use for speed or higher-confidence aggregation (guardrails screening, code-vulnerability review).
4. **Orchestrator-workers** — a central LLM dynamically decomposes a task and delegates to worker LLMs. Use for open-ended problems whose subtasks can't be enumerated up front (e.g., a coding tool changing multiple files).
5. **Evaluator-optimizer** — one LLM produces output, another LLM critiques in a loop. Use when a clear evaluation rubric exists and iterative refinement helps (e.g., literary translation).

### Agent (the proper-noun sense in this article)

Agents "begin their work with either a command from, or interactive discussion with, the human user. Once the task is clear, agents plan and operate independently, potentially returning to the human for further information or judgement." During execution, "it's crucial for the agents to gain 'ground truth' from the environment at each step (such as tool call results or code execution) to assess its progress."

### Two practitioner case-study domains

- **Customer support** — natural agent fit: conversation flow + external data access (customer/order data, knowledge bases) + programmatic actions (refunds, ticket updates) + clear success criteria (resolutions).
- **Coding** — agent fit because solutions are **verifiable through automated tests**, the problem space is well-defined, and output quality is objectively measurable. Anthropic's [SWE-bench](https://www.swebench.com/) Verified solver is the worked example. **"Human review remains crucial for ensuring solutions align with broader system requirements."**

### Tool / ACI guidance (Appendix 2)

Operational rules from building Anthropic's SWE-bench solver and computer-use implementation:

- Give the model **enough tokens to think before it writes itself into a corner** — the format should not force premature commitment.
- Choose tool formats **close to what the model has seen naturally occurring** in pretraining text.
- Eliminate **formatting overhead** like line-counting or extensive escaping.
- Write tool definitions **as if for a junior developer** — examples, edge cases, input-format requirements, clear boundaries to other tools.
- Test extensively in workbench with many example inputs; iterate on parameter names and descriptions when the model struggles.
- **Poka-yoke** the API: change argument shapes so mistakes become *structurally* harder (the SWE-bench example: requiring **absolute filepaths** rather than relative ones eliminated a recurring class of model errors).
- The team's own headline: **"we spent more time optimizing tools than the overall prompt."**

## Open questions / limitations

- The post is **prescriptive, not benchmarked** — no quantitative comparisons across the five workflow patterns, no cost / latency / quality numbers per pattern.
- **Failure modes and error recovery** are gestured at ("guardrails," "stopping conditions") but not catalogued — later sources fill this gap on specific axes ([prompt-injection-defenses](prompt-injection-defenses.md), [shade-arena-sabotage-monitoring](shade-arena-sabotage-monitoring.md), [project-vend-2](project-vend-2.md)).
- **Cost-comparison guidance** is qualitative ("trade latency and cost"); no model-specific cost envelopes.
- **Privacy / security considerations** for tool integration are not in scope — covered later under [prompt injection](../concepts/prompt-injection.md) and the [trustworthy-agents](trustworthy-agents.md) four-layer architecture.
- **Subagent coordination** as an open design pattern: the orchestrator-workers pattern names the architectural shape but the article doesn't address oversight of parallel subagents — [trustworthy-agents](trustworthy-agents.md) explicitly flags this as an unsolved problem.

## Connections

- **[Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](swe-bench-sonnet.md) (2024-10-30, ~7 weeks earlier)** — the **empirical predecessor**, same primary author (Erik Schluntz). The "we spent more time optimizing tools than the overall prompt" quote, the absolute-filepath / poka-yoke example, and the two-tool scaffold (bash + `str_replace_editor`) referenced in the appendix all come from the work reported there. The 49% SWE-bench Verified result on Claude 3.5 Sonnet (new) is the data point underwriting the SWE-bench-solver case study cited here.
- **[Trustworthy agents in practice](trustworthy-agents.md) (2026-04-09)** — the **policy/governance superstructure** built on top of this article's definitions. Trustworthy-agents' four-layer architecture (model + harness + tools + environment) is the governance counterpart to this article's *augmented LLM + workflow patterns + agent loop*: harness ↔ workflow scaffolding, tools ↔ ACI, environment ↔ ground-truth feedback. "No single line of defense is enough" against [prompt injection](../concepts/prompt-injection.md) is the security-side update to the simplicity-and-transparency design principles laid out here. **This source is the foundational predecessor.**
- **[Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md) (2025-11-24)** — the wiki's first ingested *consumer-facing* product rollout (Claude for Chrome research preview → beta) gated on a robustness number. Operationalizes the "agents need stopping conditions and ground-truth feedback" caveat with an explicit attack-success-rate measurement (1% Best-of-N ASR on Claude Opus 4.5).
- **[Project Vend: Phase two](project-vend-2.md) (2025-12-18)** — concrete commercial deployment of an *agent* in this article's sense (multi-agent stack: Claudius, Seymour Cash, Clothius). The phase-2 fixes (mandatory procedural checks, CEO-escalation layer) are textbook applications of this article's "stopping conditions" and "human in the loop" caveats; the persistent social-engineering failure mode is not addressed in this article and motivates later threat-model expansion.
- **[Long-running Claude for scientific computing](long-running-claude.md) (2026-03-23)** — multi-day specialization of the agent loop with reference-oracle scaffolding (Ralph loop, persistent CHANGELOG, continuous test oracle); see [long-running agents](../concepts/long-running-agents.md). Worked example of the *"open-ended problem where steps can't be predicted up-front"* regime this article reserves for full agents rather than workflows.
- **[Project Deal](project-deal.md) (2026-04-24)** — Anthropic-internal Slack marketplace where 69 [Claude](../entities/claude.md) agents conducted [agent-to-agent commerce](../concepts/agent-to-agent-commerce.md). Empirical demonstration that the agent pattern is commercially viable in Anthropic's own deployment — the *commercial-applications* completion of this article's framing.
- **[Measuring AI agent autonomy in practice](measuring-agent-autonomy.md)** — first **empirical** measurement of deployed agents (~998,481 public-API tool calls + Claude Code session telemetry), confirming this article's qualitative prescriptions hold up at scale: 80% of tool calls employ safeguards, 73% maintain human oversight, software engineering ~47% of API tool calls (the use case this article identifies as the fit).
- **[Automated Alignment Researchers](automated-alignment-researchers.md) (2026-04-14)** — orchestrator-workers pattern at the *research-process* level: nine [Claude](../entities/claude.md) Opus 4.6 instances coordinated under a sandbox + shared-finding forum.
- **[Constitutional Classifiers](constitutional-classifiers.md) / [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md)** — the *security* side of the augmented-LLM building block. This article doesn't cover input/output classifier defenses; later work establishes them as the runtime layer.
