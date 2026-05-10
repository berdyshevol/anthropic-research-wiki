---
url: https://www.anthropic.com/research/measuring-agent-autonomy
title: Measuring AI agent autonomy in practice
published: 2026-02-18
fetched: 2026-05-10
category: Societal Impacts
authors: Miles McCain, Thomas Millar, Saffron Huang, Jake Eaton, Kunal Handa, Michael Stern, Alex Tamkin, Matt Kearney, Esin Durmus, Judy Shen, Jerry Hong, Brian Calvert, Jun Shern Chan, Francesco Mosconi, David Saunders, Tyler Neylon, Gabriel Nicholas, Sarah Pollack, Jack Clark, Deep Ganguli
---

# Measuring AI Agent Autonomy in Practice

**Publication Date:** February 18, 2026

## Abstract/Summary

This research empirically examines how AI agents are deployed and used in practice across Anthropic's systems. Using privacy-preserving analysis of millions of human-agent interactions, the study investigates autonomy levels, user adaptation patterns, risk profiles, and oversight mechanisms in real-world deployments.

## Key Claims

1. **Increasing Autonomy in Practice**: The 99.9th percentile turn duration in Claude Code nearly doubled from under 25 minutes (October 2025) to over 45 minutes (January 2026), indicating agents operate increasingly independently.

2. **Trust-Based Oversight Shift**: Experienced users move from approving individual actions (~20% auto-approve for new users) to monitoring and intervening strategically (~40%+ auto-approve for experienced users), while interrupt rates increase with experience.

3. **Agent Self-Limitation**: Claude Code asks for clarification more than twice as often on complex tasks compared to minimal-complexity tasks—more frequently than humans interrupt the agent.

4. **Low-Risk Current Deployment**: Most agent actions are reversible (80% have safeguards, 73% involve humans in oversight), with only 0.8% being irreversible.

5. **Concentrated Domain Usage**: Software engineering accounts for nearly 50% of tool calls on the public API, with emerging but limited use in healthcare, finance, and cybersecurity.

## Methods/Setup

**Data Sources:**

- **Public API**: Analyzed ~998,481 individual tool calls from thousands of customers to assess breadth of deployment patterns
- **Claude Code**: Tracked complete sessions to measure autonomy, interruptions, and oversight dynamics

**Measurement Approach:**

- Turn duration: Time elapsed between agent action initiation and stopping point
- Auto-approval rates: Percentage of sessions using full autonomous operation
- Interrupt rates: Human interventions during agent execution
- Risk/autonomy scoring: Claude-generated classifications (1-10 scale) for task clusters, validated against internal data

## Findings

### Autonomy Metrics

- Median Claude Code turn lasts ~45 seconds with stable distribution below 99th percentile
- 99.9th percentile turn duration shows "smooth" growth rather than sharp jumps at model releases, suggesting capability overhang
- Internal Anthropic users: success rate on difficult tasks doubled (August-December), while average interventions decreased from 5.4 to 3.3 per session

### User Behavior Patterns

- Auto-approval increases from 20% (new users, <50 sessions) to 40%+ (experienced users, ~750 sessions)
- Interrupt rates increase with experience: 5% for new users vs. 9% for experienced users
- Complex tasks show lower human involvement (67%) than simple tasks (87%)

### Agent Self-Monitoring

- Claude Code initiates clarification questions at higher rates as complexity increases
- On highest-complexity tasks, agent-initiated stops exceed human interruptions by 2:1 ratio
- Common Claude stops: proposing approaches (35%), gathering diagnostic information (21%), requesting credentials (12%)

### Risk Assessment

- 80% of tool calls employ safeguards; 73% maintain human oversight
- Only 0.8% involve irreversible actions (e.g., customer-facing emails)
- Risk concentrated in security, financial, and medical domains (though many appear to be evaluations)
- High autonomy clusters: cryptocurrency trading (autonomy 7.7), system monitoring (8.0), meeting reminders (7.6)

### Domain Distribution

- Software engineering: 47% of API tool calls
- Other domains: <5% each (business intelligence, customer service, sales, finance, e-commerce)

## Limitations

- **Single Provider Bias**: Data only from Anthropic; other models may show different patterns
- **Fragmented API View**: Cannot reliably link independent API requests into coherent agent sessions
- **Classification Method**: Claude-generated risk/autonomy scores lack manual validation (though internal spot-checking performed)
- **Context Blindness**: Limited visibility into downstream human review or production vs. evaluation status
- **Temporal Window**: Observations limited to late 2025–early 2026; rapid change expected
- **Sampling Bias**: API analysis overrepresents deployments with many sequential calls (e.g., iterative coding)

## Concepts, Products & Organizations Mentioned

**Anthropic Products:**
- Claude Code (interactive coding agent)
- Claude Cowork (agent accessibility product)
- Public API

**Measurement Tools:**
- CLIO (privacy-preserving infrastructure)
- Plan Mode (Claude Code feature)
- Fast Mode (speed optimization)
- OpenTelemetry (monitoring)

**External References:**
- METR's "Measuring AI Ability to Complete Long Tasks" (capability benchmark)
- Simon Willison's agent definition framework
- Kasirzadeh & Gabriel (2025) - four-dimensional agentic framework
- Pan et al. (2025) - survey of production agent simplicity
- Yang et al. (2025) - Perplexity usage analysis

**Key Domains:**
- Software engineering
- Cybersecurity/red-teaming
- Healthcare records access
- Financial trading
- Email triage

## Open Questions/Future Work

1. Will adoption patterns in other domains match software engineering's trajectory?
2. How do agents built on competing models differ in autonomy and oversight patterns?
3. Can reliable session-linking methodology be developed for API traffic?
4. What triggers the shift from approval-based to monitoring-based oversight?
5. Will the frontier of risk and autonomy expand as adoption widens?

## Recommendations

**For Model Developers:**
- Invest in post-deployment monitoring infrastructure
- Train models to recognize and surface uncertainty proactively
- Develop privacy-preserving cross-industry session tracking

**For Product Developers:**
- Design visibility tools enabling user monitoring of agent behavior
- Create simple intervention mechanisms for mid-task redirection
- Implement real-time steering and activity logging capabilities

**For Policymakers:**
- Avoid mandating specific interaction patterns (e.g., per-action approval)
- Focus on effective monitoring/intervention capacity rather than rigid controls
- Support infrastructure development for empirical agent measurement

## Notable Quote

"Effective oversight of agents will require new forms of post-deployment monitoring infrastructure _and_ new human-AI interaction paradigms that help both the human and the AI manage autonomy and risk together."
