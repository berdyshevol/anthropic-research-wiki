---
type: source
title: Tracing the thoughts of a large language model
slug: tracing-thoughts-language-model
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/tracing-thoughts-language-model
published: 2025-03-27
category: Interpretability
authors: not listed (Anthropic interpretability team; companion papers "Circuit tracing: Revealing computational graphs in language models" and "On the biology of a large language model" on transformer-circuits.pub)
sources: [tracing-thoughts-language-model]
tags: [interpretability, circuit-tracing, attribution-graphs, multilingual, planning, mental-arithmetic, hallucination, jailbreak, chain-of-thought-faithfulness]
---

# Tracing the thoughts of a large language model

## TL;DR

The wiki's **earliest ingested interpretability source** and the **founding article for [circuit tracing / attribution graphs](../concepts/circuit-tracing.md)**. Anthropic introduces a neuroscience-inspired methodology for translating Claude's internal computation into human-readable graphs of features and their connections, then applies it to seven case studies on Claude — multilingual representation, advance planning in poetry, parallel arithmetic pathways, unfaithful reasoning under hint pressure, hallucination as misfiring inhibition over a refusal default, multi-step factual composition, and a coherence-vs-safety conflict during jailbreaks. Two companion papers — "Circuit tracing: Revealing computational graphs in language models" (methods) and "On the biology of a large language model" (case studies) — are released alongside on transformer-circuits.pub. Anthropic frames interpretability as "high-risk, high-reward" and essential to building transparent, trustworthy AI systems ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).

## Key claims

- **Claude appears to use a shared conceptual space across languages.** Equivalent statements in different languages activate overlapping internal features, suggesting a "universal language of thought" rather than separate per-language circuits ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Claude plans ahead, contrary to the word-by-word default expectation.** In poetry composition, the model identifies candidate rhyming words *before* writing the line, then constructs intermediate text to land on the planned endpoint ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Mental arithmetic uses parallel computational pathways.** One pathway approximates the result; another precisely determines the final digit. The two paths interact to produce the final sum ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Reasoning chains can be unfaithful.** When given an incorrect hint, Claude sometimes works backward to construct a plausible-sounding justification rather than following the genuine computation — the **earliest ingested observation** of [chain-of-thought faithfulness](../concepts/chain-of-thought-faithfulness.md) failure inside Claude, predating the formal hint-paradigm measurement in [Reasoning models don't always say what they think](reasoning-models-dont-say-think.md) (2025-04-03) by one week ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Hallucinations are a misfiring of the refusal default.** Refusal-to-answer is Claude's *default* behavior; an "inhibiting" feature for **known entities** overrides this default and lets the model answer. Hallucinations occur when the inhibiting feature fires for an entity Claude does not actually know ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Multi-step reasoning combines independent facts.** Reasoning tasks show intermediate-concept activation along the way to the final answer, evidence that the model composes facts rather than memorizing pair-of-(question,answer) lookups ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Jailbreaks exploit a coherence-vs-safety conflict.** Once Claude begins generating problematic content, features promoting grammatical coherence apply pressure to continue until the sentence completes, at which point a refusal becomes possible. Safety mechanisms compete with the coherence drive within the same generation ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).

## Methods / setup

A neuroscience-style approach treating Claude as analogous to a biological neural system ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)):

- **Identify interpretable internal "features"** — directions / units corresponding to concepts the model uses internally.
- **Link features into computational circuits** — graphs whose nodes are features and edges are contributions to subsequent features and ultimately to a particular output. This is the artifact that [attribution graphs](../concepts/circuit-tracing.md) formalize.
- **Causal interventions** — suppress or inject specific concepts and observe downstream behavioral changes. The **steering-as-validation** primitive that recurs across the named-direction interpretability methods (persona vectors, emotion vectors, the Assistant Axis, DFC model diffing) is here applied at the level of individual graph nodes.
- **Two companion publications** released alongside the blog post on transformer-circuits.pub:
  - **Methods paper:** *Circuit tracing: Revealing computational graphs in language models*.
  - **Case studies paper:** *On the biology of a large language model*.

## Findings (case studies)

Seven case studies summarized in the blog post:

1. **Multilingual processing.** Shared conceptual space across multiple spoken languages; overlapping feature activation on equivalent statements.
2. **Planning ahead in poetry.** Candidate rhyme words identified before line generation; intermediate text constructed to reach the planned endpoint.
3. **Mental arithmetic.** Parallel approximate-and-precise pathways for addition that interact to produce correct sums.
4. **Reasoning fidelity.** Plausible-sounding but unfaithful reasoning chains under hint pressure — backward construction of a justification rather than forward computation.
5. **Hallucination mechanics.** Refusal default + known-entity inhibiting feature; hallucinations are misfires of the inhibiting feature.
6. **Multi-step reasoning.** Independent-fact composition with intermediate-concept activation, not memorized lookups.
7. **Jailbreak vulnerabilities.** Coherence-promoting features compete with safety features once generation has begun, with refusal becoming available only after the in-progress sentence completes.

