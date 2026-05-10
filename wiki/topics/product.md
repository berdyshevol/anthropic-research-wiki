---
type: topic
title: Product
slug: product
created: 2026-05-10
updated: 2026-05-10
sources: [developing-computer-use, building-effective-agents, prompt-injection-defenses, swe-bench-sonnet]
tags: [product]
---

# Product

Anthropic's research-blog category for *practitioner-facing* posts that ship alongside (or in support of) Anthropic's own products — implementation patterns, rollout decisions, robustness numbers gating beta releases. Sits adjacent to [Policy](policy.md) and [Alignment](alignment.md) but its editorial center is *what builders should do* rather than *what governance should require* or *what the model should value*. The wiki's earliest ingested Product-category source — by Anthropic's own taxonomy — is now [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md) (2024-10-30); the topic also picks up a chronologically earlier *Announcements*-categorized capability launch in [Developing a computer use model](../sources/developing-computer-use.md) (2024-10-22, eight days earlier, same Claude 3.5 Sonnet (new) generation) — the founding [computer-use](../concepts/computer-use.md) anchor on the *screen-as-interface* modality. Together the two cover the agentic capability claims for the October 2024 Claude 3.5 Sonnet (new) release: SWE-bench Verified is the software-engineering anchor (49%), computer use is the GUI-interaction anchor (OSWorld 14.9% vs. 7.7% next-best, 70–75% human baseline). The topic's prescriptive distillation is then [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19, same primary author Erik Schluntz as swe-bench-sonnet) and the concrete origin of the **"we spent more time optimizing tools than the overall prompt"** headline that the foundational practitioner essay generalizes into the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) design discipline. [Building Effective Agents](../sources/building-effective-agents.md) supplies the architectural primitives — workflow ↔ agent distinction, augmented LLM, five workflow patterns, ACI — that later [Policy](policy.md)-categorized sources like [Trustworthy agents in practice](../sources/trustworthy-agents.md) build governance frameworks on top of.

## Where Anthropic's thinking stands

The three ingested Product-category sources span the **empirical predecessor → architectural primitives → consumer rollout** arc on the same axis: the concrete agent that Claude 3.5 Sonnet (new) shipped on, the practitioner essay that generalized its lessons, and the robustness threshold that gates moving a consumer browser agent from research preview to beta.

