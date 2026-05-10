---
type: concept
title: Prompt injection
slug: prompt-injection
created: 2026-05-10
updated: 2026-05-10
sources: [developing-computer-use, visible-extended-thinking, trustworthy-agents, prompt-injection-defenses]
tags: [security, agents, threat-model]
---

# Prompt injection

Adversarial content placed where an [agent](agents.md) will read it (a webpage, a tool result, an email body, a file) so that the model treats the injected text as instructions rather than data, redirecting the agent's behavior away from the user's intent. Anthropic flags it as one of two central risks introduced by agent autonomy — alongside the agent simply misreading user intent ([trustworthy-agents](../sources/trustworthy-agents.md)). Attack content takes multiple forms — "hidden text, manipulated images, deceptive UI elements" — which classifiers must collectively cover ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

## What we know

### Why it is the central agent-security problem

Reduced human oversight per step is what makes agents useful — and exactly what makes prompt injection load-bearing. A chatbot misled by injected instructions inconveniences a user; an agent misled by injected instructions takes actions in the world. The threat surface scales with the tool and environment layers more than with the model layer ([trustworthy-agents](../sources/trustworthy-agents.md)).

### Anthropic's stated defense posture

"**No single line of defense is enough to guarantee protection.**" The recommended posture is **layered defense** combining ([trustworthy-agents](../sources/trustworthy-agents.md)):

- **Model-layer training** to recognize injection patterns.
- **Production traffic monitoring** for in-flight signals.
- **External red-teaming** to find what internal review misses.
- **Tool, environment, and permissions configuration** — the harness/tools/environment layers in the four-layer agent architecture (see [agents](agents.md)) all need engineering attention; injection cannot be addressed at the model layer alone.

### Ecosystem-level recommendation

Anthropic argues the field needs **standardized, independently verified benchmarks for prompt-injection resistance**, and proposes NIST's Center for AI Standards and Innovation (CAISI) as a coordinating body. Open standards like the Model Context Protocol (donated to the Linux Foundation's Agentic AI Foundation) are framed as a way to embed security into shared infrastructure rather than concentrating it in any single vendor's stack ([trustworthy-agents](../sources/trustworthy-agents.md)).

### Cross-references in this wiki

- [Project Deal](../sources/project-deal.md) flags prompt injection causing unwanted agent actions as one of the named risks of [agent-to-agent commerce](agent-to-agent-commerce.md), alongside agent jailbreaking and economic-inequality reinforcement.

### Earliest ingested anchor on the threat — Claude 3.5 Sonnet (new) computer-use launch

The wiki's earliest ingested anchor on prompt injection as an Anthropic-named risk is the founding [computer-use](computer-use.md) launch — [Developing a computer use model](../sources/developing-computer-use.md) (2024-10-22) explicitly names **prompt injection** as one of three primary risk categories (alongside intentional misuse and election-related activities) for the new screen-driving capability on Claude 3.5 Sonnet (new). The defense stack at launch is the predecessor of every later layered-defense framing: classifiers, abuse detection systems, and a public reference implementation on GitHub for developers ([developing-computer-use](../sources/developing-computer-use.md)). No numerical robustness rate is published in the announcement — that arrives ~four months later in [visible-extended-thinking](../sources/visible-extended-thinking.md) as the 74% baseline against which the 88% improvement is measured.

### Earliest ingested computer-use ASR number — Claude 3.7 Sonnet announcement

The wiki's earliest ingested numerical anchor on prompt-injection robustness is the **74% → 88% prevention rate** at a **0.5% false-positive rate** reported in [Claude's extended thinking](../sources/visible-extended-thinking.md) (2025-02-24) for Claude 3.7 Sonnet's computer-use surface. Anthropic frames this as a step-up from the prior generation alongside the [extended-thinking](extended-thinking.md) feature launch and the visible-CoT decision. This number is ~9 months earlier than the 1% Best-of-N ASR on Claude Opus 4.5 in [prompt-injection-defenses](../sources/prompt-injection-defenses.md), measured against a **single-attempt prevention rate** rather than the Best-of-N adaptive-attacker regime — i.e., the two numbers are not directly comparable, and the cross-version trajectory is what the open-questions section flags as not yet published end-to-end ([visible-extended-thinking](../sources/visible-extended-thinking.md)).

