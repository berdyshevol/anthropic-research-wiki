---
type: source
title: Measuring AI agent autonomy in practice
slug: measuring-agent-autonomy
url: https://www.anthropic.com/research/measuring-agent-autonomy
published: 2026-02-18
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Societal Impacts
authors: Miles McCain, Thomas Millar, Saffron Huang, Jake Eaton, Kunal Handa, Michael Stern, Alex Tamkin, Matt Kearney, Esin Durmus, Judy Shen, Jerry Hong, Brian Calvert, Jun Shern Chan, Francesco Mosconi, David Saunders, Tyler Neylon, Gabriel Nicholas, Sarah Pollack, Jack Clark, Deep Ganguli
sources: [measuring-agent-autonomy]
tags: [societal-impacts, agents, oversight, claude-code, measurement]
---

# Measuring AI agent autonomy in practice

## TL;DR

Anthropic empirically measures how AI [agents](../concepts/agents.md) are actually being deployed and used, drawing on **~998,481 individual public-API tool calls** from thousands of customers and full-session telemetry from [Claude](../entities/claude.md) Code. The headline trend: the **99.9th-percentile [Claude](../entities/claude.md) Code turn duration nearly doubled from under 25 minutes (October 2025) to over 45 minutes (January 2026)**, growing smoothly rather than jumping at model releases — interpreted as evidence of capability overhang and steady-state increase in real-world autonomy ([measuring-agent-autonomy](measuring-agent-autonomy.md)). User behavior co-evolves with experience: auto-approval rates rise from ~20% (new users) to 40%+ (~750-session veterans) while interrupt rates rise from 5% to 9% — a shift from approval-based to monitoring-based oversight. **Software engineering accounts for ~47% of API tool calls**; only **0.8%** of observed actions are irreversible. Claude Code self-initiates clarifications more than 2× more often on complex tasks than on simple ones, more frequently than humans interrupt it ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

## Key claims

- **Increasing autonomy is empirically observable.** The 99.9th-percentile [Claude](../entities/claude.md) Code turn duration nearly doubled from <25 min (Oct 2025) to >45 min (Jan 2026); the median sits at ~45 sec and is stable. Growth is "smooth" rather than jumping at model releases, suggesting agents inherit unused capability from prior models ("capability overhang") ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Internal Anthropic agent users got both more successful and less interventionist.** Success rate on difficult tasks doubled August–December 2025; average interventions per session fell from 5.4 to 3.3 ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Oversight pattern shifts with experience.** Auto-approval rises from ~20% (users with <50 sessions) to 40%+ (~750 sessions). Interrupt rates rise the other way: 5% (new) → 9% (experienced). Authors read this as a move from approving individual actions to monitoring a stream and intervening selectively ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Agent self-limitation is calibrated to complexity.** [Claude](../entities/claude.md) Code asks for clarification more than 2× more often on complex than on minimal-complexity tasks — and more frequently than humans interrupt it. On the highest-complexity tasks, **agent-initiated stops exceed human interruptions by 2:1**. The most common Claude-initiated stops: proposing approaches (35%), gathering diagnostic information (21%), requesting credentials (12%) ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Risk profile of current deployments is low-stakes.** **80%** of public-API tool calls employ safeguards, **73%** maintain human oversight, **0.8%** are irreversible (e.g., customer-facing emails). High-autonomy clusters are concentrated in narrow verticals — cryptocurrency trading (autonomy score 7.7/10), system monitoring (8.0), meeting reminders (7.6) ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Concentrated domain usage.** Software engineering accounts for **~47%** of public-API tool calls; other named domains (business intelligence, customer service, sales, finance, e-commerce) sit below 5% each. Healthcare, financial trading, and cybersecurity are emerging but limited ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Complex tasks see less, not more, human involvement.** 67% human involvement on complex tasks vs. 87% on simple ones — read by the authors as users delegating exactly the work they trust the agent to handle ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

## Methods / setup

- **Data sources.** Two complementary pipelines:
  - **Public API**: ~998,481 individual tool calls aggregated across thousands of customers, used to characterize *breadth* of deployment patterns.
  - **[Claude](../entities/claude.md) Code**: complete-session telemetry, used to measure *autonomy and oversight dynamics* over time and with user experience ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Privacy-preserving infrastructure: Clio.** The same conversation-analysis system used elsewhere on the wiki for usage observation under privacy constraints (see [How people ask Claude for personal guidance](claude-personal-guidance.md), [What 81,000 People Want from AI](81k-interviews.md), [Anthropic Economic Index report: Learning curves](economic-index-march-2026-report.md)) — extended here to agent traces rather than chat conversations ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Operational definitions used in the analysis.**
  - *Turn duration* — wall-clock time between the agent action initiating and the next stop.
  - *Auto-approval rate* — fraction of sessions configured for fully autonomous operation.
  - *Interrupt rate* — fraction of sessions in which the human intervenes mid-execution.
  - *Risk and autonomy scoring* — Claude-generated 1–10 classifications applied to task clusters, validated against internal data via spot-checking but not manually labeled at scale ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Comparators referenced.** METR's *Measuring AI Ability to Complete Long Tasks* benchmark (capability ceiling); Simon Willison's agent definition framework; Kasirzadeh & Gabriel (2025) four-dimensional agentic framework; Pan et al. (2025) survey of production agent simplicity; Yang et al. (2025) Perplexity usage analysis ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

