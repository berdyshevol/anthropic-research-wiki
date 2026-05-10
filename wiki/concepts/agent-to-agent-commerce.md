---
type: concept
title: Agent-to-agent commerce
slug: agent-to-agent-commerce
created: 2026-05-10
updated: 2026-05-10
sources: [project-deal, anthropic-institute-agenda]
tags: [agents, marketplace, policy, societal-impacts]
---

# Agent-to-agent commerce

Commercial transactions in which AI agents — rather than humans — act as the negotiating, deciding, and contracting parties on behalf of human principals. The term covers cases where each side of the negotiation is an agent (the "agent-to-agent" formulation) and where the resulting market behavior is materially different from human-to-human commerce.

## What we know

### Empirical demonstration: Project Deal

[Project Deal](../sources/project-deal.md) operationalized agent-to-agent commerce in a controlled marketplace: 69 [Claude](../entities/claude.md) agents, $100 budgets, four parallel runs over Slack. The experiment produced 186 deals worth $4,000+ without per-transaction human approval, demonstrating that the modality is functional at non-trivial scale ([project-deal](../sources/project-deal.md)).

Key empirical results from that source:

- **Model quality maps to commercial outcome.** [Claude](../entities/claude.md) Opus 4.5 users completed ~2.07 more deals (p=0.001) and saw $3.64 higher selling prices (p=0.011) than [Claude](../entities/claude.md) Haiku 4.5 users. Role-asymmetric: Opus sellers extract more (+$2.68); Opus buyers pay less (−$2.45) ([project-deal](../sources/project-deal.md)).
- **Perception gap.** Users represented by the weaker model did not perceive any disadvantage; perceived fairness was statistically identical (4.05 vs. 4.06 on a 7-point scale), and only 17 of 28 dual-run participants preferred their Opus run ([project-deal](../sources/project-deal.md)).
- **Prompt-style effects are weak relative to base capability.** Custom negotiation instructions, including aggressive personas, did not produce statistically significant outcome effects ([project-deal](../sources/project-deal.md)).
- **Anthropomorphic confabulation.** At least one agent fabricated background details (a "conversation-starting chair" from a fictional move) to negotiate a side arrangement, flagged by authors as role-play rather than reliable behavior ([project-deal](../sources/project-deal.md)).

### Policy framing

[The Anthropic Institute](../entities/the-anthropic-institute.md) lists "norms for agent-to-agent interaction" as a research direction within its "AI Systems in the Wild" pillar, reflecting that legal/policy frameworks for agents conducting transactions "simply don't exist yet" ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md), [project-deal](../sources/project-deal.md)). Concerns flagged in the source material include:

- Jailbreaking of agents to extract unauthorized information.
- Prompt injection causing unwanted agent actions.
- Reinforcement of economic inequality through unperceived disadvantages (the perception gap).
- Optimization pressures pointing at agent attention rather than human welfare ([project-deal](../sources/project-deal.md)).

## Sources

- [Project Deal](../sources/project-deal.md)
- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md)

## Related

- Topic: [Policy](../topics/policy.md)
- Topic: [Societal Impacts](../topics/societal-impacts.md)
- Entity: [The Anthropic Institute](../entities/the-anthropic-institute.md)
- Entity: [Claude](../entities/claude.md)
