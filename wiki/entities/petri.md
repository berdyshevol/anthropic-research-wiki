---
type: entity
title: Petri
slug: petri
created: 2026-05-10
updated: 2026-05-10
sources: [donating-open-source-petri, anthropic-institute-agenda]
tags: [tool, alignment, open-source, evaluations]
---

# Petri

Open-source alignment-testing toolbox originally built by Anthropic and donated to [Meridian Labs](meridian-labs.md) on 2026-05-07. Designed to assess large language models for problematic behaviors including deception, sycophancy, and responsiveness to harmful requests ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

## What we know

### Origin

- Originated in the [Anthropic Fellow Program](anthropic-fellow-program.md) ([donating-open-source-petri](../sources/donating-open-source-petri.md); program also named in [anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).
- Anthropic donated Petri to [Meridian Labs](meridian-labs.md) on 2026-05-07, framed as following the precedent of donating Model Context Protocol (MCP) to the Linux Foundation ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

### Architecture

Original (pre-3.0):

- **Auditor model** — simulates scenarios designed to elicit problematic target-model behavior.
- **Judge model** — scores transcripts of those interactions for misaligned behaviors.

Petri 3.0 (released alongside the donation):

- **Adaptability** — auditor and target models are now independent components, so custom targets can be substituted in ([donating-open-source-petri](../sources/donating-open-source-petri.md)).
- **Dish** add-on — deploys the target with authentic system prompts and production-level scaffolding to make the test environment less detectable as an evaluation ([donating-open-source-petri](../sources/donating-open-source-petri.md)).
- **Bloom integration** — pulls Bloom's automated behavioral evaluations into Petri for finer-grained behavioral analysis ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

### Adoption

- Used internally for every [Claude](claude.md) alignment assessment from Claude Sonnet 4.5 onward ([donating-open-source-petri](../sources/donating-open-source-petri.md)).
- The UK AI Security Institute (AISI) uses Petri as a "major part" of its methodology for assessing sabotage propensity in AI research contexts ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

## Sources

- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md)
- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md) (mentions the originating Anthropic Fellow Program)

## Related

- Organization: [Meridian Labs](meridian-labs.md)
- Project: [Anthropic Fellow Program](anthropic-fellow-program.md)
- Product: [Claude](claude.md)
- Concept: [Agentic misalignment](../concepts/agentic-misalignment.md) — among the failure modes Petri is used to detect.
- Topic: [Alignment](../topics/alignment.md)
