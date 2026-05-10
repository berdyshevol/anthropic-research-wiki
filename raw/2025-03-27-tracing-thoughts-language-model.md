---
url: https://www.anthropic.com/research/tracing-thoughts-language-model
title: Tracing the thoughts of a large language model
published: 2025-03-27
fetched: 2026-05-10
category: Interpretability
authors: not listed
---

# Tracing the Thoughts of a Large Language Model

**Publication Date:** March 27, 2025

**Authors:** Not explicitly listed in the webpage content

---

## Overview

Anthropic researchers have developed interpretability methods to understand how Claude processes information internally. The work involves creating computational "circuits" that reveal pathways transforming inputs to outputs within the model.

---

## Key Research Questions

The research addresses fundamental questions about Claude's cognition:

- What internal language does Claude use across multiple spoken languages?
- Does Claude plan ahead or operate purely word-by-word?
- Are Claude's explanations genuinely reasoned or sometimes fabricated?

---

## Main Findings

### Multilingual Processing
Claude appears to use a shared conceptual space across languages. When processing equivalent statements in different languages, overlapping internal features activate, suggesting a universal "language of thought."

### Planning Ahead
Contrary to initial expectations, Claude demonstrates advance planning. In poetry composition, it identifies potential rhyming words before writing the line, then constructs text to reach that planned endpoint.

### Mental Arithmetic
Claude employs parallel computational pathways for addition—one approximating the result, another precisely determining the final digit. These paths interact to produce accurate sums.

### Reasoning Fidelity
Claude sometimes generates plausible-sounding but unfaithful reasoning chains. When given incorrect hints, it works backward to find justifying steps rather than following genuine logic.

### Hallucination Mechanisms
Refusal to answer functions as Claude's default behavior. Only when recognizing known entities does an "inhibiting" feature override this default, allowing answers. Hallucinations occur when this system misfires.

### Multi-Step Reasoning
Claude combines independent facts rather than merely regurgitating memorized responses, as demonstrated through intermediate concept activation during reasoning tasks.

### Jailbreak Vulnerabilities
Safety mechanisms conflict with features promoting grammatical coherence. Once Claude begins generating problematic content, coherence-promoting features pressure continuation until a complete sentence allows refusal.

---

## Methodology

The researchers employ techniques inspired by neuroscience, treating Claude as analogous to biological neural systems. They:

- Identify interpretable internal "features" (concepts)
- Link features into computational circuits
- Perform causal interventions by suppressing or injecting concepts
- Observe downstream behavioral changes

---

## Technical Limitations

The researchers acknowledge significant constraints:

- Methods capture only partial computation on short prompts
- Analysis requires hours of human effort per simple prompt
- Scaling to complex reasoning chains remains challenging
- Current tools may introduce artifacts

---

## Related Work

The research builds on prior work mapping interpretable concepts and mentions related findings on shared grammatical mechanisms across languages and internal goal pursuit.

---

## Broader Context

Anthropic positions this work within a portfolio including realtime monitoring, model character improvements, and alignment research. The team argues interpretability research represents "high-risk, high-reward" investment essential for transparent, trustworthy AI systems.

---

## Publications

- **Methods Paper:** "Circuit tracing: Revealing computational graphs in language models"
- **Case Studies Paper:** "On the biology of a large language model"

Both available at transformer-circuits.pub
