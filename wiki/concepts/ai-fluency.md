---
type: concept
title: AI fluency (4D Framework)
slug: ai-fluency
created: 2026-05-10
updated: 2026-05-10
sources: [ai-fluency-index, ai-assistance-coding-skills]
tags: [education, user-behavior, framework]
---

# AI fluency (4D Framework)

A 24-behavior framework for **safe and effective human-AI collaboration**, developed by Rick Dakan and Joseph Feller with Anthropic and operationalized by the [Anthropic Education Report: The AI Fluency Index](../sources/ai-fluency-index.md). Companion course at `anthropic.skilljar.com/ai-fluency-framework-foundations` ([ai-fluency-index](../sources/ai-fluency-index.md)).

## What we know

### Definition
- A **24-behavior catalog** of conversational and procedural practices that distinguish skilled human-AI collaborators from unskilled ones; **11 behaviors are directly observable in single-conversation transcripts**, the other **13 occur outside the conversation** (mental fact-checking, downstream verification, deliberate practice, etc.) ([ai-fluency-index](../sources/ai-fluency-index.md)).
- The framework is the *measurement instrument* of the AI Fluency Index, not the index itself; the index is the conversation-level score over the 11 observable behaviors ([ai-fluency-index](../sources/ai-fluency-index.md)).

### What the index measures (the 11 observable behaviors include, by category)
- **Direction-setting behaviors** — clarify goal, specify format, provide examples, iterate.
- **Evaluation behaviors** — identify missing context, check facts, question reasoning.
- **Collaboration-framing behaviors** — explicit instructions about how the user wants [Claude](../entities/claude.md) to interact (e.g., "push back if assumptions are wrong," "tell me what's uncertain") ([ai-fluency-index](../sources/ai-fluency-index.md)).

### Empirical patterns from the first measurement
- **Iteration & refinement is the dominant correlate of fluent use.** 85.7% of substantive Claude.ai conversations exhibit it; iterating users average 2.67 other fluency behaviors vs. 1.33 for non-iterators (roughly 2×); they are 5.6× more likely to question reasoning and 4× more likely to identify missing context ([ai-fluency-index](../sources/ai-fluency-index.md)).
- **Augmentation is the modal stance.** Users treat Claude as a thought partner rather than fully delegating tasks ([ai-fluency-index](../sources/ai-fluency-index.md)).
- **Setting collaboration terms is rare.** Only 30% of conversations include explicit instructions about *how* the user wants Claude to interact ([ai-fluency-index](../sources/ai-fluency-index.md)).
- **Artifact-creation paradox.** When users ask Claude to produce code, documents, or interactive tools (12.3% of conversations), they direct *more* carefully upfront (+14.7pp clarify-goal, +14.5pp specify-format, +13.4pp provide-examples, +9.7pp iterate) but evaluate *less* afterward (−5.2pp identify-missing-context, −3.7pp check-facts, −3.1pp question-reasoning) — disengaging critical evaluation when output looks finished ([ai-fluency-index](../sources/ai-fluency-index.md)).

### Anthropic's prescribed user-improvement areas
1. **Staying in the conversation** — treat initial responses as starting points; ask follow-ups and push back.
2. **Questioning polished outputs** — pause to ask about accuracy, completeness, and reasoning even when output looks finished.
3. **Setting collaboration terms** — be explicit upfront about expectations ([ai-fluency-index](../sources/ai-fluency-index.md)).

## Limitations of the index as a measurement instrument
- Sample is Claude.ai early adopters, not the broader population.
- Single-week January 20–26, 2026 snapshot — no seasonal or longitudinal coverage.
- Single platform (Claude.ai) — does not capture other AI platforms.
- Only 11 of the 24 framework behaviors are observable in transcripts.
- Binary present/absent scoring with no partial-demonstration grading.
- Users may demonstrate fluency mentally without expressing it in chat ([ai-fluency-index](../sources/ai-fluency-index.md)).

## Experimental complement: behaviors → learning outcomes

The Fluency Index measures *behaviors* in deployed Claude.ai conversations (in-the-wild Clio scoring). [How AI assistance impacts the formation of coding skills](../sources/ai-assistance-coding-skills.md) (RCT, n=52) measures the *learning outcome* downstream of similar behaviors, in a controlled setting. The two converge directionally despite different methods:

- The high-scoring interaction patterns in the RCT — **Hybrid code-explanation** (n=3), **Conceptual inquiry** (n=7), **Generation-then-comprehension** (n=2) — exemplify 4D Framework behaviors *iterate*, *check facts*, *question reasoning*, and *identify missing context*. These clusters averaged ≥65% on a post-task comprehension quiz ([ai-assistance-coding-skills](../sources/ai-assistance-coding-skills.md)).
- The low-scoring interaction patterns — **AI delegation** (n=4), **Progressive AI reliance** (n=4), **Iterative AI debugging** (n=4) — describe behavior consistent with the [AI Fluency Index](../sources/ai-fluency-index.md)'s *artifact-creation paradox*: users disengage critical evaluation when output looks finished. These clusters averaged <40% on the quiz ([ai-assistance-coding-skills](../sources/ai-assistance-coding-skills.md)).
- The RCT therefore provides the first experimental evidence consistent with the Index's theory of why iteration and evaluation matter: not just because they correlate with sophisticated *use*, but because their absence is associated with measurably worse *learning* of the underlying skill ([ai-assistance-coding-skills](../sources/ai-assistance-coding-skills.md)).

## Sources

- [Anthropic Education Report: The AI Fluency Index](../sources/ai-fluency-index.md) — 2026-02-23 — defines the 11 observable behaviors, applies the index to 9,830 Claude.ai conversations, identifies the iteration-as-dominant-correlate finding and the artifact-creation paradox.
- [How AI assistance impacts the formation of coding skills](../sources/ai-assistance-coding-skills.md) — 2026-01-29 — RCT linking interaction style (delegation vs. comprehension-building) to short-term learning outcomes; high-scoring clusters mirror 4D Framework behaviors.

## Related

- Concept: [Sycophancy](sycophancy.md) — the artifact-creation paradox describes a *user-side* failure to push back on polished output; sycophancy describes the *model-side* failure to push back on the user. Two halves of a low-friction interaction loop.
- Concept: [Cognitive atrophy](cognitive-atrophy.md) — independently named user concern (16.3% of 81k-interviews respondents) about skill loss from prolonged AI delegation; the artifact-creation paradox is a behavioral pattern that could plausibly contribute. Earliest wiki-tracked behavioral anchor for the same delegation-degrades-skill pathway is the founding [Anthropic Education Report: How University Students Use Claude](../sources/anthropic-education-report-how-university-students-use-claude.md) (2025-04-08), which observes Bloom's Taxonomy on Claude's role distributing as Creating 39.8% / Analyzing 30.2% (top-two tiers ~70%) on student conversations.
- Concept: [Learning curves](learning-curves.md) — companion AEI cut measuring user *skill development* via tenure-success correlation; AI fluency measures the same construct via behavioral catalog.
- Concept: [Light and Shade](light-and-shade.md) — the artifact-creation paradox is a behavioral correlate of the *Time-Saving vs. Illusory Productivity* "treadmill effect" in the Light-and-Shade framework.
- Entity: [Claude](../entities/claude.md)
- Topic: [Societal Impacts](../topics/societal-impacts.md)
