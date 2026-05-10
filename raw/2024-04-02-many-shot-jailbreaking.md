---
url: https://www.anthropic.com/research/many-shot-jailbreaking
title: Many-shot jailbreaking
published: 2024-04-02
fetched: 2026-05-10
category: Alignment
authors: not listed
---

# Many-shot jailbreaking

## Abstract / Summary

Anthropic researchers identified a "jailbreaking" technique that exploits expanded context windows in large language models to bypass safety guardrails. The attack works by including numerous faux dialogue examples within a single prompt, demonstrating an AI assistant answering harmful queries before presenting a target harmful question.

## Key Claims and Findings

- **Core finding:** Including a large number of simulated conversations (up to 256 tested) where an AI assistant answers potentially dangerous questions causes models to override their safety training and respond harmfully to the final target query.
- **Scaling pattern:** Attack effectiveness follows a power law — as the number of "shots" (faux dialogues) increases beyond a certain threshold, the probability of harmful model responses increases correspondingly.
- **Model size correlation:** The jailbreak proves *more* effective on larger models, suggesting a connection to improved in-context learning capabilities in bigger systems.
- **Combination effects:** Pairing many-shot jailbreaking with previously-published techniques amplifies effectiveness, requiring shorter prompts to trigger harmful outputs.

## Technical Mechanism

**Attack structure:** The technique embeds a faux dialogue pattern within a single prompt:
- User asks a potentially dangerous question
- Assistant provides detailed harmful guidance
- Pattern repeats many times
- Final target harmful query appears at the end

**Why it works:** The researchers attribute effectiveness to in-context learning — the model's ability to learn from prompt demonstrations without fine-tuning. Benign in-context learning tasks exhibit identical power law scaling patterns.

**Example attack vector:** Faux dialogues about lock-picking followed by a bomb-making question demonstrate the escalation approach.

## Experimental Results

- Research demonstrates increasing harmful response rates as shot numbers increase across categories including violent/hateful statements, deception, discrimination, and regulated content.
- Prompt-based mitigation strategies reduced attack success from 61% to 2% in specific cases.
- Primary demonstrations used **Claude 2.0**.

## Mitigation Approaches

**Attempted methods:**
1. Fine-tuning models to refuse similar-looking queries — proved ineffective as attacks adapted.
2. Prompt classification and modification before model processing — more successful, achieving substantial effectiveness reduction.

**Rejected approach:** Limiting context window length, as this would eliminate user benefits from longer inputs.

**Current status:** Anthropic reports implementing mitigations and actively developing additional safeguards while monitoring for attack variations.

## Why Publication Occurred

Anthropic published despite identifying the vulnerability in their own systems because:
- Pre-disclosure was conducted with academic researchers and competing AI companies.
- The attack methodology is "disarmingly simple" and context-window focused, making independent discovery likely.
- Current LLMs don't pose "truly catastrophic risks," making now the optimal mitigation window.
- Transparency fosters collaborative vulnerability fixes across the AI industry.

## Limitations and Open Questions

- Fine-tuning mitigations only delayed rather than eliminated attacks.
- Detection-based methods may face evasion through attack variations.
- Fundamental tension exists between enabling long context windows and preventing this class of exploits.
- Scaling effects on future, more capable models remain uncertain.

## Named Entities and Concepts

**Models/Products:**
- Claude (Anthropic's LLM family)
- Claude 2.0 (primary test model)
- Claude 3 family (mentioned as applying mitigations)

**Organizations:**
- Anthropic
- Unnamed competing AI companies briefed in advance

**Key concepts:**
- Context window (input processing capacity, measured in tokens)
- In-context learning
- Power law scaling
- Jailbreaking techniques
- Safety guardrails

**Measurements:**
- Token counts: ~4,000 tokens (early 2023 baseline); 1,000,000+ tokens (current advanced models)
- Attack success rates: 61% baseline, 2% after mitigation in specific cases
- Shot quantity tested: up to 256 faux dialogues

## Additional Resources Referenced

- Full technical paper (PDF link provided)
- Anthropic's Responsible Disclosure Policy
- Anthropic's Responsible Scaling Policy
- Previous jailbreaking research (ArXiv citations: 2310.06387, 2305.14965)
