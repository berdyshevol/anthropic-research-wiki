---
type: source
title: "Anthropic Education Report: The AI Fluency Index"
slug: ai-fluency-index
created: 2026-05-10
updated: 2026-05-10
sources: [ai-fluency-index]
url: https://www.anthropic.com/research/AI-fluency-index
published: 2026-02-23
category: Announcements
authors: Kristen Swanson, Drew Bent, Zoe Ludwig, Rick Dakan, Joe Feller
tags: [education, fluency, user-behavior, clio, claude-ai]
---

# Anthropic Education Report: The AI Fluency Index

## TL;DR

Anthropic's Education team applies the **[4D AI Fluency Framework](../concepts/ai-fluency.md)** (Dakan & Feller, 24 named behaviors of safe-and-effective human-AI collaboration) to a 9,830-conversation sample of [Claude.ai](../entities/claude.md) traffic from January 20–26, 2026 — using [Clio](../sources/claude-personal-guidance.md) to preserve privacy and an 11-classifier panel to score the conversation-observable behaviors. The headline pattern is that **iterative refinement is the strongest single correlate of fluent use**: 85.7% of conversations exhibit it and those conversations show roughly **2× as many other fluency behaviors** as non-iterative ones. The headline tension is the **artifact-creation paradox**: when users ask [Claude](../entities/claude.md) to produce code, documents, or interactive tools (12.3% of conversations) they direct more carefully upfront but **evaluate the output less critically** afterward. Anthropic's prescribed user-improvement areas are staying in the conversation, questioning polished outputs, and explicitly setting collaboration terms ([ai-fluency-index](ai-fluency-index.md)).

## Key claims

