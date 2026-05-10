---
type: source
title: "Announcing the Anthropic Economic Index Survey"
slug: economic-index-survey-announcement
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/economic-index-survey-announcement
published: 2026-04-22
category: Economic Research
authors: Anthropic Economic Research team
sources: [economic-index-survey-announcement]
tags: [economic-research, survey, anthropic-economic-index, anthropic-interviewer]
---

# Announcing the Anthropic Economic Index Survey

## TL;DR

Anthropic's Economic Research team launched the **Anthropic Economic Index Survey**, a monthly first-hand survey administered to randomly selected [Claude](../entities/claude.md) users via [Anthropic Interviewer](../entities/anthropic-interviewer.md). The premise is that traditional labor-market metrics (employment rates, wage trends) "track what has already happened, often with meaningful delay" and so are too slow to map an ongoing AI transition; structured first-hand accounts can "surface change before it shows up in aggregate labor market data" ([economic-index-survey-announcement](economic-index-survey-announcement.md)). The survey is part of the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program.

## Key claims

- **AI's economic effects involve "substantial uncertainty"** in both magnitude and timeline ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Lagging quantitative indicators are insufficient** for forecasting an ongoing transition; first-hand accounts can surface change earlier ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Monthly data collection** is intended to track how worker views shift as AI capabilities evolve, not just to take a one-shot snapshot ([economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Methods / setup

- **Sampling frame.** Randomly selected Claude users whose accounts are at least two weeks old ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Recruitment channels.** Banners on [claude.ai](../entities/claude.md), the **Cowork** desktop app, and email invitations ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Instrument.** The survey is administered via [Anthropic Interviewer](../entities/anthropic-interviewer.md) ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Question domains** ([economic-index-survey-announcement](economic-index-survey-announcement.md)):
  - Current work changes and task reassignment
  - Observed productivity gains
  - Hiring and role shifts
  - Future expectations
  - Desired economic transitions
- **Cadence.** Monthly with rotating samples to capture diverse perspectives ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Data handling.** Responses are used for economic research publication, model improvement, and service development. Processing follows the Supplemental Privacy Policy for Anthropic Interviewer; de-identified responses may appear in published findings with user opt-in ([economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Findings

This article is a methodology and launch announcement; it reports no empirical findings of its own. It points forward to a companion report analyzing 81,000 open-ended responses collected in December 2025 ([economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Open questions / limitations

- The article does not specify response rates, expected sample sizes per month, or how rotating samples will be balanced across user cohorts.
- It does not specify how the [Anthropic Economic Index](../entities/anthropic-economic-index.md) will integrate the new monthly survey signal with existing conversation-derived measurements.
- "Substantial uncertainty" about magnitude and timeline of AI's labor-market effects is asserted but not quantified ([economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Connections

- The survey is the methodological instrument for the **Economic Diffusion** pillar of [The Anthropic Institute](../entities/the-anthropic-institute.md)'s research agenda; that agenda explicitly named the "Anthropic Economic Index Survey" as Economic Diffusion's headline tool ([anthropic-institute-agenda](anthropic-institute-agenda.md)).
- It is part of the broader [Anthropic Economic Index](../entities/anthropic-economic-index.md) program (existing AEI reports cover claude.ai conversation analysis; this source adds a first-hand survey channel). The first ingested example of the conversation-derived stream is the [How Australia Uses Claude](how-australia-uses-claude.md) country brief (2026-03-31), which introduces the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md) — together with the AEI Survey, the two streams cover the same population through different measurement properties.
- [Anthropic Interviewer](../entities/anthropic-interviewer.md) is the survey-administration tool. The earlier [How people ask Claude for personal guidance](claude-personal-guidance.md) source had already proposed Interviewer as the bridge from "what people ask" to "what people then do" — this announcement deploys it on labor-market questions ([claude-personal-guidance](claude-personal-guidance.md)).
- A companion analysis of 81,000 December 2025 open-ended responses — [What 81,000 people told us about the economics of AI](81k-economics.md) — is published the same day; it operationalizes the survey's stated rationale by surfacing a ~20% displacement-concern share that would not appear in aggregate labor-market data ([81k-economics](81k-economics.md)).
