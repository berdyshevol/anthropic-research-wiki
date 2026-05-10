---
url: https://www.anthropic.com/research/trustworthy-agents
title: Trustworthy agents in practice
published: 2026-04-09
fetched: 2026-05-09
category: Policy
authors: not listed
---

# Trustworthy Agents in Practice

Examines how AI agents (models that direct their own processes and tool use autonomously) can be developed and deployed responsibly. Details Anthropic's framework for building trustworthy agents while maintaining utility.

## Core claims

- Agents are "a new frontier for governance" because they operate with reduced human oversight compared to chatbots.
- Agent autonomy creates dual risks: misreading user intent AND vulnerability to prompt injection attacks.

## Five framework principles

- Keeping humans in control
- Aligning with human values
- Securing agents' interactions
- Maintaining transparency
- Protecting privacy

## Agent architecture: four interconnected components

1. **The Model** — intelligence enabling task capability, shaped through training
2. **A Harness** — instructions and guardrails governing operation
3. **Tools** — services and applications the model can access
4. **An Environment** — operational context and accessible data/systems

"Agent behavior depends on all four layers working together." Oversight requires attending to all components, not just the model.

## Key practical implementations

**Plan Mode** (Claude Code) — agent presents complete intended strategy upfront for user review and editing before execution begins, rather than approving individual actions sequentially.

**Subagents** — emerging complexity as agents delegate to parallel subagents raises new oversight challenges.

**Training for calibration** — Claude's training includes scenarios placing the model in ambiguous situations, reinforcing pause behavior over assumption. Research indicates that on complex tasks, Claude checks in twice as frequently as on simple ones.

**Multi-layer security against prompt injection:**
- Model training to recognize injection patterns
- Production traffic monitoring
- External red-teaming

## Evidence

User interruption rates remain stable between simple and complex tasks, while Claude's self-checking approximately doubles on complex work.

## Ecosystem recommendations

1. **Benchmarks** — standardized, independently verified testing for prompt injection resistance and uncertainty surfacing (NIST positioned as coordinating body).
2. **Evidence sharing** — industry-wide publication of agent usage data and failure modes.
3. **Open standards** — Model Context Protocol (donated to Linux Foundation's Agentic AI Foundation) exemplifies how open protocols embed security into shared infrastructure.

## Named products and concepts

- Claude Code, Claude Cowork, Claude Code Enterprise
- Model Context Protocol
- Claude's Constitution
- Mythos (recent model release)
- NIST Center for AI Standards and Innovation (CAISI)
- Linux Foundation's Agentic AI Foundation

## Limitations and open questions

- "No single line of defense is enough to guarantee protection" against prompt injection.
- Multi-layered defenses across model, tools, environment, and permissions configuration remain essential.
- Coordination patterns for managing subagent workflows remain an unsolved design challenge.
