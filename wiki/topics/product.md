---
type: topic
title: Product
slug: product
created: 2026-05-10
updated: 2026-05-10
sources: [building-effective-agents, prompt-injection-defenses]
tags: [product]
---

# Product

Anthropic's research-blog category for *practitioner-facing* posts that ship alongside (or in support of) Anthropic's own products — implementation patterns, rollout decisions, robustness numbers gating beta releases. Sits adjacent to [Policy](policy.md) and [Alignment](alignment.md) but its editorial center is *what builders should do* rather than *what governance should require* or *what the model should value*. The wiki's earliest ingested Product-category source, [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19), supplies the architectural primitives — workflow ↔ agent distinction, augmented LLM, five workflow patterns, agent-computer interface — that later [Policy](policy.md)-categorized sources like [Trustworthy agents in practice](../sources/trustworthy-agents.md) build governance frameworks on top of.

## Where Anthropic's thinking stands

The two ingested Product-category sources span the **practitioner architecture → consumer rollout** arc on the same axis: how agents should be built, and what robustness threshold gates moving them from research preview to beta.

- **Architectural primitives** — [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19) is the *foundational* practitioner essay. It introduces the **augmented LLM** building block (LLM + retrieval + tools + memory; earliest ingested mention of [MCP](../concepts/agents.md)), the categorical **workflow ↔ agent distinction** (predefined code paths vs. LLM-directed control flow), the five named [agent workflow patterns](../concepts/agent-workflow-patterns.md) (prompt chaining, routing, parallelization, orchestrator-workers, evaluator-optimizer), and the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) design discipline — capped by the operational headline that on Anthropic's own [SWE-bench](https://www.swebench.com/) Verified solver, "we spent more time optimizing tools than the overall prompt." Editorial line: *start simple*; "agentic systems often trade latency and cost for better task performance," and many applications shouldn't be agentic at all. Predates every other ingested [agents](../concepts/agents.md) source by ~16 months.
- **Consumer rollout gated on robustness** — [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (2025-11-24) is the wiki's first ingested *consumer-facing* Anthropic browser-agent rollout decision: [Claude](../entities/claude.md) Opus 4.5 reaches **1% Best-of-N attack success rate** (100 attempts/env) against an internal adaptive [prompt-injection](../concepts/prompt-injection.md) attacker, which gates [Claude for Chrome](../entities/claude-for-chrome.md) moving from research preview to beta for Max-plan users. Three-pronged defense stack: RL training against simulated injections + classifiers ([Constitutional Classifiers](../concepts/constitutional-classifiers.md) family) scanning untrusted content + scaled red-teaming with external "Arena-style" challenges. Anthropic explicitly disclaims sufficiency: 1% "still represents meaningful risk," "no browser agent is immune to prompt injection."

The two sources together establish the **Product-category editorial pattern**: pair architectural prescriptions with the empirical / robustness numbers that justify deploying them. Engineering posture (build simply, tool-design first) on one side; deployment posture (numbers gate rollout, sufficiency is never claimed) on the other.

## Cross-category positioning

The Product category overlaps heavily with **[Policy](policy.md)** on agent-related sources:

- [Trustworthy agents in practice](../sources/trustworthy-agents.md) (2026-04-09, *Policy*) is the governance superstructure on top of [Building Effective Agents](../sources/building-effective-agents.md)'s architectural primitives — both are about agents, but the Product framing is *how to build*, the Policy framing is *what should be required*.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (Product) is the operational instantiation of [Trustworthy agents](../sources/trustworthy-agents.md)'s "no single line of defense is enough" stance — the *number that gates a release* counterpart to the *framework that demands the number*.

## Sources contributing to this topic

- [Building Effective Agents](../sources/building-effective-agents.md) — 2024-12-19 — foundational practitioner essay; workflow ↔ agent distinction, augmented LLM building block, five workflow patterns ([agent workflow patterns](../concepts/agent-workflow-patterns.md)), [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) discipline; "we spent more time optimizing tools than the overall prompt" on Anthropic's SWE-bench Verified solver; earliest ingested mention of MCP.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — first ingested *empirical* prompt-injection robustness number on a frontier Anthropic model (Claude Opus 4.5, 1% Best-of-N ASR / 100 attempts per env); gates [Claude for Chrome](../entities/claude-for-chrome.md) research-preview-to-beta rollout for Max-plan users.

## Concepts and entities under this topic

### Concepts
- [AI agents](../concepts/agents.md) — defined by [Building Effective Agents](../sources/building-effective-agents.md), framework-extended by [Trustworthy agents in practice](../sources/trustworthy-agents.md).
- [Agent workflow patterns](../concepts/agent-workflow-patterns.md) — five named patterns from [Building Effective Agents](../sources/building-effective-agents.md).
- [Agent-computer interface (ACI)](../concepts/agent-computer-interface.md) — tool-design discipline; "more time optimizing tools than the overall prompt."
- [Long-running agents](../concepts/long-running-agents.md) — multi-day specialization of the agent regime [Building Effective Agents](../sources/building-effective-agents.md) reserves for full agents.
- [Prompt injection](../concepts/prompt-injection.md) — the threat class [prompt-injection-defenses](../sources/prompt-injection-defenses.md) measures and mitigates.

### Entities
- [Claude](../entities/claude.md) — the model layer in every Anthropic-deployed agent product.
- [Claude for Chrome](../entities/claude-for-chrome.md) — first ingested consumer browser-agent product; rollout gated on a robustness number.
