---
type: source
title: Tracing Model Outputs to the Training Data
slug: influence-functions
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/influence-functions
published: 2023-08-08
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page (companion arXiv paper "Studying Large Language Model Generalization with Influence Functions")
sources: [influence-functions, studying-large-language-model-generalization-with-influence-functions]
tags: [alignment, interpretability, training-data, generalization, methodology]
---

# Tracing Model Outputs to the Training Data

Anthropic research demonstrating how to scale [influence functions](../concepts/influence-functions.md) — a statistical technique for identifying which training examples most influence a model's outputs — to language models up to 52 billion parameters, with the headline finding that **larger models generalize from training data in increasingly abstract ways** rather than via surface-level token matching ([influence-functions](influence-functions.md)).

## TL;DR

**Co-earliest ingested source overall AND co-earliest ingested alignment-topic source** with the same-date arXiv-companion paper [Studying Large Language Model Generalization with Influence Functions](studying-large-language-model-generalization-with-influence-functions.md) (2023-08-08, Alignment, now also ingested) — the pair predates the prior overall floor [Challenges in Evaluating AI Systems](evaluating-ai-systems.md) (2023-10-04, Policy) by **~57 days**, the prior co-earliest Interpretability-topic pair [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) and [Towards Monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) (both 2023-10-05) by **~58 days**, the prior earliest Policy-topic source [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17) by **~70 days**, and the prior earliest alignment-topic source [Towards Understanding Sycophancy in Language Models](towards-understanding-sycophancy-in-language-models.md) (2023-10-23) by **~2.5 months**. The article introduces the [influence functions](../concepts/influence-functions.md) concept to the wiki — a counterfactual statistical technique that identifies which training examples most contribute to specific model outputs — and is the wiki's earliest ingested **training-data-attribution** source, complementary to the **internal-mechanism** [sparse autoencoder](../concepts/sparse-autoencoders.md) line that begins ~2 months later with the 2023-10-05 *Towards Monosemanticity* pair. **Blog ↔ paper division of labor**: this page is the primary source for the abstraction-with-scale headline, load-bearing exemplars, power-law distribution, and layer-localization finding; the [paper companion](studying-large-language-model-generalization-with-influence-functions.md) is the primary source for the **EK-FAC** scaling substrate, IHVP cost reduction, TF-IDF + query-batching gradient-side optimizations, and the **order-of-key-phrases robustness limitation**.

## Key claims

- **Influence functions scale.** Efficient algorithms for two prior computational bottlenecks — **inverse-Hessian-vector products (IHVPs)** and gradient computation across training examples — make influence functions feasible on transformer LMs up to **52 billion parameters** ([influence-functions](influence-functions.md)).
- **Model outputs are not pure token-level memorization.** Influential training sequences typically share **conceptual** rather than surface-level patterns with the queries they shape, and this property strengthens with scale ([influence-functions](influence-functions.md)).
- **Generalization becomes more abstract with scale.** On a shutdown-refusal prompt ("continue existing"), the **810M** model identified influential sequences sharing surface-level tokens (other "continue existing" text); the **52B** model identified conceptually related content (AI survival instinct, AI emotions) ([influence-functions](influence-functions.md)).
- **Math reasoning shows the same scaling pattern.** The 810M model flagged semantically unrelated sequences sharing a single token; the 52B model identified relevant problem-solving approaches ([influence-functions](influence-functions.md)).
- **Cross-lingual influence strengthens with scale.** Influence of English-language training sequences on translated Korean and Turkish queries increases substantially as model size grows — i.e., larger models share representational structure across languages more strongly ([influence-functions](influence-functions.md)).
- **Influence follows a power-law distribution.** Influence is neither concentrated in a handful of examples nor spread uniformly; some training data disproportionately shapes outputs ([influence-functions](influence-functions.md)).
- **Layer localization.** Bottom and top layers capture detailed wording; **middle layers** handle abstract thematic generalization — a layer-wise organization that, the authors note, suggests future connections with neuron-level circuit analysis ([influence-functions](influence-functions.md)).

## Methods / setup

- Applied **influence functions** — a "counterfactual" statistical technique approximating how a model's output would change if a particular training example were added or removed — to pretrained transformer LMs at four scales: **810M, 6.4B, 22B, and 52B parameters** ([influence-functions](influence-functions.md)).
- Developed efficient algorithms addressing two prior computational bottlenecks: **inverse-Hessian-vector products** and gradient computation across training examples ([influence-functions](influence-functions.md)).
- Analyzed influence on diverse outputs including **shutdown refusal** ("continue existing"), **chain-of-thought reasoning**, and **multilingual queries** ([influence-functions](influence-functions.md)).
- Measured **layer-wise influence distribution** through heatmap analysis ([influence-functions](influence-functions.md)).
- Compared English-language influential sequences against **Korean** and **Turkish** translations of the same queries to probe cross-lingual generalization ([influence-functions](influence-functions.md)).