- **Empirical predecessor — the SWE-bench solver itself.** [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md) (2024-10-30) is the wiki's earliest ingested Product-category source. Erik Schluntz et al.'s two-tool minimalist scaffold (a `bash` tool + an `str_replace_editor` edit tool, no enforced execution order, five suggested-step prompt) drove **49% on SWE-bench Verified** vs. previous SOTA 45%, prior Sonnet 33%, and Claude 3 Opus 22%. The **absolute-filepath argument shape** that eliminated a recurring class of model errors here is the canonical poka-yoke example [Building Effective Agents](../sources/building-effective-agents.md) cites by name ~7 weeks later. Tasks span 12–100+ turns at >100k tokens — the operational envelope behind the latency/cost caveat the essay later generalizes.
- **Architectural primitives** — [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19) is the *foundational* practitioner essay. It introduces the **augmented LLM** building block (LLM + retrieval + tools + memory; earliest ingested mention of [MCP](../concepts/agents.md)), the categorical **workflow ↔ agent distinction** (predefined code paths vs. LLM-directed control flow), the five named [agent workflow patterns](../concepts/agent-workflow-patterns.md) (prompt chaining, routing, parallelization, orchestrator-workers, evaluator-optimizer), and the [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) design discipline — capped by the operational headline that on Anthropic's own [SWE-bench](https://www.swebench.com/) Verified solver, "we spent more time optimizing tools than the overall prompt." Editorial line: *start simple*; "agentic systems often trade latency and cost for better task performance," and many applications shouldn't be agentic at all. Predates every other ingested [agents](../concepts/agents.md) source by ~16 months.
- **Consumer rollout gated on robustness** — [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (2025-11-24) is the wiki's first ingested *consumer-facing* Anthropic browser-agent rollout decision: [Claude](../entities/claude.md) Opus 4.5 reaches **1% Best-of-N attack success rate** (100 attempts/env) against an internal adaptive [prompt-injection](../concepts/prompt-injection.md) attacker, which gates [Claude for Chrome](../entities/claude-for-chrome.md) moving from research preview to beta for Max-plan users. Three-pronged defense stack: RL training against simulated injections + classifiers ([Constitutional Classifiers](../concepts/constitutional-classifiers.md) family) scanning untrusted content + scaled red-teaming with external "Arena-style" challenges. Anthropic explicitly disclaims sufficiency: 1% "still represents meaningful risk," "no browser agent is immune to prompt injection."

The two sources together establish the **Product-category editorial pattern**: pair architectural prescriptions with the empirical / robustness numbers that justify deploying them. Engineering posture (build simply, tool-design first) on one side; deployment posture (numbers gate rollout, sufficiency is never claimed) on the other.

## Cross-category positioning

The Product category overlaps heavily with **[Policy](policy.md)** on agent-related sources:

- [Trustworthy agents in practice](../sources/trustworthy-agents.md) (2026-04-09, *Policy*) is the governance superstructure on top of [Building Effective Agents](../sources/building-effective-agents.md)'s architectural primitives — both are about agents, but the Product framing is *how to build*, the Policy framing is *what should be required*.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (Product) is the operational instantiation of [Trustworthy agents](../sources/trustworthy-agents.md)'s "no single line of defense is enough" stance — the *number that gates a release* counterpart to the *framework that demands the number*.

## Sources contributing to this topic

- [Developing a computer use model](../sources/developing-computer-use.md) — 2024-10-22 — Announcements (cross-linked here as the founding capability launch on Claude 3.5 Sonnet (new) for the screen-as-interface modality); OSWorld 14.9% vs. 7.7% next-best (humans 70–75%); ASL-2 maintained; pixel-counting as the load-bearing training move; classifiers + abuse detection + GitHub reference implementation as the layered-defense predecessor of the [Trustworthy agents](../sources/trustworthy-agents.md) framework.
- [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md) — 2024-10-30 — wiki's earliest *Product*-categorized source by Anthropic's own taxonomy; Erik Schluntz et al.'s two-tool minimalist scaffold (bash + str_replace_editor) drives Claude 3.5 Sonnet (new) to **49% on SWE-bench Verified** (vs. 45% prior SOTA, 33% old Sonnet, 22% Claude 3 Opus); concrete origin of the absolute-filepath / poka-yoke and "more time on tools than on the prompt" lessons that [Building Effective Agents](../sources/building-effective-agents.md) generalizes ~7 weeks later.
- [Building Effective Agents](../sources/building-effective-agents.md) — 2024-12-19 — foundational practitioner essay; workflow ↔ agent distinction, augmented LLM building block, five workflow patterns ([agent workflow patterns](../concepts/agent-workflow-patterns.md)), [agent-computer interface (ACI)](../concepts/agent-computer-interface.md) discipline; "we spent more time optimizing tools than the overall prompt" on Anthropic's SWE-bench Verified solver; earliest ingested mention of MCP.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — first ingested *empirical* prompt-injection robustness number on a frontier Anthropic model (Claude Opus 4.5, 1% Best-of-N ASR / 100 attempts per env); gates [Claude for Chrome](../entities/claude-for-chrome.md) research-preview-to-beta rollout for Max-plan users.

## Concepts and entities under this topic

### Concepts
- [AI agents](../concepts/agents.md) — defined by [Building Effective Agents](../sources/building-effective-agents.md), framework-extended by [Trustworthy agents in practice](../sources/trustworthy-agents.md).
- [Computer use](../concepts/computer-use.md) — screen-as-interface capability launched by [Developing a computer use model](../sources/developing-computer-use.md).
- [Agent workflow patterns](../concepts/agent-workflow-patterns.md) — five named patterns from [Building Effective Agents](../sources/building-effective-agents.md).
- [Agent-computer interface (ACI)](../concepts/agent-computer-interface.md) — tool-design discipline; "more time optimizing tools than the overall prompt."
- [Long-running agents](../concepts/long-running-agents.md) — multi-day specialization of the agent regime [Building Effective Agents](../sources/building-effective-agents.md) reserves for full agents.
- [Prompt injection](../concepts/prompt-injection.md) — the threat class [prompt-injection-defenses](../sources/prompt-injection-defenses.md) measures and mitigates.

### Entities
- [Claude](../entities/claude.md) — the model layer in every Anthropic-deployed agent product.
- [Claude for Chrome](../entities/claude-for-chrome.md) — first ingested consumer browser-agent product; rollout gated on a robustness number.
