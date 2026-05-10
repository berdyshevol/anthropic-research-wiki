---
url: https://www.anthropic.com/research/evaluating-ai-systems
title: Challenges in Evaluating AI Systems
published: 2023-10-04
fetched: 2026-05-10
category: Policy
authors: Deep Ganguli, Nicholas Schiefer, Marina Favaro, Jack Clark
---

# Challenges in Evaluating AI Systems

**Publication Date:** October 4, 2023

**Authors:** Deep Ganguli, Nicholas Schiefer, Marina Favaro, Jack Clark

---

## Abstract/Overview

Anthropic examines difficulties in developing robust AI evaluations, arguing that meaningful assessment of AI systems is foundational to effective governance, yet remains technically and methodologically challenging.

---

## Key Claims & Findings

**Main Thesis:**
"Robust evaluations are extremely difficult to develop and implement, and effective AI governance depends on our ability to meaningfully evaluate AI systems."

**Core Problems Identified:**

1. **Multiple-Choice Evaluations Aren't Simple**
   - MMLU encounters data leakage (models trained on test questions)
   - Minor formatting changes (~5% accuracy variance)
   - Inconsistent implementation across labs
   - Quality issues (mislabeling, unanswerable questions)

2. **Social Bias Measurement Requires Nuance**
   - BBQ's bias score (-1 to 1 scale) demands expert interpretation
   - Risk of false positives when models simply refuse to answer
   - Required one engineer one full week to implement properly

3. **Third-Party Frameworks Have Trade-offs**
   - BIG-bench: 204 tasks, significant engineering overhead, scaling issues
   - HELM: Easier integration but incompatible with Claude's training format (Human/Assistant configuration), slow iteration cycles

4. **Human Evaluations Are Expensive & Inconsistent**
   - Crowdworker assessments vary by evaluator characteristics
   - Inherent tension between helpfulness and harmlessness metrics
   - Ethical concerns with crowdworker practices

5. **National Security Red Teaming Poses Unique Challenges**
   - Requires security clearances, limiting information sharing
   - Legal risks if models output controlled information
   - Process remains "more art than science"

6. **Model-Generated Evaluations Inherit Model Biases**
   - Risk of fabrication and bias in automatically-created tasks
   - Still requires human verification

7. **Third-Party Audits Create Collaboration Tensions**
   - Limited information sharing preserves independence but reduces effectiveness
   - Requires substantial internal resources to support external auditors

---

## Named Benchmarks & Concepts

- **MMLU** (Massive Multitask Language Understanding): 57-task accuracy benchmark
- **BBQ** (Bias Benchmark for Question Answering): Tests across 9 social dimensions
- **BIG-bench**: 204 community-contributed evaluations
- **HELM** (Holistic Evaluation of Language Models): Stanford's curated top-down framework
- **Constitutional AI (CAI)**: Model-based red teaming approach
- **Frontier Threats Red Teaming**: Structured approach to national security risk assessment
- **Human/Assistant format**: Anthropic's specific text formatting for Claude interactions

---

## Products, Projects & Organizations Referenced

- **Claude** (Anthropic's model series)
- **Alignment Research Center (ARC)**: Conducted third-party safety audits
- **NIST** (National Institute of Standards and Technology): Referenced for funding potential
- **FRVT** (Face Recognition Vendor Test): Model for public leaderboard approach

---

## Policy Recommendations

1. Fund rigorous evaluation science through computer science departments and dedicated organizations
2. Support implementation of existing high-quality evaluations over developing numerous lower-quality ones
3. Increase NIST funding and establish "AI safety leaderboards" modeled after FRVT
4. Create legal safe harbors for national security risk evaluations (CBRN domains)

---

## Limitations & Open Questions

- What constitutes "sufficient" helpfulness and harmlessness?
- How to standardize red teaming methodology?
- How to safely share sensitive security findings?
- What makes evaluations resist saturation and remain useful over time?
- Can model-generated evaluations be trusted despite inherent model biases?

---

## Key Quote

"Many of today's existing evaluation suites are limited in their ability to serve as accurate indicators of model capabilities or safety."