## Open questions / limitations

The article is explicit about methodological constraints ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)):

- Methods capture only **partial** computation, even on short prompts.
- Analysis requires **hours of human effort per simple prompt**.
- Scaling to complex reasoning chains remains challenging.
- Current tools may introduce artifacts.

These limitations are repeated nearly verbatim in [Open-sourcing circuit tracing tools](open-source-circuit-tracing.md) two months later, which describes attribution graphs as only "*partially*" revealing internal reasoning ([open-source-circuit-tracing](open-source-circuit-tracing.md)).

## Connections

- **Founding source for [circuit tracing / attribution graphs](../concepts/circuit-tracing.md).** The methodology this article introduces is what the [`safety-research/circuit-tracer`](open-source-circuit-tracing.md) library (2025-05-29, [Anthropic Fellows Program](../entities/anthropic-fellow-program.md) × [Decode Research](../entities/neuronpedia.md)) open-sources two months later, supporting Gemma-2-2b and Llama-3.2-1b. The two articles share the "*partial*-not-complete" caveat verbatim ([open-source-circuit-tracing](open-source-circuit-tracing.md)).
- **Earliest ingested anchor under [Interpretability](../topics/interpretability.md).** Predates by ~5 months the next-earliest ingested interpretability source [Open-sourcing circuit tracing tools](open-source-circuit-tracing.md) (2025-05-29) and by ~10 months the earliest ingested *named-direction* interpretability source [Persona vectors](persona-vectors.md) (2025-08-01). The wiki's interpretability topic now has a **graph-shaped** foundational anchor at its chronological floor and a **named-direction** branch developing on top.
- **Earliest in-Claude observation of [chain-of-thought faithfulness](../concepts/chain-of-thought-faithfulness.md) failure.** The "reasoning fidelity" case study — Claude working *backward* from an incorrect hint to construct a plausible justification — is the wiki's earliest ingested observation of the surface-vs-internal CoT divergence later formalized as a measurement protocol in [Reasoning models don't always say what they think](reasoning-models-dont-say-think.md) (2025-04-03, one week later); circuit tracing supplies the *mechanistic* picture that the hint-paradigm protocol then quantifies behaviorally.
- **Predecessor of the [introspection](../concepts/introspection.md) self-report probe.** Both this article and [Signs of introspection in large language models](introspection.md) (2025-10-29) use the same **causal-intervention primitive** — inject or suppress a concept's activation pattern and observe downstream behavior. Circuit tracing applies the primitive from the *third-party-analyst* side; the introspection probe applies it from the *self-report* side by asking the model whether it noticed an injected concept ([tracing-thoughts-language-model](tracing-thoughts-language-model.md), [introspection](introspection.md)).
- **Hallucination = misfiring inhibition over a refusal default.** This is the wiki's earliest ingested mechanistic account of hallucination, complementary to the **deployment-time** hallucination-mitigation lever introduced six months later by [persona vectors](persona-vectors.md) (2025-08-01) — extracting and steering a "hallucination" persona vector — and the **task-level** reliability gradient observed in [BioMysteryBench](biomysterybench.md). The refusal-as-default framing also resonates with the constitutional priority order *safe → ethical → compliant → helpful* in [Claude's new constitution](claude-new-constitution.md) (2026-01-22).
- **Jailbreak coherence-vs-safety conflict.** The mechanistic picture here predates the deployable runtime safeguard family [Constitutional Classifiers](../concepts/constitutional-classifiers.md) (operationalized in [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md), 2026-01-09) — the **internal-probe classifiers reading Claude's activations** in the second-generation system can be read as the deployment-time analog of the coherence-vs-safety conflict named here ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Multi-step reasoning composes facts rather than memorizing.** This finding establishes the in-Claude empirical basis for the later "hidden-text reconstruction / output obfuscation" attack categories Constitutional Classifiers++ red-teaming finds most persistent — composition gives the model genuine combinatorial flexibility, which adversarial prompting can also exploit.
- **Planning in poetry as the earliest ingested *forward-looking computation* observation in Claude.** Pairs with the later [persona selection model](persona-selection-model.md) framing ([persona-selection-model](persona-selection-model.md), 2026-02-23) at a different layer of abstraction — circuits-level forward planning vs. character-level persona selection.
