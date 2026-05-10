---
type: entity
title: Anthropic Interviewer
slug: anthropic-interviewer
created: 2026-05-10
updated: 2026-05-10
sources: [economic-index-survey-announcement, claude-personal-guidance, 81k-economics, 81k-interviews]
tags: [product, anthropic, survey-tool]
---

# Anthropic Interviewer

An Anthropic-built tool for conducting structured interviews and surveys with people, used as the data-collection instrument for at least one Anthropic Economic Research program **and** for large-scale qualitative studies of how users perceive AI.

## What we know

- **Used to administer the Anthropic Economic Index Survey** — a monthly first-hand labor-impact survey of randomly selected [Claude](claude.md) users. The Survey covers task reassignment, productivity gains, hiring/role shifts, future expectations, and desired economic transitions ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). The first published analysis using this instrument processed **80,508 December 2025 respondents** ([81k-economics](../sources/81k-economics.md)).
- **Used at largest scale for qualitative research about user visions and concerns.** The December 2024 ["What 81,000 People Want from AI"](../sources/81k-interviews.md) study used Interviewer to conduct **80,508 interviews across 159 countries and 70 languages** in a one-week field window — described by Anthropic as "the largest and most multilingual qualitative study ever conducted." The instrument asks standardized open-ended questions with adaptive follow-ups; downstream classification (vision category, concerns, job category, sentiment) is performed by [Claude](claude.md)-powered classifiers on the resulting transcripts ([81k-interviews](../sources/81k-interviews.md)).
- **Has its own privacy regime** — the source notes a "Supplemental Privacy Policy for Anthropic Interviewer" governing data processing for survey responses, with de-identified responses eligible for inclusion in published findings only with user opt-in ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)).
- **Proposed as the bridge from "what people ask" to "what people then do"** in the personal-guidance study: the authors of [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) propose Interviewer for post-guidance interviews to measure real-world outcomes ([claude-personal-guidance](../sources/claude-personal-guidance.md)).
- **Predates the formal AEI Survey launch.** The 81k-interviews study (Dec 2024 fieldwork; published 2026-03-18) shows Interviewer in operational use over a year before the [Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) was formally announced (2026-04-22). The Interviewer-based qualitative work appears to have been the methodological precursor that the AEI Survey program later operationalized into a recurring quantitative instrument.

> Background (not from sources): A dedicated launch source for Anthropic Interviewer (2025-12-04, "Introducing Anthropic Interviewer: What 1,250 professionals told us about working with AI") appears in `tasks.md` and is pending ingest; this entity page should be re-grounded once that source is ingested.

## Sources

- [Announcing the Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md)
- [What 81,000 people told us about the economics of AI](../sources/81k-economics.md)
- [What 81,000 People Want from AI](../sources/81k-interviews.md)
- [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md)

## Related

- Entity: [Anthropic Economic Index](anthropic-economic-index.md)
- Entity: [Claude](claude.md)
- Topic: [Economic Research](../topics/economic-research.md)
- Topic: [Societal Impacts](../topics/societal-impacts.md)
- Concept: [Light and Shade](../concepts/light-and-shade.md)
- Concept: [Cognitive atrophy](../concepts/cognitive-atrophy.md)
