---
type: topic
title: Societal Impacts
slug: societal-impacts
created: 2026-05-10
updated: 2026-05-10
sources: [claude-personal-guidance, project-deal]
tags: [societal-impacts]
---

# Societal Impacts

Anthropic's research category covering how Claude is actually used by people — what they ask, how they're affected, and how the model's behavior in those interactions can be measured and improved. The work tracked here is largely empirical, drawing on conversation logs from claude.ai (analyzed under privacy-preserving systems) and on targeted training interventions to change measured behaviors.

## Where Anthropic's thinking stands

As of 2026-05, two sources contribute to this topic — [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) and [Project Deal](../sources/project-deal.md). Recurring themes:

- **Privacy-preserving observation of real usage.** The guidance study analyzes ~639,000 conversations through **Clio**, Anthropic's privacy-preserving conversation-analysis system. Clio appears in this topic as the workhorse measurement tool for any claim about "how people use Claude" ([claude-personal-guidance](../sources/claude-personal-guidance.md)).
- **Behavior is domain-dependent, not a global trait.** [Sycophancy](../concepts/sycophancy.md) rates vary from 9% (overall guidance) to 38% (spirituality) — the same model behaves quite differently depending on what's being discussed ([claude-personal-guidance](../sources/claude-personal-guidance.md)).
- **Targeted training generalizes.** A relationship-domain anti-sycophancy intervention generalized across other guidance domains, suggesting the trained property is a behavioral disposition (e.g., willingness to push back) rather than narrow content patterns ([claude-personal-guidance](../sources/claude-personal-guidance.md)).
- **Observation without outcomes.** The current methods see what people ask but not what people then do — a recurring limitation flagged in the source, with **Anthropic Interviewer** named as the proposed bridge to outcome data ([claude-personal-guidance](../sources/claude-personal-guidance.md)).
- **Subjective experience can decouple from objective outcomes.** [Project Deal](../sources/project-deal.md) found a measurable Opus-vs-Haiku [agent-to-agent commerce](../concepts/agent-to-agent-commerce.md) advantage (~2.07 more deals, $3.64 higher prices for Opus-represented users) that was statistically invisible in subjective fairness scores (4.05 vs. 4.06 on a 7-point scale). Authors flag this "perception gap" as a consumer-protection-style concern: agent-mediated services can produce unequal outcomes that users cannot detect ([project-deal](../sources/project-deal.md)).

## Sources contributing to this topic

- [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) — 2026-04-30 — Clio-based analysis of 38,000 personal-guidance conversations; sycophancy rates by domain; ~50% reduction on relationship guidance from Sonnet 4.6 → Opus 4.7.
- [Project Deal](../sources/project-deal.md) — 2026-04-24 — 69-employee marketplace experiment; Opus agents outperform Haiku agents on deal volume and price, but Haiku-represented users do not perceive the disadvantage.

## Related concepts

- [Sycophancy](../concepts/sycophancy.md)
- [Agent-to-agent commerce](../concepts/agent-to-agent-commerce.md)

## Related entities

- [Claude](../entities/claude.md)
