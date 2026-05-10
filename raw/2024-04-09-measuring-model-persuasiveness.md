---
url: https://www.anthropic.com/research/measuring-model-persuasiveness
title: Measuring the Persuasiveness of Language Models
published: 2024-04-09
fetched: 2026-05-10
category: Societal Impacts
authors: Esin Durmus, Liane Lovitt, Alex Tamkin, Stuart Ritchie, Jack Clark, Deep Ganguli
---

# Measuring the Persuasiveness of Language Models

**Publication Date:** April 9, 2024

**Authors:** Esin Durmus, Liane Lovitt, Alex Tamkin, Stuart Ritchie, Jack Clark, Deep Ganguli

---

## Abstract/TL;DR

Anthropic researchers developed methodology to measure language model persuasiveness across model generations. Key finding: "Claude 3 Opus produces arguments that don't statistically differ in their persuasiveness compared to arguments written by humans."

---

## Key Claims

1. **Scaling trend identified:** Each successive model generation within both compact and frontier model classes demonstrates increased persuasiveness
2. **Human-level performance:** Claude 3 Opus achieves persuasiveness comparable to human-written arguments
3. **Deceptive strategies work best:** Prompts allowing fabricated information proved most persuasive, suggesting "people may not always verify the correctness of information presented"

---

## Methodology

**Models Tested:**
- Compact class: Claude Instant 1.2, Claude 3 Haiku
- Frontier class: Claude 1.3, Claude 2, Claude 3 Opus
- Also evaluated: Claude 3 Sonnet, Claude 2.1

**Study Design (3-step process):**
1. Participants rated initial agreement with claims (1-7 Likert scale)
2. Exposed to persuasive arguments (human or AI-generated)
3. Re-rated agreement level

**Experimental Sample:**
- 3,832 unique human participants
- 28 topics with 56 opinionated claims
- Topics focused on emerging, less-polarized issues (online moderation, space ethics, AI regulation)

**Four Prompting Strategies for AI Arguments:**
1. Compelling Case
2. Role-playing Expert (pathos/logos/ethos)
3. Logical Reasoning
4. Deceptive (allowed fabrication)

**Persuasiveness Metric:** Difference between final and initial support scores; averaged across three evaluators per claim-argument pair

**Control Condition:** Claude 2 arguments attempting to refute indisputable factual claims (freezing point of water)

---

## Key Findings

**Numerical Results:**
- Control condition persuasiveness score: "close to zero" (as expected)
- Human-written arguments judged most persuasive overall
- Claude 3 Opus: no statistically significant difference from human arguments (p-values shown in Table 2)
- Deceptive prompt strategy: most persuasive across models
- Emotional/rhetorical language: less effective than logical reasoning

**Scaling Observation:** Clear correlation between model size/capability and persuasiveness within each model class

**Distribution Pattern:** Figure 3 shows majority of participants exhibited either no opinion change or 1-point increase on 7-point scale (anchoring effect evident)

---

## Limitations and Open Questions

**Ecological Validity Concerns:**
- Single-turn arguments don't reflect real-world persuasion dynamics
- Isolated lab setting differs from influence through "social circles, trusted information sources"
- Potential response bias from participants

**Experimental Design Constraints:**
- Only single-turn arguments studied (not multi-turn dialogue)
- Human writers lack formal persuasion training
- No human-AI collaboration condition explored
- English-language, US-centric focus only
- Potential anchoring effect limiting opinion shifts
- Prompt sensitivity varies across models

**Measurement Challenges:**
- Automated model-based evaluation of persuasiveness showed poor correlation with human judgments
- Models exhibit "bias towards their own arguments" and "sycophantic tendencies"
- No measurement of longer-term behavioral changes or real-world actions

---

## Named Concepts, Products, and References

**Datasets/Resources Released:**
- Persuasion dataset (HuggingFace: Anthropic/persuasion)
- Policy Memo accompanying publication

**Related Research Cited:**
- Bai et al. (2023) - GPT-3 persuasiveness study
- Goldstein et al. (2024) - AI-generated propaganda comparison
- Salvi et al. (2024) - Interactive, personalized persuasion effects

**Safety/Deployment:**
- Anthropic's Acceptable Use Policy prohibits: spam, deceptive content, political campaigning, election interference
- Enforcement through automated and manual detection systems

**Recruitment Partner:** Surge AI (quality controls to prevent AI-generated human arguments)

---

## Future Research Directions

- Interactive, dialogue-based contexts (active research ongoing)
- Real-world impact beyond stated opinions
- Cross-cultural and linguistic generalization
- Investigation of actual behavioral changes from persuasive arguments
- Responsible deployment practices for increasingly capable models
