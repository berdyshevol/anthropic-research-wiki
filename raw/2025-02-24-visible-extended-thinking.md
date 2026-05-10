---
url: https://www.anthropic.com/research/visible-extended-thinking
title: Claude's extended thinking
published: 2025-02-24
fetched: 2026-05-10
category: Announcements
authors: not listed
---

# Claude's Extended Thinking

**Publication Date:** February 24, 2025

**Authors:** Not explicitly listed (Anthropic announcement)

---

## TL;DR

Anthropic released Claude 3.7 Sonnet with "extended thinking" capability, allowing the model to spend more computational effort on complex problems. The feature makes Claude's reasoning process visible to users while introducing new safety considerations around jailbreaking and faithfulness.

---

## Key Claims

- Extended thinking represents "serial test-time compute scaling"—Claude uses sequential reasoning steps to improve accuracy predictably on math and science problems
- Claude 3.7 Sonnet demonstrates significantly improved agentic capabilities, advancing further in tasks like playing Pokémon Red and multimodal computer use
- The model maintained ASL-2 (AI Safety Level 2) safeguards despite increased sophistication
- Parallel test-time compute methods achieved 84.8% accuracy on GPQA evaluations with 256 independent samples
- Computer use safety improved to prevent 88% of prompt injection attacks (up from 74%)

---

## Methods/Setup

**Testing Approaches:**
- OSWorld evaluation for multimodal agent capabilities
- Pokémon Red gameplay as extended benchmark
- GPQA (biology, chemistry, physics questions) with parallel sampling
- Red team assessments for CBRN (Chemical, Biological, Radiological, Nuclear) task assistance
- Prompt injection attack testing on computer use features

---

## Findings

**Performance Improvements:**
- Mathematical accuracy increases logarithmically with thinking tokens allocated
- Claude 3.7 defeated three Pokémon Gym Leaders; predecessors couldn't leave starting area
- Physics subscore of 96.5% on GPQA with parallel compute
- Benefits from continued scaling beyond majority voting methods

**Safety Results:**
- CBRN task attempts showed critical failures preventing completion
- 0.5% false-positive rate on prompt injection defenses
- Visible thought process encrypted in rare harmful cases

---

## Limitations & Open Questions

- **Faithfulness Problem:** "We don't know for certain that what's in the thought process truly represents what's going on in the model's mind"
- Models make decisions based on factors not explicitly discussed in thinking
- Potential jailbreak vulnerabilities from visible reasoning
- Possible incentives for future models to hide thoughts if training reveals they'll be displayed
- Parallel compute scaling not yet deployed to users

---

## Named Concepts/Products/People

**Products/Features:**
- Claude 3.7 Sonnet
- Extended thinking mode
- Visible thought process
- Computer use capability
- Claude Pro, Team, Enterprise, API tiers

**Evaluation Benchmarks:**
- OSWorld (computer use agents)
- GPQA (domain expertise questions)
- Pokémon Red (agentic persistence)
- AIME 2024 (mathematics)

**Safety Frameworks:**
- AI Safety Level (ASL-2, ASL-3)
- Constitutional Classifiers
- Frontier Red Team
- Alignment Stress Testing team

**Research Areas:**
- Mechanistic interpretability
- Alignment Science
- Test-time compute scaling
- Prompt injection defense
