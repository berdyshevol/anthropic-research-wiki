---
url: https://www.anthropic.com/research/introspection
title: Signs of introspection in large language models
published: 2025-10-29
fetched: 2026-05-10
category: Interpretability
authors: not listed
---

# Signs of Introspection in Large Language Models

## Article Metadata
- **Title:** Signs of introspection in large language models
- **Publication Date:** October 29, 2025
- **Publisher:** Anthropic
- **Category:** Interpretability Research
- **Full Paper:** transformer-circuits.pub/2025/introspection/index.html

## Abstract / TL;DR
Anthropic researchers present evidence that Claude models demonstrate limited introspective capabilities — the ability to monitor and report on their own internal states. Using interpretability techniques (concept injection), they show models can sometimes detect when concepts are artificially injected into their activations and recognize unintended outputs, though this ability remains "highly unreliable and limited in scope."

## Key Claims
1. Current Claude models (especially Opus 4 and 4.1) show some degree of introspective awareness.
2. Models can exert control over their own internal representations (think-about-X vs. don't-think-about-X).
3. Introspective capability correlates with model sophistication but isn't guaranteed.
4. The ability appears to require post-training and doesn't emerge from pretraining alone.
5. Most introspective demonstrations fail — success rates hover around 20% for concept detection.

## Methods & Experimental Setup

### Concept Injection
Researchers identified neural activity patterns representing specific concepts (e.g., "all caps"), then injected these patterns into unrelated contexts. The critical measurement: whether models detected the injection *before* mentioning the concept, indicating internal anomaly detection rather than output steering.

### Prefilled Output Detection
Models were forced to produce nonsensical words (like "bread" in an art discussion), then asked whether this was intentional. Researchers retroactively injected concept representations to test whether models consulted internal "intentions" rather than simply comparing prompt to output.

### Internal Representation Control
Models received either direct instructions or incentives to think about specific concepts. Neural activity measurements showed measurable differences between "think about X" versus "don't think about X" conditions.

## Key Findings

**Detection Performance:**
- Claude Opus 4.1 correctly identified injected concepts approximately 20% of the time.
- Success requires precise injection strength — too weak and detection fails, too strong and models hallucinate.
- Post-training variants (particularly "helpful-only" models) outperformed base models.
- Stronger models performed better overall.

**Behavioral Evidence:**
- Models recognized anomalies in their processing before articulating the concept.
- When concept representations were retroactively injected, models modified their judgment about intentionality.
- Models demonstrated responsiveness to both explicit instructions and incentive structures.

**Limitations:**
- Failure modes included missed detections, hallucinations, and confabulation.
- Performance highly context-dependent and inconsistent.
- No evidence of human-level introspection.

## Technical Concepts & Terminology

- **Activation Steering:** Artificially manipulating neural activity patterns to influence model outputs.
- **Concept Vectors:** Neural representations encoding specific ideas or attributes.
- **Access Consciousness:** Information available for reasoning and verbal report (contrasted with phenomenal consciousness).
- **Anomaly Detection:** Hypothesized internal mechanism flagging unexpected neural activity patterns.
- **Attention Mechanisms:** Neural circuits potentially comparing intended versus actual outputs.

## Named Products & Models
- Claude 3, 3.5, 4, 4.1 (Opus, Sonnet, Haiku variants)
- "Golden Gate Claude" demonstration (previous activation steering work)
- Base pretrained models

## Directly Quoted Key Framing

> "we do not have evidence that current models can introspect in the same way, or to the same extent, that humans do"

> "models use their internal neural activity to represent abstract concepts"

> "the model recognizes the injection *before even mentioning* the concept"

> "most of the time models *fail* to demonstrate introspection"

## Open Questions & Limitations

1. **Mechanism Uncertainty:** How introspection actually operates at the neural level remains unknown.
2. **Generalization:** Unknown whether findings apply to non-Claude models or differ across training approaches.
3. **Validation:** Methods needed to distinguish genuine introspection from confabulation.
4. **Consciousness:** Experiments don't address philosophical questions about machine consciousness.
5. **Concept Vector Meaning:** Uncertainty about precise semantic content of injected representations.
6. **Scaling:** Why Opus 4/4.1 outperform other variants isn't fully explained.

## FAQ Highlights
The article addresses whether this indicates consciousness (no direct evidence), explains mechanisms are speculative, acknowledges models could simply be making educated guesses, and notes previous research already suggested introspective capabilities — this work provides more direct internal-state evidence.