## Findings

### Autonomy metrics

- **Median Claude Code turn ≈ 45 seconds**, distribution stable below the 99th percentile across the study window.
- **99.9th-percentile turn nearly doubles** from <25 min (Oct 2025) to >45 min (Jan 2026), growing smoothly rather than jumping at releases — capability-overhang interpretation ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Internal Anthropic users**: success on difficult tasks doubled Aug–Dec 2025; average interventions per session fell from 5.4 → 3.3 ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

### User behavior patterns

- Auto-approval **20% → 40%+** as users move from <50 to ~750 sessions.
- Interrupt rate **5% → 9%** over the same span — not despite increased trust but because experienced users monitor more strategically.
- Complex tasks: **67%** human-involvement rate vs. **87%** on simple ones ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

### Agent self-monitoring

- Claude Code's clarification-question rate **more than doubles** from minimal-complexity to complex tasks.
- On highest-complexity tasks, **agent-initiated stops exceed human interruptions ~2:1**.
- Common Claude-initiated stops: proposing approaches (35%), gathering diagnostic information (21%), requesting credentials (12%) ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

### Risk and autonomy distribution

- **80%** of tool calls use safeguards; **73%** maintain human oversight; **0.8%** irreversible.
- Highest-risk activity is concentrated in security, finance, and healthcare — though many of those calls appear to be evaluations, not production traffic.
- Highest-autonomy task clusters: system monitoring (autonomy 8.0/10), cryptocurrency trading (7.7), meeting reminders (7.6) ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

### Domain distribution

- Software engineering: **~47%** of API tool calls.
- All other named domains: <5% each ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

## Open questions / limitations

- **Single-provider data.** All measurements come from Anthropic surfaces ([Claude](../entities/claude.md) Code, public API). Other providers' agents may behave differently; cross-vendor comparison would require shared infrastructure that does not yet exist ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Fragmented API view.** Independent API requests cannot reliably be linked into coherent agent sessions, so session-level metrics on the API side are weaker than on Claude Code ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Classification rigor.** Risk and autonomy scores are Claude-generated; spot-checked against internal data but not manually labeled at scale ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Production-vs-eval ambiguity.** Many high-risk-domain calls appear to be evaluations rather than live deployments, but the dataset cannot reliably tell them apart ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Sampling bias.** API analysis overweights deployments with many sequential tool calls (e.g., iterative coding) — likely overstates software engineering's real share ([measuring-agent-autonomy](measuring-agent-autonomy.md)).
- **Short window.** Late 2025–early 2026; rapid change is expected ([measuring-agent-autonomy](measuring-agent-autonomy.md)).

## Connections

- **Direct empirical extension of [Trustworthy agents in practice](trustworthy-agents.md).** That source's only quantitative behavioral claim — "[Claude](../entities/claude.md) checks in twice as often on complex tasks as on simple ones, while user interruption rates remain stable" — was reported without methodology detail and flagged as a limitation in the wiki's existing notes. This source is the methodological backing: the same self-check pattern is now grounded in Claude Code session telemetry, with quantified clarification-rate increases by complexity and quantified human-involvement decreases (87% simple → 67% complex). It also extends the claim with the *agent-initiated stops 2:1 over human interruptions on highest-complexity tasks* finding.
- **Recommendation alignment with [The Anthropic Institute](../entities/the-anthropic-institute.md)'s "AI Systems in the Wild" pillar.** [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md) names *autonomous agent governance* and *norms for agent-to-agent interaction* as research directions; this source operationalizes the measurement infrastructure that pillar will need.
- **Methodological cousin to [How people ask Claude for personal guidance](claude-personal-guidance.md), [What 81,000 People Want from AI](81k-interviews.md), and the conversation-derived [Anthropic Economic Index](../entities/anthropic-economic-index.md) reports.** Same Clio-based, privacy-preserving observation regime, applied to agent traces (tool calls, sessions) rather than to chat conversations or labor-market exposure.
- **Quantifies the long-running-agents trajectory.** The doubling of 99.9th-percentile [Claude](../entities/claude.md) Code turn duration (<25 min → >45 min in 4 months) is the production-distribution echo of the multi-day worked examples documented in [Long-running Claude for scientific computing](long-running-claude.md) and [Vibe physics: The AI grad student](vibe-physics.md). See [long-running agents](../concepts/long-running-agents.md).
- **Internal-Anthropic-engineer parallel: [How AI is transforming work at Anthropic](how-ai-is-transforming-work-at-anthropic.md).** Same telemetry source (Claude Code transcripts), but a different sample (~200,000 internal-Anthropic-engineer transcripts, Feb vs. Aug 2025) and different summary statistics — max consecutive tool calls per session **+116%** (9.8 → 21.2) and human turns per transcript **−33%** (6.2 → 4.1) over six months. Both signals point the same direction: longer autonomous runs at higher complexity.
- **Policy framing.** The source's recommendations to policymakers — avoid mandating per-action approval, focus on monitoring/intervention capacity, support cross-vendor measurement infrastructure — are the deployment-side complement to the [Trustworthy agents](trustworthy-agents.md) ecosystem moves (NIST-coordinated benchmarks, MCP open standards). See [Policy](../topics/policy.md).
