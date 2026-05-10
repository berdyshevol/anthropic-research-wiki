---
url: https://www.anthropic.com/research/prompt-injection-defenses
title: Mitigating the risk of prompt injections in browser use
published: 2025-11-24
fetched: 2026-05-10
category: Product
authors: not listed
---

# Mitigating the risk of prompt injections in browser use

## TL;DR

Anthropic announces that Claude Opus 4.5 sets a new standard in robustness against prompt-injection attacks against browser-using agents, achieving a **1% attack success rate (ASR)** against an internal adaptive Best-of-N attacker (100 attempts per environment). On the strength of those gains, Anthropic is **expanding the Claude for Chrome extension from research preview to beta** for all users on the Max plan as of 2025-11-24. The post is explicit that 1% is "still meaningful risk," that "no browser agent is immune to prompt injection," and that the problem is not solved.

## Key claims

- Claude Opus 4.5 "sets a new standard in robustness to prompt injections."
- Prompt injection is "one of the most significant security challenges for browser-based AI agents."
- Browser use amplifies injection risk because every webpage an agent visits is a potential vector for attack — vast attack surfaces and diverse agent capabilities.
- Improvements since the research preview "have informed our decision to expand the Claude for Chrome extension from research preview to beta. It's now available for all users on the Max plan."
- A 1% attack success rate "while a significant improvement—still represents meaningful risk."
- "No browser agent is immune to prompt injection, and we share these findings to demonstrate progress, not to claim the problem is solved."
- "Prompt injection remains an active area of research, and we are committed to investing in defenses as attack techniques evolve."

## Methods / setup

Three-pronged defense stack:

1. **Reinforcement learning training** — exposing Claude to injections in simulated web content during training, rewarding correct identification and refusal. ("Training Claude to resist prompt injection.")
2. **Classifier systems** — improving classifiers that "scan all untrusted content"; "These classifiers detect adversarial commands embedded in various forms—hidden text, manipulated images, deceptive UI elements."
3. **Scaled expert human red teaming** — continuous internal red-team coverage supplemented by external "Arena-style challenges" for outside-eyes red-teaming.

Evaluation methodology:

- **Internal adaptive Best-of-N attacker** is given **100 attempts per environment** to find an injection that succeeds. ASR is reported as "Attack success rate (ASR) of our internal Best-of-N attacker. Lower is better."

## Findings

| Metric | Value |
|---|---|
| Best-of-N attacker ASR (Claude Opus 4.5) | **1%** |
| Improvements applied to | All Claude models — improvements since the original Chrome extension preview substantially enhance safety across all models |

Concrete product-decision consequence: Claude for Chrome moves from research preview → beta for Max plan users (the post itself is the announcement vehicle).

## Open questions / limitations

- 1% ASR still represents meaningful risk under the Best-of-N harness.
- "No browser agent is immune to prompt injection."
- Prompt injection is an active research area; defenses must evolve as attack techniques do.
- The post does not break down ASR by attack family (hidden text vs. manipulated image vs. deceptive UI), nor by environment.
- The post does not compare against prior Claude versions or against other vendors' agents — there is currently no cross-vendor benchmark.

## Notable quotes

- "For AI agents to be genuinely useful, they need to be able to act on your behalf—to browse websites, complete tasks, and work with your context and data. But this comes with risk: every webpage an agent visits is a potential vector for attack."
- "These classifiers detect adversarial commands embedded in various forms—hidden text, manipulated images, deceptive UI elements."
- "A 1% attack success rate—while a significant improvement—still represents meaningful risk."
- "No browser agent is immune to prompt injection, and we share these findings to demonstrate progress, not to claim the problem is solved."
- "Prompt injection remains an active area of research, and we are committed to investing in defenses as attack techniques evolve."

## Anthropic research linked or referenced

- "Teaching Claude why" — agentic misalignment reduction via constitution / fictional-story training.
- "Natural Language Autoencoders" — translating model thoughts into text.
- Open-source alignment tool donation (Petri).
- Constitutional Classifiers (referenced as part of the classifier line).

## Named products / concepts / tools

- Claude Opus 4.5
- Claude for Chrome (browser extension)
- Claude integrations: Slack, Microsoft 365 (mentioned alongside Chrome to convey expanded surface area)
- Prompt injection
- Constitutional Classifiers
- Best-of-N attacker (internal eval methodology)
- Arena-style challenges (external red-team format)
