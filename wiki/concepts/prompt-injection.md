---
type: concept
title: Prompt injection
slug: prompt-injection
created: 2026-05-10
updated: 2026-05-10
sources: [trustworthy-agents]
tags: [security, agents, threat-model]
---

# Prompt injection

Adversarial content placed where an [agent](agents.md) will read it (a webpage, a tool result, an email body, a file) so that the model treats the injected text as instructions rather than data, redirecting the agent's behavior away from the user's intent. Anthropic flags it as one of two central risks introduced by agent autonomy — alongside the agent simply misreading user intent ([trustworthy-agents](../sources/trustworthy-agents.md)).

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

## Open questions

- **No proven sufficiency.** Even a layered defense is not asserted to guarantee protection; the source explicitly leaves "guarantee" out of reach ([trustworthy-agents](../sources/trustworthy-agents.md)).
- **No cross-vendor benchmark** for prompt-injection resistance currently exists at the level needed for comparison; this is the gap NIST CAISI is asked to coordinate ([trustworthy-agents](../sources/trustworthy-agents.md)).

## Sources

- [Trustworthy agents in practice](../sources/trustworthy-agents.md)

## Related

- Concept: [AI agents](agents.md) — the four-layer architecture in which prompt-injection defenses live.
- Concept: [Agent-to-agent commerce](agent-to-agent-commerce.md) — operational setting where the threat is named.
- Topic: [Policy](../topics/policy.md)
