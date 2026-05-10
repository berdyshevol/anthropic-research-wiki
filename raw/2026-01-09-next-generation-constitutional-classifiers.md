---
url: https://www.anthropic.com/research/next-generation-constitutional-classifiers
title: "Next-generation Constitutional Classifiers: More efficient protection against universal jailbreaks"
published: 2026-01-09
fetched: 2026-05-10
category: Alignment
authors: not listed
---

# Next-Generation Constitutional Classifiers: More Efficient Protection Against Universal Jailbreaks

**Publication Date:** January 9, 2026

**Paper:** https://arxiv.org/abs/2601.04603

---

## Abstract/Overview

Anthropic researchers introduced Constitutional Classifiers++, an improved safeguarding system that defends large language models against jailbreaks with significantly lower computational overhead than the previous generation. The system combines multiple defensive techniques into an ensemble approach that achieves robust protection while maintaining efficiency.

---

## Key Claims

- Previous Constitutional Classifiers reduced jailbreak success rates from 86% to 4.4%, but required a 23.7% compute cost increase
- Constitutional Classifiers++ achieves similar robustness with only ~1% additional compute overhead
- The new system reduced harmless query refusal rates by 87% compared to the original system
- Over 1,700 hours of red-teaming found only one high-risk vulnerability with a detection rate of 0.005 per thousand queries
- No universal jailbreak has yet been discovered against the new system

---

## Methods/Architecture

**Two-Stage Cascade System:**

1. **Lightweight probe classifier** screens all traffic, flagging suspicious exchanges without refusing benign requests
2. **More powerful secondary classifier** evaluates flagged exchanges

**Key Innovations:**

- **Exchange classifier:** Monitors outputs in context of inputs rather than separately, enabling better recognition of obfuscation techniques
- **Internal probe classifiers:** Leverages interpretability research to analyze Claude's internal neural activations before output generation—described as capturing "Claude's gut intuitions" about harmful content
- **Ensemble approach:** Combines multiple techniques for complementary detection capabilities

---

## Findings

**Improvements over First Generation:**
- Refusal rate on harmless queries: 0.05% (87% reduction from previous 0.38%)
- Compute overhead: ~1% vs. 23.7% previously
- No universal jailbreaks discovered in testing

**Remaining Vulnerabilities Identified:**

The research identified two persistent attack categories:

1. **Reconstruction attacks:** Fragment harmful information into benign-appearing segments, then reassemble them (e.g., embedding queries as scattered code functions)
2. **Output obfuscation attacks:** Prompt models to disguise harmful outputs through substitution or metaphor (e.g., chemical reagents called "food flavorings")

**Performance Degradation from Jailbreaks:**
- GPQA Diamond performance dropped from 74% to as low as 32% under certain jailbreaking approaches, indicating attackers may develop more capability-preserving strategies

---

## Technical Details

**Internal Probes Advantages:**
- Computationally inexpensive, reusing existing neural computations
- Harder to manipulate than final outputs
- Complementary to external classifiers; detect different attack patterns

**Ensemble Benefits:**
- Higher false-positive tolerance in first-stage classifier reduces user frustration
- Vast majority of conversations handled by lightweight classifier
- Final ensemble further improves performance through layered protection

---

## Future Research Directions

- Integrating classifier signals directly into model response generation
- Training models to resist obfuscation techniques
- Automated red-teaming for improved training data
- Targeted examples to sharpen boundaries between allowed and disallowed content

---

## Products/Projects Mentioned

- Claude (multiple versions: Sonnet 4.5, Opus 4.0)
- Constitutional Classifiers (first generation)
- Constitutional Classifiers++ (new system)
- GPQA Diamond benchmark

---

## Concepts Defined

- **Jailbreaks:** Techniques circumventing safety guardrails to elicit harmful information
- **Constitutional Classifiers:** Safeguards monitoring inputs/outputs trained on synthetic data from natural language rules
- **Universal jailbreaks:** Consistent attack strategies effective across multiple queries
- **Probe classifiers:** Systems analyzing model internal activations for harmful content signals