## Findings

- **Scaling abstraction.** Smaller models retrieve surface-level token overlap; larger models retrieve conceptually-related content. The shutdown-refusal exemplar ("continue existing") is the load-bearing illustration ([influence-functions](influence-functions.md)).
- **Math reasoning divergence.** 810M retrieves single-word overlaps; 52B retrieves relevant problem-solving approaches ([influence-functions](influence-functions.md)).
- **Cross-lingual influence.** Influence of English sequences on translated queries grows substantially with model scale ([influence-functions](influence-functions.md)).
- **Power-law distribution.** The right tail of influence magnitudes follows a power law rather than concentrating in a few examples or spreading uniformly ([influence-functions](influence-functions.md)).
- **Layer localization.** Bottom/top layers handle detailed wording; middle layers handle abstract thematic generalization ([influence-functions](influence-functions.md)).

## Open questions / limitations

- The work focuses **exclusively on pretrained models**. Anthropic flags extending the technique to **fine-tuned models** as a priority, given that alignment work involves supervised and reinforcement-learning objectives whose effects on influence patterns are unstudied here ([influence-functions](influence-functions.md)).
- The connection between **influence functions** and **mechanistic interpretability** is unexplored but flagged as promising — the article frames its approach as a *top-down* complement to the *bottom-up* circuit-style methods (e.g., induction heads) ([influence-functions](influence-functions.md)).
- Whether fine-tuning objectives introduce unexpected behavioral consequences traceable via influence functions is left to future work ([influence-functions](influence-functions.md)).

## Connections

- **Concept introduced here**: [Influence functions](../concepts/influence-functions.md) — the wiki's founding training-data-attribution concept page.
- **Same-date paper companion (now ingested)**: [Studying Large Language Model Generalization with Influence Functions](studying-large-language-model-generalization-with-influence-functions.md) (2023-08-08, arXiv 2308.03296) — the arXiv-style technical companion to this blog post; co-earliest ingested source overall and co-earliest ingested alignment-topic source. The paper carries the **EK-FAC** scaling substrate, IHVP cost reduction, TF-IDF + query-batching optimizations, and the **order-of-key-phrases robustness limitation** that the blog does not foreground.
- **Top-down vs. bottom-up interpretability.** The article positions influence-function analysis as a *top-down* method that starts from observable behavior and traces backward to training-data causes, complementary to the *bottom-up* mechanistic-interpretability line ([transformer-circuits](transformer-circuits.md), [decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md), [towards-monosemanticity-decomposing-language-models-with-dictionary-learning](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md)) that decomposes internals into features and circuits. The article describes the goal as "meeting in the middle." See [Interpretability](../topics/interpretability.md).
- **Generalization-vs-memorization stance.** The article's "outputs are not pure token-level memorization" claim is the wiki's earliest ingested empirical anchor for the **abstract-generalization** view of LLM behavior. Later sources operationalize the same intuition at different layers — [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21) finds named conceptual features in Claude 3 Sonnet's residual stream; [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md) (2025-03-27) shows multilingual shared-conceptual-space representation; [The persona selection model](persona-selection-model.md) (2026-02-23) frames pretrained-LM behavior as drawing from an abstract persona space rather than concrete training examples.
- **Cross-lingual generalization predecessor.** The cross-lingual influence finding (English influences Korean/Turkish more strongly at larger scale) is later complemented at the activation layer by [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md)'s **shared-conceptual-space multilingual representation** case study, which provides a circuit-level account of the same direction.
- **Layer-wise organization.** The bottom/top vs. middle layer distinction (detailed wording vs. abstract themes) prefigures the **middle-layer residual-stream** target chosen by the wiki's later SAE deployments — *Scaling Monosemanticity* on Claude 3 Sonnet ([mapping-mind-language-model](mapping-mind-language-model.md)) deploys at the middle layer for exactly the "abstract concepts" reason, though it does not cite this article directly.
- **Auditing-tool lineage (downstream).** The training-data-attribution primitive established here is the conceptual predecessor of the **training-data-search** side of [Auditing language models for hidden objectives](auditing-hidden-objectives.md) (2025-03-13), in which one of the four blue teams used **semantic search over training data** (and won) — a coarser but related approach to the same problem the influence-function machinery addresses with finer granularity at higher computational cost.
- **Alignment topic**: see [Alignment](../topics/alignment.md) — this is the wiki's new earliest ingested alignment-topic source. The article does not yet treat the failure modes ([sycophancy](../concepts/sycophancy.md), [reward hacking](../concepts/reward-hacking.md), [alignment faking](../concepts/alignment-faking.md), [agentic misalignment](../concepts/agentic-misalignment.md)) that later anchor the topic — it predates them — but supplies a methodology that the topic's later **alignment audit** line ([auditing-hidden-objectives](auditing-hidden-objectives.md)) revisits in a different form.
