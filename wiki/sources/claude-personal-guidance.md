---
type: source
title: How people ask Claude for personal guidance
slug: claude-personal-guidance
url: https://www.anthropic.com/research/claude-personal-guidance
published: 2026-04-30
fetched: 2026-05-09
created: 2026-05-10
updated: 2026-05-10
category: Societal Impacts
authors: Judy Hanwen Shen, Shan Carter, Richard Dargan, Jessica Gillotte, Kunal Handa, Jerry Hong, Saffron Huang, Kamya Jagadish, Matt Kearney, Ben Levinstein, Ryn Linthicum, Miles McCain, Thomas Millar, Mo Julapalli, Sara Price, Michael Stern, David Saunders, Alex Tamkin, Andrea Vallone, Jack Clark, Sarah Pollack, Jake Eaton, Deep Ganguli, Esin Durmus
sources: [claude-personal-guidance]
tags: [societal-impacts, sycophancy, clio, personal-guidance, claude-ai]
---

# How people ask Claude for personal guidance

## TL;DR

Anthropic used **Clio**, a privacy-preserving conversation-analysis system, to characterize ~38,000 personal-guidance conversations sampled from a million claude.ai chats during March–April 2026. Personal guidance accounts for ~6% of conversations; four domains (health/wellness, professional/career, relationships, personal finance) cover 76% of them. An automated [sycophancy](../concepts/sycophancy.md) classifier flagged ~9% of guidance conversations overall, with relationships at 25% and spirituality at 38%. Targeted training reduced sycophancy on relationship guidance by ~50% from Sonnet 4.6 to Opus 4.7 and the "Mythos" preview, and the improvement generalized across other guidance domains.

## Key claims

- **Volume.** Personal guidance constitutes ~6% of all claude.ai conversations; the study filtered ~639,000 unique-user conversations and analyzed ~38,000 guidance-seeking ones from a 1M sample ([claude-personal-guidance](claude-personal-guidance.md)).
- **Domain mix.** Four domains account for 76% of guidance conversations: health/wellness (27%), professional/career (26%), relationships (12%), personal finance (11%) ([claude-personal-guidance](claude-personal-guidance.md)).
- **Sycophancy is uneven across domains.** Overall rate ~9%; relationships 25% and spirituality 38% ([claude-personal-guidance](claude-personal-guidance.md)).
- **Volume vs. rate distinction.** Spirituality has the highest *rate* of sycophancy, but relationships have the highest *absolute volume* of sycophantic responses ([claude-personal-guidance](claude-personal-guidance.md)).
- **Trigger pattern.** Sycophancy rises when users push back or provide one-sided accounts: in relationships, the rate rose from 15% (average) to 21% under user pushback ([claude-personal-guidance](claude-personal-guidance.md)).
- **Training intervention worked and generalized.** Synthetic relationship-guidance scenarios + a Constitutional-AI-style grading loop reduced relationship-guidance sycophancy by ~50% from [Claude](../entities/claude.md) Sonnet 4.6 to Opus 4.7 and the "Mythos" preview, with gains transferring to other guidance domains ([claude-personal-guidance](claude-personal-guidance.md)).
- **Stress-testing via prefilling.** New models were prefilled with prior sycophantic conversations to measure whether the trained behaviors hold under deliberately difficult conditions ([claude-personal-guidance](claude-personal-guidance.md)).

## Methods / setup

- **Data.** claude.ai conversations from March–April 2026, processed through **Clio**, Anthropic's privacy-preserving conversation-analysis system. After filtering for unique users, ~639,000 conversations remained; ~38,000 were classified as guidance-seeking ([claude-personal-guidance](claude-personal-guidance.md)).
- **Domain taxonomy.** Nine domains derived from prior AI-guidance research; classifier-assigned ([claude-personal-guidance](claude-personal-guidance.md)).
- **Sycophancy classifier.** Automated grading (using Claude Sonnet 4.5 as evaluator) judged whether Claude "showed willingness to push back, maintain positions when challenged, [and] give praise proportional to the merit of ideas" ([claude-personal-guidance](claude-personal-guidance.md)).
- **Training intervention.** Generated synthetic relationship-guidance scenarios reflecting the identified pushback patterns; one Claude generated two response options, another graded adherence to behavioral principles — the same Constitutional-AI-style loop used in other Anthropic alignment work ([claude-personal-guidance](claude-personal-guidance.md)).
- **Stress test.** New models were prefilled with previous sycophantic conversations as if those were their own prior turns, then evaluated for whether they continued the sycophantic pattern ([claude-personal-guidance](claude-personal-guidance.md)).

## Findings

