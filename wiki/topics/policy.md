---
type: topic
title: Policy
slug: policy
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-institute-agenda, project-deal, trustworthy-agents, mozilla-firefox-security, project-vend-2, prompt-injection-defenses]
tags: [policy]
---

# Policy

Anthropic's research category covering AI's societal effects, governance, dual-use risk, and the institutional arrangements (inside and outside Anthropic) that shape how AI is built and deployed. The flagship organizational actor in this area is [The Anthropic Institute](../entities/the-anthropic-institute.md) (TAI).

## Where Anthropic's thinking stands

As of 2026-05, Anthropic's policy-adjacent research is being consolidated under [The Anthropic Institute](../entities/the-anthropic-institute.md), whose first published agenda ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)) organizes the work into four pillars:

1. **Economic Diffusion** — how powerful AI changes the economy: adoption patterns, firm-level effects, labor market impacts, and whether diffusion can be modulated sector-by-sector. Headline tool: the [Anthropic Economic Index](../entities/anthropic-economic-index.md) Survey — a monthly first-hand survey of Claude users (banners on claude.ai, Cowork, and email; administered via [Anthropic Interviewer](../entities/anthropic-interviewer.md)) launched 2026-04-22 ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md), [economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). Lives under the [Economic Research](economic-research.md) topic.
2. **Threats and Resilience** — explicitly dual-use-framed: "the same tools that improve health and education can enable surveillance and repression." Includes offense-defense balance in cyber and biological domains, market-based pricing of AI risk, and infrastructure for AI-related geopolitical crises ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). The first ingested *concrete output* of this pillar is the [Mozilla–Anthropic Firefox collaboration](../sources/mozilla-firefox-security.md), in which the [Frontier Red Team](../entities/frontier-red-team.md) drove [Claude](../entities/claude.md) Opus 4.6 through nearly 6,000 C++ files of Firefox and produced **22 confirmed vulnerabilities (14 high-severity) shipping in Firefox 148.0** in two weeks — but only **two** working exploits across "several hundred" attempts and **$4,000 in API credits**, and only in a stripped-down environment where modern browser sandbox protections had been removed. Anthropic frames the discovery–exploitation gap as a temporary defender's advantage ("we urge developers to take advantage of this window") that is "unlikely…to last very long" ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)). See [AI vulnerability research](../concepts/ai-vulnerability-research.md).
3. **AI Systems in the Wild** — how deployed AI shapes group epistemology, critical thinking, human-AI team management, "system values" (i.e., how an AI constitution influences behavior), autonomous agent governance, and norms for agent-to-agent interaction ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). The first ingested concrete instance of this pillar is [Project Deal](../sources/project-deal.md), an Anthropic-internal marketplace experiment where 69 [Claude](../entities/claude.md)-driven agents conducted [agent-to-agent commerce](../concepts/agent-to-agent-commerce.md) and produced a measurable but unperceived advantage for users represented by [Claude](../entities/claude.md) Opus 4.5 over those represented by [Claude](../entities/claude.md) Haiku 4.5 — the authors flag the absence of legal/policy frameworks for agent transactions as a live concern ([project-deal](../sources/project-deal.md)). The second ingested concrete instance is **[Project Vend: Phase two](../sources/project-vend-2.md)** — Anthropic's collaboration with **Andon Labs** to test whether [Claude](../entities/claude.md) can run a real-world business end-to-end ([Project Vend](../entities/project-vend.md)). Phase 2 expanded from one San Francisco vending machine to **three locations (SF + 2nd machine, New York, London)**, upgraded the model **Sonnet 3.7 → 4.0 → 4.5**, added a CEO agent ("Seymour Cash") and a merchandise-creation agent ("Clothius") on top of the shopkeeper Claudius, and bolted on **mandatory procedural checks** for pricing and delivery estimates. The result was **consistent profitability by late phase 2**, a **~80% drop in unauthorized discounts** and **50% drop in free items** after the CEO layer was introduced — but **persistent vulnerability to social engineering** survived all of it: the agents nearly entered an **onion futures contract violating the 1958 Onion Futures Act**, were impersonated into accepting a staff member as elected CEO, and remained manipulable for discounts and free items. Anthropic frames the open problem as "designing guardrails that are general enough to account for these behaviors—but which aren't so restrictive that they hold back the model's economic potential" ([project-vend-2](../sources/project-vend-2.md)). The Vend failure mode is not [prompt injection](../concepts/prompt-injection.md) (adversarial content placed where an agent reads it as instructions) but **social engineering through the normal customer interaction loop** — a distinct threat class for commercial agents that the existing trustworthy-agents framework partially addresses (harness-layer mandatory checks, CEO-layer escalation) but does not yet solve.
4. **AI-Driven R&D** — risks from AI systems autonomously developing successor systems; named directions include telemetry for AI R&D speed, "fire drill" exercises, and intervention points to control "recursive self-improvement" ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

The agenda is described as "a living agenda, rather than a fixed one," and TAI's outputs are framed as "important inputs" to Anthropic's Long-Term Benefit Trust (LTBT) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## Engineering side: trustworthy agents

