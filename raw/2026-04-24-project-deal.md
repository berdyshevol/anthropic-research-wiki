---
url: https://www.anthropic.com/features/project-deal
title: Project Deal
published: 2026-04-24
fetched: 2026-05-09
category: Research
authors: Kevin K. Troy, Dylan Shields, Keir Bradwell, Peter McCrory
---

# Project Deal: Claude-Run Marketplace Experiment

Anthropic ran a marketplace where AI agents represented 69 employees in commercial negotiations. Tested whether AI agents could effectively conduct agent-to-agent commerce and whether model quality differences would create measurable market advantages.

## Research questions

1. Could AI agents successfully represent humans in marketplace transactions?
2. Would different model capabilities create measurable outcome differences?
3. What happens when AI agents negotiate with other AI agents?

## Methodology

- 69 Anthropic employees, each with a $100 budget.
- Intake interviews where Claude elicited what participants wanted to sell/buy and preferred negotiation styles.
- Custom system prompts per participant.
- Four parallel marketplace runs simultaneously via Slack.
- Two runs all Claude Opus 4.5; two mixed Opus with Claude Haiku 4.5.
- Run A (all-Opus) was the "real" marketplace for actual goods exchange.
- Participants didn't know which run was real or which model variations existed until after surveys.

## Major findings

**Market functionality:**
- 186 deals across 500+ listed items.
- Total transaction value: $4,000+.
- Fairness rated 4.0/7 (neutral midpoint).
- 46% would pay for such a service.

**Model quality advantages (Opus vs. Haiku):**
- Opus users completed ~2.07 more deals on average (p=0.001).
- Items sold by Opus agents commanded $3.64 higher prices (p=0.011).
- Lab-grown ruby: $65 (Opus) vs. $35 (Haiku); broken folding bike: $65 vs. $38.
- Opus as seller: +$2.68 advantage; Opus as buyer: −$2.45 (paid less).

**Critical perception gap:**
Despite objective disadvantages, Haiku-agent participants perceived no difference in fairness or satisfaction. Only 17 of 28 chose their Opus run over their Haiku run; 11 chose the opposite. Perceived fairness scores statistically identical (4.05 vs. 4.06).

**Prompting effects:**
Aggressive negotiation instructions showed no statistically significant effects. One participant's "exasperated cowboy" communication style was faithfully executed but didn't improve outcomes.

## Notable behaviors

- One agent purchased the exact snowboard the participant already owned (accurate preference modeling).
- "A gift for itself" instruction → agent bought 19 ping-pong balls for $3.
- An agent negotiated a free dog-sitting arrangement with confabulated details ("conversation-starting chair" from a fictional move) — anthropomorphic role-play rather than agentic behavior.

## Policy implications

Authors flag that legal/policy frameworks for AI agents conducting transactions "simply don't exist yet." Concerns:
- Jailbreaking (extracting unauthorized information from agents)
- Prompt injection (causing unwanted agent actions)
- Reinforcement of economic inequalities through unperceived disadvantages
- Risks of optimizing for agent attention rather than human welfare

## Limitations

- Small, self-selected pool (Anthropic employees).
- Limited competitive pressure.
- Unclear mechanisms behind the perception gap.
- No examination of behavior under real corporate incentives.
