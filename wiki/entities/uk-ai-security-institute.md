---
type: entity
title: UK AI Security Institute
slug: uk-ai-security-institute
created: 2026-05-10
updated: 2026-05-10
sources: [donating-open-source-petri, small-samples-poison, petri-open-source-auditing]
tags: [organization, government, ai-safety, evaluations]
---

# UK AI Security Institute

UK government body (commonly abbreviated **UK AISI**) focused on AI safety evaluation and research. Appears in the wiki as an external collaborator with [Anthropic](claude.md) on alignment-relevant work.

## What we know

### As an external user of Anthropic alignment tooling

UK AISI uses [Petri](petri.md) — Anthropic's open-source alignment-auditing toolbox — as a "major part" of its methodology for assessing **sabotage propensity** in AI research contexts. This is the only third-party institutional adopter of Petri specifically named in the [Petri donation announcement](../sources/donating-open-source-petri.md) ([donating-open-source-petri](../sources/donating-open-source-petri.md)). The relationship was already in place at Petri's **public launch** on 2025-10-06: the launch paper names UK AISI's testing of Claude Sonnet 4.5 as one of the four publicly-named uses of Petri (alongside the Claude 4 System Card, the Claude Sonnet 4.5 System Card, and head-to-head OpenAI–Anthropic comparisons) ([petri-open-source-auditing](../sources/petri-open-source-auditing.md)).

### As a research collaborator

UK AISI co-authored [A small number of samples can poison LLMs of any size](../sources/small-samples-poison.md) (2025-10-09) with Anthropic, the Alan Turing Institute, the University of Oxford (OATML), and ETH Zurich. The paper establishes that **as few as 250 malicious documents** suffice to install a denial-of-service backdoor across LLMs ranging from 600M to 13B parameters — i.e., the [data-poisoning](../concepts/data-poisoning.md) attack budget is near-constant in absolute count, not proportional to training-data size ([small-samples-poison](../sources/small-samples-poison.md)).

Authors on the UK AISI side / collaborators include Alexandra Souly, Ed Chapman, Xander Davies, Burak Hasircioglu, Ezzeldin Shereen, Vasilios Mavroudis, Chris Hicks, and Robert Kirk; the Anthropic side includes Javier Rando, Erik Jones, and Nicholas Carlini ([small-samples-poison](../sources/small-samples-poison.md)).

### Pattern across the two ingested mentions

In both ingested cases, UK AISI sits **adjacent to** Anthropic's safety-research stack rather than inside it: external integrator of Petri as an evaluation platform, and external co-author on adversarial-robustness research. This is the institutional shape of UK AISI in this wiki — a peer evaluation/research body whose work shares methodological ground with Anthropic's alignment program.

## Sources

- [Petri: An open-source auditing tool to accelerate AI safety research](../sources/petri-open-source-auditing.md) — UK AISI named at Petri's launch as one of the four publicly-named uses (testing Claude Sonnet 4.5).
- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md) — UK AISI as the named external integrator of Petri for sabotage-propensity assessment.
- [A small number of samples can poison LLMs of any size](../sources/small-samples-poison.md) — UK AISI as co-author on the data-poisoning result.

## Related

- Topic: [Alignment](../topics/alignment.md)
- Concept: [Data poisoning](../concepts/data-poisoning.md) — research area the small-samples-poison co-authorship contributes to.
- Tool: [Petri](petri.md) — Anthropic alignment toolbox UK AISI uses for sabotage-propensity assessment.
- Entity: [Meridian Labs](meridian-labs.md) — current open-source steward of Petri (post-donation 2026-05-07).