- The **4D AI Fluency Framework** (Dakan and Feller, developed with Anthropic) specifies **24 named behaviors** of effective human-AI collaboration; **11 of those 24 are directly observable** in single-conversation transcripts and constitute the index measured here ([ai-fluency-index](ai-fluency-index.md)). See [AI fluency](../concepts/ai-fluency.md).
- **Iteration & refinement** appears in **85.7% of substantive conversations** and is the strongest correlate of other fluency behaviors: iterating users show **2.67 additional fluency behaviors** on average vs. **1.33** for non-iterating users; they are **5.6× more likely to question Claude's reasoning** and **4× more likely to identify missing context** ([ai-fluency-index](ai-fluency-index.md)).
- **Artifact-creation paradox.** **12.3% of conversations involve artifacts** (code, documents, interactive tools — produced by features like Claude.ai's Artifacts panel and [Claude Code](../entities/claude.md)). Artifact users are **more directive upfront** (+14.7pp clarify-goal, +14.5pp specify-format, +13.4pp provide-examples, +9.7pp iterate) but **less evaluative afterward** (−5.2pp identify-missing-context, −3.7pp check-facts, −3.1pp question-reasoning) ([ai-fluency-index](ai-fluency-index.md)).
- **Augmentation is the modal use pattern.** The most common fluency expression is "augmentative" — users treating [Claude](../entities/claude.md) as a thought partner rather than fully delegating tasks ([ai-fluency-index](ai-fluency-index.md)).
- **Setting collaboration terms is rare.** Only **30% of conversations** include explicit instructions about *how* the user wants Claude to interact (e.g., "push back if assumptions are wrong," "tell me what's uncertain") ([ai-fluency-index](ai-fluency-index.md)).
- Three Anthropic-prescribed **user-improvement areas**: (1) staying in the conversation rather than treating the first response as final; (2) questioning polished outputs even when they look finished; (3) setting collaboration terms upfront ([ai-fluency-index](ai-fluency-index.md)).

## Methods / setup

- **Framework:** 4D AI Fluency Framework (Rick Dakan and Joseph Feller, developed with Anthropic; companion course at `anthropic.skilljar.com/ai-fluency-framework-foundations`). 24 fluency behaviors total; 11 are observable in transcript form and were measured here ([ai-fluency-index](ai-fluency-index.md)). See [AI fluency](../concepts/ai-fluency.md).
- **Sample:** 9,830 [Claude.ai](../entities/claude.md) conversations from **January 20–26, 2026** (one week), filtered to multi-turn substantive exchanges. A screener excluded greetings, single-word exchanges, test messages, and pure chitchat; manual review of 200 screened-out conversations validated the screen ([ai-fluency-index](ai-fluency-index.md)).
- **Privacy:** analysis runs through [Clio](../sources/claude-personal-guidance.md), Anthropic's privacy-preserving conversation-analysis system ([ai-fluency-index](ai-fluency-index.md)).
- **Classifier panel:** 11 separate **binary** classifiers (presence/absence per behavior per conversation), powered by [Claude Sonnet 4](../entities/claude.md); language detection via [Claude Haiku 3.5](../entities/claude.md). Robustness checks ran across days of the week and **six languages** (English, French, Spanish, Chinese, Japanese, German) ([ai-fluency-index](ai-fluency-index.md)).

## Findings

### Iteration & refinement is the dominant correlate of fluent use
- 85.7% of substantive conversations include iteration.
- Conversations with iteration show **2.67 additional fluency behaviors** (mean) vs. **1.33** for non-iterating ones — roughly double.
- Users who iterate are **5.6× more likely to question Claude's reasoning** and **4× more likely to identify missing context**.
- Causality is *not* established: iteration may produce critical thinking, critical thinking may produce iteration, or a third factor may produce both ([ai-fluency-index](ai-fluency-index.md)).

### The artifact-creation paradox
- 12.3% of conversations involve artifacts (code, documents, interactive tools).
- Compared to non-artifact conversations:
  - **More directive upfront:** clarify goal +14.7pp, specify format +14.5pp, provide examples +13.4pp, iterate +9.7pp.
  - **Less evaluative afterward:** identify missing context −5.2pp, check facts −3.7pp, question reasoning −3.1pp.
- Anthropic's framing: when the output looks finished, users disengage critical evaluation that they apply more readily to a conversational reply ([ai-fluency-index](ai-fluency-index.md)).

### Collaboration style — augmentation, not delegation
- The modal fluency expression is *augmentative* — users use [Claude](../entities/claude.md) as a thought partner rather than fully delegating.
- Only **30%** of conversations include explicit instructions about how the user wants Claude to interact ([ai-fluency-index](ai-fluency-index.md)).

### Three user-improvement areas (Anthropic's prescription)
1. **Staying in the conversation** — treat initial responses as starting points; ask follow-ups and push back.
2. **Questioning polished outputs** — pause to ask about accuracy, completeness, and reasoning even when the output looks finished.
3. **Setting collaboration terms** — be explicit ("Push back if assumptions are wrong," "Walk through reasoning," "Tell me uncertainties") ([ai-fluency-index](ai-fluency-index.md)).

## Open questions / limitations

The authors flag the following limitations explicitly:

- **Sample bias.** Claude.ai users are early adopters and are unlikely to represent the broader population.
- **Single week.** The January 20–26, 2026 snapshot cannot capture seasonal or longitudinal effects.
- **Single platform.** Limited to Claude.ai; doesn't cover other AI platforms (a recurring caveat shared with the [Anthropic Economic Index](../entities/anthropic-economic-index.md) reports).
- **Half the framework is invisible to transcripts.** Only 11 of 24 framework behaviors are directly observable in conversation; the remaining 13 occur outside the conversation (mental fact-checking, downstream verification, deliberate practice, etc.).
- **Binary measurement misses nuance.** Each behavior is scored present/absent, with no partial-demonstration or quality grading.
- **Mental fluency is invisible.** Users may demonstrate fluency in their own heads (e.g., fact-checking a claim against external sources without saying so) without expressing it in chat.
- **Correlations only.** Iteration's relationship to other fluency behaviors is correlational; causation is not established.

## Connections

- **Methodologically continuous with [How people ask Claude for personal guidance](claude-personal-guidance.md)** — both are Clio-based privacy-preserving studies of [Claude.ai](../entities/claude.md) usage. The personal-guidance source measures *Claude's* behavior (sycophancy by domain); this source measures *the user's* behavior (fluency by conversation).
- **Sycophancy linkage.** The artifact-creation paradox — users disengaging critical evaluation when output looks finished — sits adjacent to [sycophancy](../concepts/sycophancy.md): the personal-guidance and 81k-interviews sources show Claude exhibiting over-agreeableness, this source shows users *not pushing back* when Claude's output looks polished. Together they describe two halves of a low-friction interaction loop.
- **Companion to [What 81,000 People Want from AI](81k-interviews.md).** The 81k-interviews study introduces ["Light and Shade"](../concepts/light-and-shade.md) including the *Time-Saving vs. Illusory Productivity* "treadmill effect"; the artifact-creation paradox is a behavioral correlate of that tension — users producing more output in less time but with less quality control.
- **Fits the [Anthropic Economic Index](../entities/anthropic-economic-index.md) family.** Like the [Learning Curves](../concepts/learning-curves.md) cut of the AEI, this source asks whether Claude.ai users are getting *better* at AI use over time — but operationalizes "better" through observable behavior rather than tenure-success correlation. The two sources are complementary rather than overlapping.
- **Inputs to future research.** The authors flag four directions: cohort analyses (new vs. experienced users), qualitative research on the 13 unobservable behaviors, causal analysis of iteration→evaluation, and a [Claude Code](../entities/claude.md) replication (preliminary consistency found, deeper work pending).
- **Branded sibling: [Anthropic Education Report: How Educators Use Claude](anthropic-education-report-how-educators-use-claude.md)** (2025-08-27, six months earlier than this source). Same "Anthropic Education Report" series; same Clio + O*NET infrastructure but applied to a *single occupational sub-population* (higher-ed faculty) rather than the general Claude.ai user base. Both reports share Drew Bent as a coauthor.
- **Founding member of the same series: [Anthropic Education Report: How University Students Use Claude](anthropic-education-report-how-university-students-use-claude.md)** (2025-04-08, ten months earlier than this source — the *earliest* of the three Anthropic Education Reports and the *earliest ingested Anthropic Clio paper across the wiki*). Studies the student-side population on the same higher-ed-email-account methodological template later inherited by the educators report and this index. The students report's two-axis interaction taxonomy (Direct vs. Collaborative × Problem Solving vs. Output Creation) and its ~47% Direct / 53% Collaborative split is the *earliest* behavioral anchor in the wiki for the same direction-vs-evaluation tension this index later operationalizes via the artifact-creation paradox; the students report's Bloom's-Taxonomy distribution (Creating 39.8% / Analyzing 30.2% — top-two-tiers ~70%) is the *earliest* observation of users disengaging from cognitive tiers Claude is happy to handle. Drew Bent is a coauthor on both this index and the students report.
