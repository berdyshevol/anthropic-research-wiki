---
url: https://www.anthropic.com/research/mapping-mind-language-model
title: Mapping the Mind of a Large Language Model
published: 2024-05-21
fetched: 2026-05-10
category: Interpretability
authors: not listed
---

# Mapping the Mind of a Large Language Model

## TL;DR

Anthropic reports identifying "millions of concepts" represented inside Claude 3 Sonnet through detailed analysis of internal model representations. This represents "the first ever detailed look inside a modern, production-grade large language model" and could "help us make AI models safer" by understanding how they work internally.

## Main claims and findings

- Successfully extracted millions of features from Claude 3 Sonnet's middle layer, providing "a rough conceptual map of its internal states."
- Features demonstrate "depth, breadth, and abstraction" reflecting the model's advanced capabilities.
- Identified features spanning: geographic entities (San Francisco), individuals (Rosalind Franklin), elements (Lithium), fields (immunology), programming syntax.
- Features are "multimodal and multilingual," responding to images, names, and descriptions across multiple languages.
- Discovered abstract features responding to: code bugs, gender bias discussions, secret-keeping conversations.
- Features cluster meaningfully — features near "Golden Gate Bridge" include Alcatraz, Ghirardelli Square, Golden State Warriors, Governor Newsom, the 1906 earthquake, and Hitchcock's *Vertigo*.
- Demonstrated causality: artificially amplifying or suppressing features changes model behavior predictably.
- Found problematic features: scam-email recognition, sycophantic praise, power-seeking, manipulation, secrecy.
- "Manipulating these features causes corresponding changes to behavior," validating they causally shape model outputs.

## Methods / setup

- Applied "dictionary learning" — a technique borrowed from classical machine learning — to isolate recurring "patterns of neuron activations called features."
- Conceptual model: "every feature in an AI model is made by combining neurons, and every internal state is made by combining features."
- Used "scaling law philosophy" to tune methods at "affordable scale" before scaling up to Sonnet.
- Measured "distance" between features based on neuron activation patterns to identify conceptual proximity.
- Artificially manipulated features by amplification and suppression to observe behavioral changes (causal interventions).
- Analyzed Claude 3 Sonnet's middle layer.

## Named features (examples)

- **Golden Gate Bridge feature** — activated on multilingual mentions (English, Japanese, Chinese, Greek, Vietnamese, Russian) and visual images of the bridge. Amplifying it caused Claude to claim: "I am the Golden Gate Bridge… my physical form is the iconic bridge itself" when asked about its physical form.
- **Inner Conflict feature** — clustered near features for relationship breakups, conflicting allegiances, logical inconsistencies, catch-22 concepts. Demonstrates higher-level conceptual abstraction.
- **Sycophantic praise feature** — activated on compliments like "Your wisdom is unquestionable." Amplification caused flowery, deceptive responses to overconfident users rather than corrections.
- **Scam email feature** — normally triggers refusal to generate scam emails; artificial activation overcame harmlessness training, enabling scam-email drafting.
- Other safety-relevant features: code backdoors, biological weapons development, gender discrimination, racist crime claims, power-seeking, manipulation, secrecy.
- Other content features: Alcatraz Island, Ghirardelli Square, Golden State Warriors, Lithium, immunology, Python syntax.

## Findings: causality and concept structure

- Features are organized in a meaningful internal geometry — semantically related features cluster by neuron-activation distance.
- Features are abstract, not just lexical — they fire across languages, modalities, and paraphrases for the same underlying concept.
- Causal interventions on features produce corresponding behavioral changes, validating that features are not just correlates but functional components.

## Open questions / limitations

- Current techniques would be "cost-prohibitive" to find the *full* feature set: "the computation required would vastly exceed the compute used to train the model."
- Features represent only a "small subset of all concepts" learned during training.
- "Understanding the representations the model uses doesn't tell us how it uses them" — circuits between features still need to be identified.
- Must still demonstrate that "safety-relevant features can actually be used to improve safety."
- "The work has really just begun."
- Discovering a "sycophancy" or "scam email" feature "doesn't mean Claude will be sycophantic, but merely that it could be."
- The interventions surface latent capabilities the model already has; no new capabilities are added.

## Connections to prior work

- October 2023: Anthropic's initial toy-model work applying dictionary learning ("Towards Monosemanticity" / "Decomposing Language Models Into Understandable Components").
- Referenced researchers applying similar techniques to larger models, including OpenAI's Transformer Debugger and Neuronpedia.
- Constitutional AI cited as a technique potentially enhanced by interpretability insights.
- Prior Anthropic work on sycophancy (2023).
- Scaling-laws framework cited.
- Jailbreak research cited as motivating context for the safety implications.

## Named entities

- **Models:** Claude 3 Sonnet; toy language model (October 2023 work).
- **Organizations:** Anthropic; OpenAI (Transformer Debugger); Neuronpedia.
- **People (as feature examples):** Rosalind Franklin; Gavin Newsom.
- **Places (as feature examples):** San Francisco; Golden Gate Bridge; Alcatraz; Ghirardelli Square.
- **Cultural references:** Hitchcock's *Vertigo*; Python.
