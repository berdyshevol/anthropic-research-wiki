---
url: https://www.anthropic.com/research/AI-fluency-index
title: "Anthropic Education Report: The AI Fluency Index"
published: 2026-02-23
fetched: 2026-05-10
category: Announcements
authors: Kristen Swanson, Drew Bent, Zoe Ludwig, Rick Dakan, Joe Feller
---

# Anthropic Education Report: The AI Fluency Index

## Basic Information
- **Title:** Anthropic Education Report: The AI Fluency Index
- **Publication Date:** February 23, 2026
- **Authors:** Kristen Swanson, Drew Bent, Zoe Ludwig, Rick Dakan, Joe Feller
- **Category:** Education/Research Report (Anthropic listed under Announcements)

## Abstract / TL;DR
This report measures how people develop skills to use AI effectively. Researchers tracked 9,830 Claude.ai conversations to identify behaviors representing strong human-AI collaboration, finding that iterative refinement correlates most strongly with effective AI use, while users creating artifacts show less critical evaluation despite greater upfront direction.

## Key Claims & Findings

Primary motivating question: "as AI becomes part of everyday life, are individuals developing the skills to use it well?"

### 1. Iteration & Refinement Effect
- 85.7% of conversations exhibited iteration and refinement.
- Conversations with iteration showed 2.67 additional fluency behaviors on average (roughly double the 1.33 for non-iterative conversations).
- Users iterating were 5.6x more likely to question reasoning.
- Users iterating were 4x more likely to identify missing context.

### 2. Artifact Creation Paradox
- 12.3% of conversations involved artifacts (code, documents, interactive tools).
- In artifact conversations, users were more directive upfront: +14.7pp (clarify goal), +14.5pp (specify format), +13.4pp (provide examples), +9.7pp (iterate).
- BUT users were less evaluative: -5.2pp (identify missing context), -3.7pp (check facts), -3.1pp (question reasoning).

### 3. Collaboration Style
- Most common fluency expression is "augmentative" — treating AI as thought partner rather than delegating entirely.
- Only 30% of conversations included explicit instructions about how the user wanted AI to interact.

## Methods & Setup

**Framework:** The 4D AI Fluency Framework (developed by Rick Dakan and Joseph Feller with Anthropic) defines 24 behaviors representing safe, effective human-AI collaboration. The study assessed 11 directly observable behaviors in Claude.ai conversations.

**Sample:** 9,830 conversations from Claude.ai users during January 20-26, 2026 (one week), filtered to multi-turn substantive exchanges. Privacy-preserving analysis tool used (Clio).

**Technical Approach:**
- 11 separate binary classifiers (Claude Sonnet 4 for behavioral classification, Claude Haiku 3.5 for language detection).
- Screener excluded greetings, single-word exchanges, test messages, pure chitchat.
- Manual review of 200 screened-out conversations validated approach.
- Tested for consistency across days of week and six languages (English, French, Spanish, Chinese, Japanese, German).

## Limitations Flagged
- Sample represents early adopters, likely not broader population.
- Single-week snapshot cannot capture seasonal/longitudinal effects.
- Limited to Claude.ai, doesn't capture other AI platforms.
- Only 11 of 24 framework behaviors are directly observable; 13 occur outside conversations.
- Binary presence/absence classification misses nuance and partial demonstrations.
- Users may demonstrate fluency mentally (e.g., fact-checking) without expressing it conversationally.
- Correlational findings — causation not established.

## Three Areas for User Improvement (Recommendations)
1. **Staying in the conversation:** Treat initial responses as starting points; ask follow-ups and push back.
2. **Questioning polished outputs:** Pause and ask about accuracy, completeness, reasoning even when outputs look finished.
3. **Setting collaboration terms:** Be explicit about expectations ("Push back if assumptions wrong," "Walk through reasoning," "Tell me uncertainties").

## Concepts, Products & Initiatives Named

**Anthropic Products/Platforms:**
- Claude.ai
- Claude Code
- Claude Sonnet 4, Claude Haiku 3.5
- Economic Index (related research)

**Frameworks & Tools:**
- 4D AI Fluency Framework
- Clio (privacy-preserving analysis tool)

**Related Research / Reports:**
- Previous Anthropic Education Reports on university students and educators
- "Recent study on coding skills"
- Recent Economic Index study

## Direct Links to Related Content
- Economic Index — https://www.anthropic.com/research/economic-index-primitives
- Economic Index January 2026 Report — https://www.anthropic.com/research/anthropic-economic-index-january-2026-report
- AI Assistance & Coding Skills Study — https://www.anthropic.com/research/AI-assistance-coding-skills
- 4D AI Fluency Framework — anthropic.skilljar.com/ai-fluency-framework-foundations
- Clio Privacy Tool — https://www.anthropic.com/research/clio
- Previous student use report — https://www.anthropic.com/news/anthropic-education-report-how-university-students-use-claude
- Previous educator use report — https://www.anthropic.com/news/anthropic-education-report-how-educators-use-claude

## Future Research Directions
- Cohort analyses comparing new vs. experienced users.
- Qualitative research assessing unobservable behaviors.
- Causal analysis (does iterative conversation cause better evaluation?).
- Claude Code analysis (preliminary consistency found but more research needed).
