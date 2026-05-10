---
type: entity
title: Claude for Chrome
slug: claude-for-chrome
created: 2026-05-10
updated: 2026-05-10
sources: [prompt-injection-defenses]
tags: [product, browser, agents, claude, prompt-injection]
---

# Claude for Chrome

Anthropic's [Claude](claude.md)-powered browser extension that lets [Claude](claude.md) act as an [agent](../concepts/agents.md) inside the user's browser — browsing websites, completing tasks, and operating on the user's context and data. As of **2025-11-24** the extension moved from **research preview to beta**, available to all users on the **Max plan** ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

## What we know

### Status and rollout

- **Pre-2025-11-24**: research preview only.
- **From 2025-11-24**: beta, available to all Max-plan users. Rollout decision was explicitly gated on cumulative improvements in [prompt-injection](../concepts/prompt-injection.md) robustness — "These improvements have informed our decision to expand the Claude for Chrome extension from research preview to beta" ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

### Why prompt injection is the central security concern

Browsing-as-an-agent multiplies the [prompt-injection](../concepts/prompt-injection.md) attack surface: every webpage the agent visits is a potential vector for adversarial instructions placed in page content. "For AI agents to be genuinely useful, they need to be able to act on your behalf — to browse websites, complete tasks, and work with your context and data. But this comes with risk: every webpage an agent visits is a potential vector for attack" ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

This makes Claude for Chrome the first ingested *consumer-facing* embodiment of the [trustworthy-agents](../sources/trustworthy-agents.md) four-layer architecture: the **environment** layer is the open web, where adversaries can position content; the **tool** layer is the Chrome extension's DOM access; the **harness** layer governs what actions the agent can take per page; the **model** layer is [Claude](claude.md) Opus 4.5 with prompt-injection-resistant training.

### Defense stack at launch

Three layers, jointly responsible for the published 1% attack success rate ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)):

1. **Model-layer training.** Reinforcement learning against simulated injections in web content; the model is rewarded for correctly identifying and refusing them.
2. **Runtime classifiers.** Scan all untrusted content for adversarial commands across attack families — "hidden text, manipulated images, deceptive UI elements." Sits in the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) family of runtime safeguards, though the post does not explicitly identify the browser classifiers as the same architecture.
3. **Scaled expert human red-teaming**, plus external "Arena-style challenges."

### Headline benchmark

**1% attack success rate (ASR)** against Anthropic's internal **Best-of-N attacker** given **100 attempts per environment** — the launch evidence behind the move from preview to beta. The post characterizes this as "a new standard in robustness to prompt injections" while explicitly stating that 1% ASR still represents meaningful risk and that "no browser agent is immune to prompt injection" ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

## Open questions

- ASR is **not broken down by attack family** (hidden-text vs. manipulated-image vs. deceptive-UI).
- ASR is **not compared against prior [Claude](claude.md) versions** or against any third-party / cross-vendor benchmark — reinforcing the gap that [Trustworthy agents](../sources/trustworthy-agents.md) names as the central ecosystem-level need.
- The post commits to ongoing investment as attack techniques evolve, but does not specify a re-measurement cadence.

## Sources

- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — beta launch + 1% Best-of-N ASR for [Claude](claude.md) Opus 4.5.

## Related

- Entity: [Claude](claude.md) — the model layer.
- Concept: [AI agents](../concepts/agents.md) — four-layer architecture (model + harness + tools + environment).
- Concept: [Prompt injection](../concepts/prompt-injection.md) — the central agent-security threat the rollout is gated on.
- Concept: [Constitutional Classifiers](../concepts/constitutional-classifiers.md) — runtime-safeguard family that contains the classifiers scanning untrusted page content.
- Topic: [Policy](../topics/policy.md) — agent-governance framing.
