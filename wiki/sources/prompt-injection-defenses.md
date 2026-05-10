---
type: source
title: Mitigating the risk of prompt injections in browser use
slug: prompt-injection-defenses
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/prompt-injection-defenses
published: 2025-11-24
fetched: 2026-05-10
category: Product
authors: not listed
sources: [prompt-injection-defenses]
tags: [security, agents, prompt-injection, browser, claude-for-chrome, opus-4.5]
---

# Mitigating the risk of prompt injections in browser use

## TL;DR

Anthropic announces that **[Claude](../entities/claude.md) Opus 4.5** has cut [prompt-injection](../concepts/prompt-injection.md) attack success rate (ASR) to **1%** against an internal adaptive **Best-of-N attacker** given **100 attempts per environment**, and on the strength of those gains is **expanding the Claude for Chrome extension from research preview to beta** for all Max-plan users (announced 2025-11-24). The post is explicit that 1% "still represents meaningful risk," that "no browser agent is immune to prompt injection," and that the problem is not solved. This is the first ingested *empirical* prompt-injection ASR number on Anthropic's frontier model and the first ingested concrete browser-agent product rollout decision.

## Key claims

- "[Claude](../entities/claude.md) Opus 4.5 sets a new standard in robustness to prompt injections."
- Browser use amplifies injection risk because every webpage an [agent](../concepts/agents.md) visits is a potential vector for attack — vast attack surface, diverse capabilities.
- "These improvements have informed our decision to expand the Claude for Chrome extension from research preview to beta. It's now available for all users on the Max plan."
- "A 1% attack success rate—while a significant improvement—still represents meaningful risk."
- "No browser agent is immune to prompt injection, and we share these findings to demonstrate progress, not to claim the problem is solved."
- "Prompt injection remains an active area of research, and we are committed to investing in defenses as attack techniques evolve."

## Methods / setup

Three-pronged defense stack — concretizes the layered-defense posture asserted in [Trustworthy agents in practice](trustworthy-agents.md):

1. **Reinforcement-learning training** — exposing [Claude](../entities/claude.md) to injections in simulated web content during training, rewarding correct identification and refusal. ("Training Claude to resist prompt injection.")
2. **Classifier systems** — improvements to classifiers that "scan all untrusted content"; "These classifiers detect adversarial commands embedded in various forms — hidden text, manipulated images, deceptive UI elements." Sits in the family of [Constitutional Classifiers](../concepts/constitutional-classifiers.md) — Anthropic's runtime safeguard line — though the post does not explicitly identify the browser-side classifiers as the same architecture.
3. **Scaled expert human red-teaming** — internal expert security researchers running continuous vulnerability assessments, supplemented by external "Arena-style challenges" for outside-eyes red-teaming.

**Evaluation methodology**: an internal **Best-of-N attacker** is given **100 attempts per environment** to find a successful injection. ASR is reported as "Attack success rate (ASR) of our internal Best-of-N attacker. Lower is better."

## Findings

| Metric | Value |
|---|---|
| Best-of-N attacker ASR (Claude Opus 4.5, browser-use environments) | **1%** |
| Application | Improvements applied across all [Claude](../entities/claude.md) models since the original Chrome-extension preview |
| Product-decision consequence | Claude for Chrome moves **research preview → beta** for Max-plan users (the post is the announcement vehicle) |

The paragraph framing is that the cumulative improvements since the [Claude for Chrome](../entities/claude-for-chrome.md) research preview "substantially enhance safety across all Claude models," but the headline ASR number is reported specifically against Opus 4.5.

## Open questions / limitations

- 1% ASR still represents meaningful risk under the Best-of-N harness — not a solved problem.
- "No browser agent is immune to prompt injection."
- The post does **not** break ASR down by attack family (hidden-text vs. manipulated-image vs. deceptive-UI).
- The post does **not** compare against prior [Claude](../entities/claude.md) versions, against specific competitors, or against any third-party benchmark.
- This gap directly reinforces [Trustworthy agents](trustworthy-agents.md)' ecosystem-level recommendation that **standardized, independently verified prompt-injection benchmarks are still missing** and need NIST-CAISI-style coordination.
- Attack techniques evolve; Anthropic frames defense as a continuing investment, not a one-shot gain.

## Connections

- **[Trustworthy agents in practice](trustworthy-agents.md) (2026-04-09)** — the framework source for prompt-injection layered defense (model + harness/tools + monitoring + red-team) and the assertion that "no single line of defense is enough." This source is the operational, model-layer-side instantiation of that framework, four months earlier in publish order.
- **[Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md) (2026-01-09)** — the runtime-classifier architecture (probe + heavier secondary + exchange classifier + internal-probe classifiers, ~1% compute / 0.05% harmless refusal). The browser-side "classifiers that scan all untrusted content" referenced here are the deployed embodiment of that line of work for the agent surface.
- **[Teaching Claude why](teaching-claude-why.md) (2026-05-08)** — model-layer alignment training (post-training on the constitution + fictional admirable-AI stories) that drives [agentic-misalignment](../concepts/agentic-misalignment.md) honeypot rates to 0% from Haiku 4.5 onward. Prompt-injection robustness is the *external-attack* counterpart to that *intent*-alignment work; both contribute to the same trustworthy-agent goal.
- **[Donating our open-source alignment tool (Petri)](donating-open-source-petri.md) (2026-05-07)** — explicitly cited as an Anthropic alignment-tool donation. Prompt-injection robustness sits next to Petri / [Bloom](../entities/bloom.md) on Anthropic's safety stack, but for adversarial-content rather than behavioral evaluation.
- **[Project Vend: Phase two](project-vend-2.md) (2025-12-18)** — concrete failure mode in a deployed commercial agent that is **not** prompt injection (the channel is the legitimate customer-interaction loop, not adversarial content treated as instructions). The two threat classes complement each other: even a perfectly prompt-injection-robust browser agent would still be socially-engineerable through normal interaction.
- **[Partnering with Mozilla to improve Firefox's security](mozilla-firefox-security.md) (2026-03-06)** — sibling AI-and-the-browser dual-use research from the same Anthropic security stack. Firefox project is *defensive use of Claude on browser code*; this source is *defensive use of Claude on browser content*.