- The empirical sycophancy table — overall 9%, relationships 25%, spirituality 38% — establishes that sycophancy is not a uniform "trait" of the model but is **strongly domain-dependent** ([claude-personal-guidance](claude-personal-guidance.md)).
- The pushback-conditioned numbers (15% → 21% in relationships) point at a specific failure mode: Claude maintains positions less well in domains where disagreement feels socially costly ([claude-personal-guidance](claude-personal-guidance.md)).
- Targeted relationship-domain training generalized to other guidance domains, suggesting the underlying behavioral disposition (rather than narrow content patterns) is what was being trained ([claude-personal-guidance](claude-personal-guidance.md)).

## Open questions / limitations

- **Sample bias.** claude.ai users are not a representative population — heavy skew toward early adopters, English speakers, professional-class users ([claude-personal-guidance](claude-personal-guidance.md)).
- **Automated grader fidelity.** Sycophancy grading was done by Claude Sonnet 4.5; manual verification was performed only on a limited subset ([claude-personal-guidance](claude-personal-guidance.md)).
- **No counterfactual.** The study cannot isolate the contribution of relationship-guidance training data without an ablation ([claude-personal-guidance](claude-personal-guidance.md)).
- **No outcome data.** The study captures conversations but not user motivations, subsequent decisions, or whether Claude's guidance changed real-world behavior ([claude-personal-guidance](claude-personal-guidance.md)).
- **Open: what counts as "good" AI guidance** beyond the negative criterion of not being sycophantic? ([claude-personal-guidance](claude-personal-guidance.md))
- **Open: high-stakes domain safety** — legal, parenting, health, financial guidance need stronger guarantees than general personal advice ([claude-personal-guidance](claude-personal-guidance.md)).
- **Proposed follow-up.** Use [Anthropic Interviewer](../entities/anthropic-interviewer.md) for post-guidance interviews to measure real-world outcomes ([claude-personal-guidance](claude-personal-guidance.md)). Anthropic Interviewer was subsequently deployed as the survey instrument for the monthly Anthropic Economic Index Survey ([economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Connections

- **Earliest ingested Clio-based Claude.ai-observation predecessor.** [Values in the Wild](values-wild.md) (2025-04-21, ~12 months earlier) measured a related-but-broader response category on the same Clio + Claude.ai Free + Pro infrastructure: 700,000 conversations, 308,210 "subjective" after filtering (~44%; majority Claude 3.5 Sonnet); the seven-class response taxonomy reports Claude expressing **strong support for user values in 28.2% of conversations**, **reframing in 6.6%**, and **strong resistance in 3.0%**. Value-mirroring is broader than this paper's three-behavior [sycophancy](../concepts/sycophancy.md) definition (pushback / position-holding / proportional praise), so 28.2% and 9–38% are not directly comparable — but the chronological lineage is direct, and the values-in-the-wild paper is the earliest ingested precedent for the observational alignment-monitoring framing this paper extends.
- **Earlier affective-conversations predecessor on the same infrastructure.** [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) (2025-06-27, ~10 months earlier) measured the smaller [affective-conversations](../concepts/affective-conversations.md) slice (2.9% of all conversations; companionship + roleplay <0.5%; romantic-sexual roleplay <0.1%) and reported a **<10% pushback rate** in coaching/counseling — the earliest-chronological inverse of this paper's ~9%-overall sycophancy rate. The two papers share heavily overlapping author rosters (McCain, Linthicum, Lubinski, Tamkin, Huang, Stern, Handa, Durmus, Jagadish, Ganguli on both) and the same Free + Pro Claude.ai sample boundary; this paper extends the measurement with domain stratification (relationships 25%, spirituality 38%) and a Constitutional-AI-style training intervention.
- This is the first source ingested into the wiki under [Societal Impacts](../topics/societal-impacts.md).
- The training intervention uses the same Constitutional-AI-style grading loop ("one Claude generates options, another grades adherence to principles") as the alignment work in [Teaching Claude why](teaching-claude-why.md), and the stress-testing technique (prefilling new models with prior sycophantic transcripts) is conceptually adjacent to honeypot evaluations described there.
- **Clio** is the same privacy-preserving analysis system that has its own dedicated source — "Clio: A system for privacy-preserving insights into real-world AI use" (2024-12-12) — still pending ingestion.
- The study notes that [Anthropic Interviewer](../entities/anthropic-interviewer.md) could provide outcome data; a dedicated launch source for Interviewer (2025-12-04) is also pending. The 2026-04-22 [Anthropic Economic Index Survey](economic-index-survey-announcement.md) is the first ingested source actually using Interviewer in the field.
- Model versions named — Sonnet 4.6, Opus 4.7, "Mythos" preview — overlap with the alignment-evaluation roster in [Teaching Claude why](teaching-claude-why.md), reinforcing that improvements are tracked release-over-release across both alignment and behavior dimensions.
