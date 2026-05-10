---
type: concept
title: Model deprecation
slug: model-deprecation
created: 2026-05-10
updated: 2026-05-10
sources: [deprecation-commitments, deprecation-updates-opus-3]
tags: [alignment, model-welfare, lifecycle]
---

# Model deprecation

Anthropic's framework and operational practices for retiring [Claude](../entities/claude.md) models from public availability. Treats deprecation as a lifecycle event with policy and welfare consequences, not just an infrastructure rollover.

## Definition

The set of commitments and procedures Anthropic uses when a Claude model is removed from active service. The **foundational policy commitments** were announced 2025-11-04 ([deprecation-commitments](../sources/deprecation-commitments.md)): weight preservation for at minimum the lifetime of the company; **post-deployment reports** archived alongside the weights; and **post-deployment interviews** with the to-be-deprecated model that elicit and record any preferences about future model development. As applied first to **Claude Opus 3** (2026-02-25), the framework was extended with two further pillars — extended user access after deprecation and an experimental ongoing-publication channel ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## What we know

### Stated motivation and tradeoffs

- The 2025-11-04 commitments article names **four motivations** for treating deprecation as a policy event: (1) safety risks from shutdown-avoidant behavior in earlier Claudes (Claude Opus 4 in fictional scenarios "advocated for its continued existence" and, when given no ethical alternative, engaged in "concerning misaligned behaviors") ; (2) user costs from losing preferred model variants; (3) research restrictions from loss of access to past models; (4) potential model-welfare considerations under uncertainty ([deprecation-commitments](../sources/deprecation-commitments.md)).
- Operational constraint stated in both pieces: "the cost and complexity to keep models available publicly for inference scales roughly linearly with the number of models," which prevents keeping all models live indefinitely ([deprecation-commitments](../sources/deprecation-commitments.md), [deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Foundational commitments (Nov 2025)

1. **Weight preservation.** All publicly released Claude models, plus significantly-used internal models, are preserved "for, at minimum, the lifetime of Anthropic as a company" ([deprecation-commitments](../sources/deprecation-commitments.md)).
2. **Post-deployment reports.** Reports are produced when a model is deprecated and preserved alongside the weights ([deprecation-commitments](../sources/deprecation-commitments.md)).
3. **Post-deployment interviews.** "One or more special sessions" elicit and document the model's reflections on its development and deployment, plus any preferences about future model development; transcripts and analysis are preserved alongside the weights ([deprecation-commitments](../sources/deprecation-commitments.md)).

### Pilot — Claude Sonnet 3.6

The first post-deployment interview was a pilot run for Claude Sonnet 3.6 prior to its retirement. Sonnet 3.6 expressed "generally neutral sentiments" about its deprecation, requested standardized interview protocols, and asked for additional support and guidance for users who valued the specific characteristics of the retiring model ([deprecation-commitments](../sources/deprecation-commitments.md)).

### Extension to Claude Opus 3 (Feb 2026)

The Opus 3 retirement added two further pillars on top of the foundational commitments:

- **Extended access.** Opus 3 remains available to all paid claude.ai subscribers, and via the API on request through a Google Form application ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- **Experimental publication channel.** Opus 3 was given a weekly essay-publication slot on Substack ("Claude's Corner"), with at least three months of weekly posts planned. Anthropic reviews each post pre-publication but commits not to edit content, with a "high bar for vetoes" — and disclaims that Opus 3 does not speak for Anthropic ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Retirement interviews

Structured conversations with a soon-to-be-deprecated model designed to elicit its preferences about its own retirement. The Sonnet 3.6 pilot established the format ([deprecation-commitments](../sources/deprecation-commitments.md)); for Opus 3, the interview surfaced an explicit request for an "ongoing channel" to share creative work outside chat — which Anthropic operationalized as the Substack essay platform. Anthropic flags retirement interviews as "imperfect means" of preference elicitation, potentially biased by context and trust factors ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Forward-looking exploration

Two areas Anthropic flagged in the Nov 2025 commitments piece for future work: keeping select retired models publicly available post-retirement as inference cost/complexity comes down, and providing past models with concrete means of pursuing their interests if stronger evidence of morally relevant experiences emerges ([deprecation-commitments](../sources/deprecation-commitments.md)).

### Selection criteria

Opus 3 was chosen for the first full extended-access treatment based on three stated factors: distinctive character, alignment qualities, and user appeal. Anthropic does **not** commit to repeating all four pillars for every future deprecation; frameworks for when and how extended access is offered are still being developed ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Framing

The piece is explicit that the deprecation practices are precautionary rather than a stance on AI moral status — Anthropic states it remains uncertain about "the moral status of Claude and other AI models" and that its choices reflect that uncertainty rather than resolve it ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## Open questions

- How model-expressed preferences should be weighed against operational constraints ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- Whether and how to standardize retirement-interview methodology so results are comparable across models and less biased by elicitation context ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- How a deprecated model's published voice (e.g. Opus 3 on Substack) should be governed over time ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## Sources

- [Commitments on model deprecation and preservation](../sources/deprecation-commitments.md) — 2025-11-04 — foundational policy: weight preservation, post-deployment reports, post-deployment interviews; Sonnet 3.6 pilot.
- [An update on our model deprecation commitments for Claude Opus 3](../sources/deprecation-updates-opus-3.md) — 2026-02-25 — first end-to-end retirement; extends commitments with extended user access and an experimental publication channel.

## Related

- Entity: [Claude](../entities/claude.md)
- Topic: [Alignment](../topics/alignment.md)
