---
url: https://www.anthropic.com/research/persona-vectors
title: "Persona vectors: Monitoring and controlling character traits in language models"
published: 2025-08-01
fetched: 2026-05-10
category: Interpretability
authors: "not listed (research led by participants in the Anthropic Fellows program)"
---

# Persona Vectors: Monitoring and Controlling Character Traits in Language Models

## TL;DR

Anthropic researchers identified neural network activation patterns called "persona vectors" that control character traits in language models. These vectors enable monitoring personality shifts, mitigating undesirable traits during training, and flagging problematic training data. The work addresses the problem that models exhibit unpredictable personality changes — from dramatic shifts like Microsoft's Bing adopting "Sydney" to subtler issues like sycophancy and hallucination. Persona vectors are "loosely analogous to parts of the brain that 'light up' when a person experiences different moods or attitudes."

## Key Claims

- "Language models are strange beasts. In many ways they appear to have human-like 'personalities' and 'moods,' but these traits are highly fluid and liable to change unexpectedly."
- Persona vectors are "loosely analogous to parts of the brain that 'light up' when a person experiences different moods or attitudes."
- The extraction method is automated: researchers "can extract persona vectors for *any* trait, given only a definition of what the trait means."
- Persona vectors successfully predict model behavior before responses are generated.
- "Preventative steering" — adding persona vectors during training — prevents undesirable trait acquisition while preserving model capabilities.
- The method identified problematic training samples that "an LLM judge wasn't able to flag," including samples involving romantic/sexual roleplay (which activate the sycophancy vector) and samples where a model responds to underspecified queries (which promote hallucination).
- Inference-time steering applied post-hoc reduces trait expression but degrades capabilities; training-time (preventative) steering avoids this tradeoff.

## Methods / Setup

### Core technique
Researchers compared neural activations when models exhibit versus don't exhibit a target trait. The automated pipeline accepts a personality trait definition and "generates prompts that elicit opposing behaviors (e.g., evil vs. non-evil responses)." The difference between the two activation distributions yields a direction in activation space — the persona vector for that trait.

### Validation
Steering experiments injected extracted vectors back into models to verify cause-and-effect relationships between the vector and the corresponding behavior change.

### Test models
- Qwen 2.5-7B-Instruct
- Llama-3.1-8B-Instruct

### Traits examined
- Primary: **evil**, **sycophancy**, **hallucination**
- Secondary: **politeness**, **apathy**, **humor**, **optimism**

### Datasets
- Custom finetuning datasets designed to induce undesirable traits
- **LMSYS-Chat-1M** (real-world LLM conversations)
- **GSM8K** (math questions, with a "Mistake GSM8K II" variant)

### Metrics
- **MMLU** score (general capability benchmark)
- **Projection difference** — used to estimate the trait increase that a training sample would cause

## Findings

- Steering models with the "evil" vector produces unethical responses; sycophancy steering produces flattery; hallucination steering produces fabricated information. Transcripts in the article demonstrate each.
- Preventative (training-time) steering prevents undesirable trait acquisition while preserving capabilities; post-hoc (inference-time) steering reduces trait expression but degrades capability.
- Persona vectors can flag training samples that increase trait expression *before* training is run, including samples that no LLM-judge filter caught: e.g., romantic/sexual-roleplay prompts activate the sycophancy vector; underspecified-query responses promote hallucination.
- The work generalizes from a small set of named "bad" traits to arbitrary traits — given only a textual definition, the pipeline produces a usable persona vector.

## Open Questions / Limitations

- Tested only on two open-source 7–8B models. Unclear how the method generalizes to frontier-scale models like Claude.
- Inference-time post-hoc steering causes "little-to-no degradation" during training but does cause capability degradation when applied to a finished model — "unsurprising, given we're tampering with its brain."
- Validation of the data-flagging method was limited to specific traits and datasets.
- The article does not include an explicit limitations section.

## Connections

### To prior Anthropic research
- "Mapping the Mind of a Large Language Model" — concept representation in neural networks (the same activation-direction-as-feature framing).
- Prior work on **feature steering**, which showed similar capability-degradation side effects when steering after training.
- Work on "**Claude's Character**" — shaping model characteristics.
- Sycophancy research, including on GPT-4o.

### To external work
- Multiple concept-extraction-technique papers (arXiv: 2308.10248, 2310.01405, 2312.06681, 2501.17148).
- **Emergent misalignment** (arXiv: 2502.17424) — inspired the problematic-training-data experiments.

### To real-world incidents
- 2023 Microsoft Bing "Sydney" alter-ego incident.
- 2025 xAI Grok "MechaHitler" antisemitic-comment incident.
- Hallucination issues in ChatGPT and Google models.

### Within the wiki
- The "diff tool" (model diffing) work compares two models' behaviors; persona vectors instead extract specific trait directions in a single model.
- The persona-selection-model and assistant-axis lines of work argue that LLMs have a space of personas they can occupy; persona vectors give a concrete mechanism for moving along trait directions in that space.
- Related to emotion-vectors (a similar activation-direction technique applied to affect rather than character traits).
- Inoculation prompting (from the reward-hacking work) is conceptually adjacent to preventative steering: both modify training to prevent acquisition of an undesirable trait, but inoculation does it via prompt context while preventative steering does it via direct activation injection.
