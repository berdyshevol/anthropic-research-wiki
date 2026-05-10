---
type: entity
title: Anthropic Interviewer
slug: anthropic-interviewer
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-interviewer, economic-index-survey-announcement, claude-personal-guidance, 81k-economics, 81k-interviews]
tags: [product, anthropic, survey-tool, interview-tool]
---

# Anthropic Interviewer

An Anthropic-built AI-powered interview tool, powered by [Claude](claude.md), that conducts detailed adaptive interviews automatically at scale via the Claude.ai interface. Used both as the survey instrument for the monthly [Anthropic Economic Index](anthropic-economic-index.md) Survey and as the qualitative-research instrument for large-scale studies of how users perceive AI.

## What we know

### Architecture and operation

- **Three-stage tool.** [Anthropic Interviewer](../sources/anthropic-interviewer.md) describes the operating model in its launch piece: (1) **Planning** — researchers create interview rubrics with system prompts; humans review and edit. (2) **Interviewing** — adaptive, real-time interviews lasting **10–15 minutes** delivered through the [Claude.ai](claude.md) interface. (3) **Analysis** — researchers collaborate with the tool to cluster transcripts, quantify topic prevalence, run sentiment and emotion-intensity analysis, and extract qualitative quotes ([anthropic-interviewer](../sources/anthropic-interviewer.md)).
- **Privacy regime.** Has its own "Supplemental Privacy Policy for Anthropic Interviewer" governing data processing for survey responses; de-identified responses eligible for inclusion in published findings only with user opt-in ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). The launch study released **all 1,250 interview transcripts publicly on Hugging Face** with participant consent — the first wiki-tracked Anthropic source making qualitative interview microdata public ([anthropic-interviewer](../sources/anthropic-interviewer.md)).
- **Participant satisfaction is high in the launch sample.** **97.6%** of N=1,250 respondents rated satisfaction 5+ on a 1–7 scale (49.6% gave the highest rating); **96.96%** felt the conversation captured their thoughts well; **99.12%** would recommend the format ([anthropic-interviewer](../sources/anthropic-interviewer.md)).

### Studies conducted via Anthropic Interviewer

- **Launch study (2025-12-04, N=1,250).** Three samples — general workforce N=1,000, creative professionals N=125, scientists N=125 — interviewed in 10–15 minute sessions. Top-line: 86% of professionals say AI saves time; 65% are satisfied; 69% mention social stigma; 48% considered transitioning toward AI-oversight roles. **97% of creatives report time savings; 100% mention wanting to remain in control of creative outputs (boundary "proved unstable in practice").** **91% of scientists want more AI assistance but 79% cite trust/reliability as the primary barrier.** Self-reported augmentation/automation split (65/35) diverged from observed Claude conversations (47/49) ([anthropic-interviewer](../sources/anthropic-interviewer.md)).
- **December 2024 ["What 81,000 People Want from AI"](../sources/81k-interviews.md) study.** Used Interviewer to conduct **80,508 interviews across 159 countries and 70 languages** in a one-week field window — described by Anthropic as "the largest and most multilingual qualitative study ever conducted." Standardized open-ended questions with adaptive follow-ups; downstream classification (vision category, concerns, job category, sentiment) by [Claude](claude.md)-powered classifiers ([81k-interviews](../sources/81k-interviews.md)).
- **Anthropic Economic Index Survey (recurring, monthly).** The Survey covers task reassignment, productivity gains, hiring/role shifts, future expectations, and desired economic transitions ([economic-index-survey-announcement](../sources/economic-index-survey-announcement.md)). The first published analysis using this instrument processed **80,508 December 2025 respondents** ([81k-economics](../sources/81k-economics.md)).
- **Proposed bridge from "what people ask" to "what people then do."** The authors of [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) propose Interviewer for post-guidance interviews to measure real-world outcomes — an explicit forward-pointer to use beyond the existing programs ([claude-personal-guidance](../sources/claude-personal-guidance.md)).

### Methodological position

- **Self-report vs observed-conversation gap is built into the tool's documented use.** The launch study explicitly contrasts **65% augmentative / 35% automative** (self-report in interviews) with **47% augmentation / 49% automation** (separately observed in Claude conversations), and treats this as a methodological caution about treating interview self-report alone ([anthropic-interviewer](../sources/anthropic-interviewer.md)). This pairs with the AEI literature's recurring subjective–objective gap (see [Labor market impacts of AI](../sources/labor-market-impacts.md)).
- **Predates the formal AEI Survey launch.** The 81k-interviews study (Dec 2024 fieldwork; published 2026-03-18) used Interviewer at very large scale **before** the [Anthropic Economic Index Survey](../sources/economic-index-survey-announcement.md) was formally announced (2026-04-22). The launch piece (Dec 2025, N=1,250) introduces the tool publicly. Sequence: launch piece (Dec 2025) → at-scale qualitative research (already used Dec 2024, published Mar 2026) → formal recurring AEI Survey (Apr 2026).

### Stated limitations

The launch study explicitly flags eight limitations that apply to Interviewer-based studies in general: selection bias from the recruitment frame; demand characteristics (participants know they're being interviewed by AI about AI); static snapshot only; emotional analysis from text alone; self-report vs objective gap; researcher interpretation; Western-skewed generalizability; and non-experimental design (no causal inference) ([anthropic-interviewer](../sources/anthropic-interviewer.md)).

## Sources

- [Introducing Anthropic Interviewer: What 1,250 professionals told us about working with AI](../sources/anthropic-interviewer.md) — launch study, 2025-12-04.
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
- Concept: [Sycophancy](../concepts/sycophancy.md)
