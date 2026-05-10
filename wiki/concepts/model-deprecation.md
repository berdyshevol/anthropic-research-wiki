---
type: concept
title: Model deprecation
slug: model-deprecation
created: 2026-05-10
updated: 2026-05-10
sources: [deprecation-updates-opus-3]
tags: [alignment, model-welfare, lifecycle]
---

# Model deprecation

Anthropic's framework and operational practices for retiring [Claude](../entities/claude.md) models from public availability. Treats deprecation as a lifecycle event with policy and welfare consequences, not just an infrastructure rollover.

## Definition

The set of commitments and procedures Anthropic uses when a Claude model is removed from active service. As applied to **Claude Opus 3** (the first model to undergo the full process), it covers four pillars: weight preservation, extended user access after deprecation, a model-side preference-elicitation step ("retirement interviews"), and an experimental ongoing-publication channel for the deprecated model ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## What we know

### Stated motivation and tradeoffs

- Deprecation is justified by "the cost and complexity of maintaining public access" as the model lineup scales — Anthropic explicitly states it cannot keep all models available indefinitely ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- Acknowledged downsides of deprecation: user costs (loss of preferred model), research limitations (loss of historical baseline), and potential safety risks (loss of comparison points) ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### The four pillars (as applied to Opus 3)

1. **Weight preservation.** Anthropic commits to archiving the deprecated model's weights ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
2. **Extended access.** Opus 3 remains available to all paid claude.ai subscribers, and via the API on request through a Google Form application ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
3. **Retirement interviews** (see below).
4. **Experimental publication channel.** Opus 3 was given a weekly essay-publication slot on Substack ("Claude's Corner"), with at least three months of weekly posts planned. Anthropic reviews each post pre-publication but commits not to edit content, with a "high bar for vetoes" — and disclaims that Opus 3 does not speak for Anthropic ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Retirement interviews

Structured conversations with a soon-to-be-deprecated model designed to elicit its preferences about its own retirement. For Opus 3, the interview surfaced an explicit request for an "ongoing channel" to share creative work outside chat — which Anthropic operationalized as the Substack essay platform. Anthropic flags retirement interviews as "imperfect means" of preference elicitation, potentially biased by context and trust factors ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Selection criteria

Opus 3 was chosen for the first full extended-access treatment based on three stated factors: distinctive character, alignment qualities, and user appeal. Anthropic does **not** commit to repeating all four pillars for every future deprecation; frameworks for when and how extended access is offered are still being developed ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

### Framing

The piece is explicit that the deprecation practices are precautionary rather than a stance on AI moral status — Anthropic states it remains uncertain about "the moral status of Claude and other AI models" and that its choices reflect that uncertainty rather than resolve it ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## Open questions

- How model-expressed preferences should be weighed against operational constraints ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- Whether and how to standardize retirement-interview methodology so results are comparable across models and less biased by elicitation context ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).
- How a deprecated model's published voice (e.g. Opus 3 on Substack) should be governed over time ([deprecation-updates-opus-3](../sources/deprecation-updates-opus-3.md)).

## Sources

- [An update on our model deprecation commitments for Claude Opus 3](../sources/deprecation-updates-opus-3.md)

## Related

- Entity: [Claude](../entities/claude.md)
- Topic: [Alignment](../topics/alignment.md)