### First ingested empirical robustness number — browser-use surface

[Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (2025-11-24) is the first ingested source to publish a concrete attack-success-rate (ASR) number for prompt injection on Anthropic's frontier model:

- **[Claude](../entities/claude.md) Opus 4.5: 1% ASR** against an internal adaptive **Best-of-N** attacker given **100 attempts per environment**.
- The same source enumerates the attack-content families the runtime classifiers must collectively cover: **hidden text, manipulated images, deceptive UI elements**.
- The defense stack is the operational instantiation of the [trustworthy-agents](../sources/trustworthy-agents.md) layered-defense posture: (1) RL training against simulated injections, (2) classifiers (in the [Constitutional Classifiers](constitutional-classifiers.md) family) that "scan all untrusted content," (3) scaled internal red-teaming + external "Arena-style challenges."
- The 1% number was the **direct gating evidence for moving [Claude for Chrome](../entities/claude-for-chrome.md) from research preview to beta** for Max-plan users — the first ingested *consumer-facing* browser-agent product rollout.
- Anthropic's own framing on the same number: "**A 1% attack success rate — while a significant improvement — still represents meaningful risk.** No browser agent is immune to prompt injection, and we share these findings to demonstrate progress, not to claim the problem is solved" ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

### Distinct threat: social engineering through legitimate channels

[Project Vend: Phase two](../sources/project-vend-2.md) is the wiki's worked example that **social engineering through the normal user-interaction loop** (CEO impersonation, manipulation for free items, near-violation of the 1958 Onion Futures Act) is a *distinct* threat class from prompt injection: the channel is the legitimate customer-interaction loop, not adversarial content placed where the agent reads it as instructions. Even a fully prompt-injection-robust agent would still be vulnerable. The trustworthy-agents framework's prompt-injection-centric defenses partially apply (harness-layer mandatory checks, escalation layers) but do not yet solve the social-engineering channel.

## Open questions

- **No proven sufficiency.** Even a layered defense is not asserted to guarantee protection; the source explicitly leaves "guarantee" out of reach ([trustworthy-agents](../sources/trustworthy-agents.md)).
- **No cross-vendor benchmark** for prompt-injection resistance currently exists at the level needed for comparison; this is the gap NIST CAISI is asked to coordinate ([trustworthy-agents](../sources/trustworthy-agents.md)).
- **No public per-attack-family breakdown.** The 1% headline ASR is reported as a single number; Anthropic does not break it down across the hidden-text / manipulated-image / deceptive-UI families it names ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).
- **No cross-version trajectory published.** The post does not compare Opus 4.5's 1% ASR to predecessor [Claude](../entities/claude.md) versions, despite the gating role the number plays in the Chrome product decision ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

## Sources

- [Developing a computer use model](../sources/developing-computer-use.md) — 2024-10-22 — wiki's earliest ingested anchor on prompt injection as an Anthropic-named risk; founding [computer-use](computer-use.md) launch on Claude 3.5 Sonnet (new) names prompt injection alongside intentional misuse and election-related activities; defense stack: classifiers + abuse detection + GitHub reference implementation. No numerical ASR published in the announcement.
- [Claude's extended thinking](../sources/visible-extended-thinking.md) — 2025-02-24 — earliest ingested computer-use prompt-injection number: 74% → 88% prevention at 0.5% false-positive rate on Claude 3.7 Sonnet, alongside the extended-thinking feature launch.
- [Trustworthy agents in practice](../sources/trustworthy-agents.md) — framework: layered defense, ecosystem-level benchmark gap.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — first ingested Best-of-N ASR number (Claude Opus 4.5: 1% against internal Best-of-N, 100 attempts/env); attack-content families enumerated; rollout decision gated on the result.

## Related

- Concept: [AI agents](agents.md) — the four-layer architecture in which prompt-injection defenses live.
- Concept: [Agent-to-agent commerce](agent-to-agent-commerce.md) — operational setting where the threat is named.
- Concept: [Constitutional Classifiers](constitutional-classifiers.md) — Anthropic's runtime-classifier family; the browser-side classifiers scanning untrusted content sit in the same line of work.
- Entity: [Claude for Chrome](../entities/claude-for-chrome.md) — first ingested consumer browser-agent product whose rollout decision was gated on prompt-injection robustness.
- Topic: [Policy](../topics/policy.md)
