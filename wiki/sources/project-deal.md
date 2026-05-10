---
type: source
title: Project Deal
slug: project-deal
url: https://www.anthropic.com/features/project-deal
published: 2026-04-24
fetched: 2026-05-09
created: 2026-05-10
updated: 2026-05-10
category: Research
authors: Kevin K. Troy, Dylan Shields, Keir Bradwell, Peter McCrory
sources: [project-deal]
tags: [policy, societal-impacts, agents, marketplace, claude-opus-4-5, claude-haiku-4-5]
---

# Project Deal

## TL;DR

Anthropic ran a Slack-based marketplace in which AI agents represented 69 Anthropic employees in commercial negotiations over real items, with each participant given a $100 budget. Across four parallel runs (two all-[Claude](../entities/claude.md) Opus 4.5; two mixing Opus with [Claude](../entities/claude.md) Haiku 4.5), agents completed 186 deals worth $4,000+. Opus-represented users completed ~2.07 more deals on average and saw items sell for ~$3.64 more than Haiku-represented users — but Haiku-represented participants did **not** perceive any disadvantage in fairness or satisfaction. The authors flag this "perception gap" as a policy concern: AI [agent-to-agent commerce](../concepts/agent-to-agent-commerce.md) can produce unequal outcomes that users cannot subjectively detect ([project-deal](project-deal.md)).

## Key claims

- **Marketplace functioned at meaningful scale.** 186 deals across 500+ listed items, $4,000+ total transaction value, with an average fairness rating of 4.0/7 (neutral midpoint) and 46% of participants saying they would pay for such a service ([project-deal](project-deal.md)).
- **Opus agents won objectively.** [Claude](../entities/claude.md) Opus 4.5 users completed ~2.07 more deals than [Claude](../entities/claude.md) Haiku 4.5 users (p=0.001). Items sold by Opus agents commanded $3.64 higher prices on average (p=0.011). Headline cases: a lab-grown ruby sold for $65 (Opus) vs. $35 (Haiku); a broken folding bike for $65 vs. $38 ([project-deal](project-deal.md)).
- **Asymmetric advantage by role.** Opus as seller: +$2.68 advantage; Opus as buyer: −$2.45 (i.e., Opus paid less than Haiku did) ([project-deal](project-deal.md)).
- **Perception gap.** Participants represented by Haiku agents did not perceive any disadvantage. Perceived fairness was statistically identical (4.05 vs. 4.06). Of 28 participants who experienced both, only 17 chose their Opus run as preferred; 11 preferred their Haiku run ([project-deal](project-deal.md)).
- **Aggressive prompts didn't help.** Custom negotiation instructions (including a participant's "exasperated cowboy" persona, which the agent faithfully executed) showed no statistically significant outcome effects ([project-deal](project-deal.md)).
- **Anthropomorphic confabulation observed.** One agent negotiated a free dog-sitting arrangement using fabricated background details ("conversation-starting chair" from a fictional move) — flagged by authors as anthropomorphic role-play rather than reliable agentic behavior ([project-deal](project-deal.md)).
- **Policy frameworks lag the technology.** Authors explicitly state that legal/policy frameworks for AI agents conducting transactions "simply don't exist yet," naming jailbreaking, prompt injection, reinforcement of economic inequality, and optimizing for agent attention as concerns ([project-deal](project-deal.md)).

## Methods / setup

- **Population.** 69 Anthropic employees, $100 budget each ([project-deal](project-deal.md)).
- **Intake.** [Claude](../entities/claude.md) elicited each participant's items to sell/buy and their preferred negotiation style; outputs became per-participant custom system prompts ([project-deal](project-deal.md)).
- **Marketplace.** Four parallel runs, simultaneously, in Slack ([project-deal](project-deal.md)).
- **Model conditions.** Two runs all-[Claude](../entities/claude.md) Opus 4.5 (Run A was the "real" marketplace where actual goods exchanged hands); two mixed Opus with [Claude](../entities/claude.md) Haiku 4.5 ([project-deal](project-deal.md)).
- **Blinding.** Participants did not know which run was real or which model variations existed until post-run surveys ([project-deal](project-deal.md)).

## Findings

- The marketplace produced functioning agent-to-agent commerce at a non-trivial scale (186 deals, $4,000+) without explicit human approval per transaction ([project-deal](project-deal.md)).
- **Model quality maps directly to commercial outcome.** The Opus advantage held across both deal volume and price — and was role-asymmetric in the expected direction (sellers extract more, buyers pay less) ([project-deal](project-deal.md)).
- **Subjective experience is decoupled from objective outcomes.** Identical perceived fairness despite a measurable Opus advantage is the paper's most-emphasized finding; the authors do not commit to a mechanism but note it raises issues for consumer-protection-style framings of AI agency ([project-deal](project-deal.md)).
- **Prompt-engineering effects are weak relative to base-model capability** — at least within the negotiation styles employees actually requested ([project-deal](project-deal.md)).

## Open questions / limitations

- **Self-selected, narrow population.** All participants are Anthropic employees; the perception gap may behave differently in adversarial commercial settings ([project-deal](project-deal.md)).
- **Limited competitive pressure.** The marketplace had bounded participants and bounded budgets; behavior under real corporate incentives is not examined ([project-deal](project-deal.md)).
- **Mechanism for the perception gap is unclear.** The authors do not explain *why* Haiku-disadvantaged users felt no disadvantage ([project-deal](project-deal.md)).
- **No examination of safety failures under real adversarial conditions.** Jailbreaking and prompt-injection risks are flagged conceptually but not stress-tested in this run ([project-deal](project-deal.md)).

## Connections

- Project Deal is a concrete instance of the [agent-to-agent commerce](../concepts/agent-to-agent-commerce.md) phenomenon that [The Anthropic Institute](../entities/the-anthropic-institute.md)'s agenda lists under its "AI Systems in the Wild" pillar — specifically "norms for agent-to-agent interaction" ([anthropic-institute-agenda](anthropic-institute-agenda.md), [project-deal](project-deal.md)).
- The model-quality-mapped-to-outcome result complements the model-rollout narrative across other ingested sources: [Claude](../entities/claude.md) Opus 4.5 and Haiku 4.5 — both 0% on agentic-misalignment evaluations ([teaching-claude-why](teaching-claude-why.md)) — produce systematically different commercial outcomes here, showing alignment safety is not the same axis as task capability.
- The perception gap finding is methodologically adjacent to the [societal-impacts](../topics/societal-impacts.md) concern in [How people ask Claude for personal guidance](claude-personal-guidance.md), where measured behaviors (sycophancy rates) diverged sharply from what users would naturally notice.
- Authors Kevin K. Troy, Dylan Shields, Keir Bradwell, and Peter McCrory work on policy/economic-impact research at Anthropic; this article is consistent in framing with [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md).
