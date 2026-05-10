---
type: entity
title: Anthropic Economic Index
slug: anthropic-economic-index
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-survey-announcement, anthropic-institute-agenda, 81k-economics]
tags: [program, economic-research, anthropic]
---

# Anthropic Economic Index

A recurring measurement program (abbreviated **AEI**) run by Anthropic's Economic Research team that aims to track AI's effects on work and the economy. As of 2026-05, the AEI is the flagship measurement initiative inside [The Anthropic Institute](the-anthropic-institute.md)'s **Economic Diffusion** pillar ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## What we know

### Components

- **Anthropic Economic Index Survey.** A monthly first-hand survey of randomly selected [Claude](claude.md) users (accounts ≥ two weeks old), recruited via banners on [claude.ai](claude.md), the Cowork desktop app, and email; administered via [Anthropic Interviewer](anthropic-interviewer.md). Question domains: current work changes and task reassignment, observed productivity gains, hiring/role shifts, future expectations, desired economic transitions ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). Launched 2026-04-22.

> Background (not from sources): Earlier AEI reports going back to February 2025 (still in `tasks.md`, not yet ingested) appear to rely on conversation-derived measurements rather than a structured survey. The April 2026 announcement is the first ingested source describing AEI methodology.

### Published findings

- **First survey-based analysis: 80,508 respondents (Dec 2025).** [What 81,000 people told us about the economics of AI](../sources/81k-economics.md) reports mean self-rated productivity of 5.1/7 with only 3% reporting negative or neutral effects, alongside ~20% of respondents expressing displacement concern. Concern correlates with [observed exposure](../concepts/observed-exposure.md) (% of job tasks using Claude): each +10pp in exposure → +1.3pp in perceived job threat; the relationship between speedup and perceived threat is U-shaped ([81k-economics](../sources/81k-economics.md)).

### Stated rationale

- Traditional metrics like employment rates and wage trends "track what has already happened, often with meaningful delay" and are insufficient for forecasting an ongoing AI transition; first-hand accounts can "surface change before it shows up in aggregate labor market data" ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).
- Monthly cadence with rotating samples is meant to track how worker views shift as AI capabilities evolve ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).
- The [81k-economics](../sources/81k-economics.md) analysis operationalizes this rationale: the 20% displacement-concern share would not be visible in aggregate employment-rate or wage-trend data and is described by the authors as "a strong signal in itself" given voluntary, personal-account-only sampling ([81k-economics](../sources/81k-economics.md)).

### Institutional placement

- Named in [The Anthropic Institute](the-anthropic-institute.md)'s published agenda as the headline tool for the Economic Diffusion pillar ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## Sources

- [Announcing the Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md)
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md)
- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md)

## Related

- Topic: [Economic Research](../topics/economic-research.md)
- Topic: [Policy](../topics/policy.md)
- Concept: [Observed exposure](../concepts/observed-exposure.md)
- Entity: [The Anthropic Institute](the-anthropic-institute.md)
- Entity: [Anthropic Interviewer](anthropic-interviewer.md)
- Entity: [Claude](claude.md)