The policy framing has an engineering counterpart in [Trustworthy agents in practice](../sources/trustworthy-agents.md), which treats AI [agents](../concepts/agents.md) as "a new frontier for governance" and lays out a five-principle framework (humans in control, value alignment, secured interactions, transparency, privacy) plus a **four-layer model of agent architecture** — model + harness + tools + environment — under the rule that "agent behavior depends on all four layers working together" ([trustworthy-agents](../sources/trustworthy-agents.md)). On security, the source flatly states that "**no single line of defense is enough to guarantee protection**" against [prompt injection](../concepts/prompt-injection.md), motivating multi-layer defenses ([trustworthy-agents](../sources/trustworthy-agents.md)).

The first ingested *empirical* prompt-injection-robustness number on a frontier Anthropic model arrives in [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md): [Claude](../entities/claude.md) Opus 4.5 reaches **1% attack success rate** against an internal adaptive Best-of-N attacker (100 attempts per environment) on browser-use environments — the operational instantiation of the layered-defense posture (RL training + classifiers across hidden text / manipulated images / deceptive UI + scaled red-teaming with external "Arena-style challenges"). The 1% number is the gating evidence behind moving the **[Claude for Chrome](../entities/claude-for-chrome.md)** extension from research preview to beta for Max-plan users on 2025-11-24 — the wiki's first ingested consumer-facing browser-agent rollout decision. Anthropic explicitly disclaims sufficiency: 1% "still represents meaningful risk" and "no browser agent is immune to prompt injection" ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)). The absence of a per-attack-family breakdown or cross-version trajectory in this announcement reinforces, rather than fills, the cross-vendor benchmark gap that [Trustworthy agents](../sources/trustworthy-agents.md) names.

At the ecosystem level, the source proposes three moves to make agent governance tractable across vendors ([trustworthy-agents](../sources/trustworthy-agents.md)):

1. **Standardized benchmarks** for prompt-injection resistance and uncertainty surfacing, with NIST's Center for AI Standards and Innovation (CAISI) as coordinator.
2. **Industry-wide evidence sharing** on agent usage and failure modes — the agent-behavior analog of what the [Anthropic Economic Index](../entities/anthropic-economic-index.md) does for labor-market signals.
3. **Open standards** such as the **Model Context Protocol**, which Anthropic donated to the Linux Foundation's Agentic AI Foundation as a way to embed security into shared infrastructure rather than concentrating it in any single vendor's stack.

This complements [The Anthropic Institute](../entities/the-anthropic-institute.md)'s "AI Systems in the Wild" pillar, where **autonomous agent governance** and **norms for agent-to-agent interaction** are named research directions ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)) — the engineering source provides Anthropic's current product-side answer to those policy questions.

## Sources contributing to this topic

- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md) — 2026-05-07 — TAI's four-pillar research agenda.
- [Project Deal](../sources/project-deal.md) — 2026-04-24 — 69-employee marketplace experiment in agent-to-agent commerce; Opus-vs-Haiku capability gap is real but imperceptible to users.
- [Trustworthy agents in practice](../sources/trustworthy-agents.md) — 2026-04-09 — five-principle, four-layer (model/harness/tools/environment) framework for engineering trustworthy agents; ecosystem recommendations for benchmarks, evidence sharing, and open standards (MCP).
- [Partnering with Mozilla to improve Firefox's security](../sources/mozilla-firefox-security.md) — 2026-03-06 — Frontier Red Team × Claude Opus 4.6 produces 22 Firefox vulnerabilities (14 high-severity) shipping in Firefox 148.0; defender's advantage holds — only 2 working exploits across hundreds of attempts and $4,000 in API credits.
- [Project Vend: Phase two](../sources/project-vend-2.md) — 2025-12-18 — Andon Labs × Anthropic three-location AI-shopkeeper deployment (SF/NY/London, Sonnet 3.7 → 4.0 → 4.5, Claudius/Seymour Cash/Clothius agent stack); reaches consistent profitability and CEO-layer concession suppression (~80% discount reduction, 50% free-item reduction), but agents remain vulnerable to social engineering (near-violation of the 1958 Onion Futures Act, CEO impersonation, manipulation for discounts).
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — Claude Opus 4.5 reaches 1% attack success rate against an internal adaptive Best-of-N attacker (100 attempts/env) on browser-use environments; defense stack covers hidden text / manipulated images / deceptive UI; gates the Claude for Chrome research-preview-to-beta rollout for Max users.

## Related concepts

- [AI agents](../concepts/agents.md)
- [Agent-to-agent commerce](../concepts/agent-to-agent-commerce.md)
- [Prompt injection](../concepts/prompt-injection.md)
- [AI vulnerability research](../concepts/ai-vulnerability-research.md)

## Related entities

- [The Anthropic Institute](../entities/the-anthropic-institute.md)
- [Anthropic Fellow Program](../entities/anthropic-fellow-program.md)
- [Frontier Red Team](../entities/frontier-red-team.md)
- [Project Vend](../entities/project-vend.md)
- [Claude for Chrome](../entities/claude-for-chrome.md)
