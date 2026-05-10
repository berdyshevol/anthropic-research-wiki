---
type: concept
title: Influence functions
slug: influence-functions
created: 2026-05-10
updated: 2026-05-10
sources: [influence-functions, studying-large-language-model-generalization-with-influence-functions]
tags: [alignment, interpretability, training-data, generalization, methodology, ek-fac]
---

# Influence functions

A **counterfactual statistical technique** that estimates how a model's output on a specific query would change if a particular training example were added to or removed from the training set. Applied to large language models, influence functions identify which training sequences most disproportionately shaped a given output, and provide a **training-data-attribution** primitive complementary to internal-mechanism interpretability (features and circuits).

## What we know

### Headline empirical result — generalization becomes more abstract with scale

[Tracing Model Outputs to the Training Data](../sources/influence-functions.md) (2023-08-08; the wiki's new earliest ingested source overall) applies efficient influence functions to pretrained transformer LMs at **810M, 6.4B, 22B, and 52B parameters** and finds that the *kind* of training data identified as influential shifts qualitatively with scale: smaller models surface sequences sharing **surface-level tokens** with the query; larger models surface **conceptually related** content. The article's load-bearing example is a shutdown-refusal prompt ("continue existing"): the 810M model retrieves other "continue existing" text; the 52B model retrieves content about AI survival instinct and AI emotions. The same direction holds for math reasoning (single-word matches → relevant problem-solving approaches) and for cross-lingual queries (English influence on translated Korean/Turkish queries grows with scale) ([influence-functions](../sources/influence-functions.md)).

### Computational substrate

Two prior bottlenecks limited influence-function scaling: **inverse-Hessian-vector products (IHVPs)** and gradient computation across the full training corpus. The article describes efficient algorithms for both — sufficient to run influence-function analysis on a 52B-parameter model, which the authors frame as the largest scale at which influence functions had then been applied ([influence-functions](../sources/influence-functions.md)).

The same-date paper companion [Studying Large Language Model Generalization with Influence Functions](../sources/studying-large-language-model-generalization-with-influence-functions.md) (2023-08-08, arXiv 2308.03296) names the specific approximation: the **Eigenvalue-corrected Kronecker-Factored Approximate Curvature (EK-FAC)** method, which delivers accuracy comparable to traditional influence-function estimators while making the IHVP computation **orders of magnitude faster**, alongside two gradient-side optimizations — **TF-IDF candidate-sequence filtering** and **query batching**. EK-FAC is the technical substrate that turns influence functions from a small-scale primitive into an instrument usable on then-frontier pretrained transformer LMs ([studying-...](../sources/studying-large-language-model-generalization-with-influence-functions.md)).

### Structural findings

- **Power-law influence distribution.** The right tail of influence magnitudes follows a power law — influence is neither concentrated in a few examples nor uniform ([influence-functions](../sources/influence-functions.md)).
- **Layer localization.** Bottom and top transformer layers carry influence for **detailed wording**; **middle layers** carry influence for **abstract thematic generalization** ([influence-functions](../sources/influence-functions.md)).
- **Cross-lingual generalization.** Influence of English-language training sequences on translated queries strengthens substantially with model scale — i.e., the larger model shares more representational structure across languages ([influence-functions](../sources/influence-functions.md)).

### Stated scope and limitations

- The analysis is performed **only on pretrained models**. The authors flag fine-tuned models — central to alignment work, which uses supervised and reinforcement-learning objectives — as the priority extension ([influence-functions](../sources/influence-functions.md)).
- The connection between influence functions and **mechanistic interpretability** (features, circuits) is unexplored at this stage; the article describes the relationship as "meeting in the middle" between top-down behavioral analysis and bottom-up internal-mechanism analysis ([influence-functions](../sources/influence-functions.md)).
- Whether fine-tuning objectives introduce unexpected behavioral consequences detectable via influence functions is open ([influence-functions](../sources/influence-functions.md)).
- **Order-of-key-phrases robustness gap.** The paper companion reports that **influences decay to near-zero when the order of key phrases in a training example is reversed relative to the query** — a surprising non-robustness in the otherwise abstraction-suggestive picture, and a methodological caveat worth carrying forward when influence functions are used as a downstream attribution instrument ([studying-...](../sources/studying-large-language-model-generalization-with-influence-functions.md)).

## Why this matters for alignment

If model outputs were pure token-level memorization, attribution would be trivial and surface-text search would suffice. The article's evidence that influence shifts toward **abstract conceptual content** with scale implies that **training-data audits cannot rely on string matching** — an output reflecting "AI self-preservation" may be shaped by training data that does not contain those specific tokens. The training-data-search side of the later auditing-tool line ([auditing-hidden-objectives](../sources/auditing-hidden-objectives.md), 2025-03-13) confirms the same direction at a coarser granularity: **semantic search over training data** beat surface search and was the foundation of the winning blue-team strategy in the blind audit.

## Relationship to other methods in the wiki

- **Top-down vs. bottom-up.** Influence functions are a *top-down* method — start from an observable behavior, trace backward to training data. The wiki's [sparse autoencoder](sparse-autoencoders.md) line (founding ingested sources [decomposing-language-models-into-understandable-components](../sources/decomposing-language-models-into-understandable-components.md) and [towards-monosemanticity-decomposing-language-models-with-dictionary-learning](../sources/towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md), both 2023-10-05 — ~58 days after this article) is the complementary *bottom-up* method that decomposes internals into features. The article explicitly frames the two as "meeting in the middle." See [Interpretability](../topics/interpretability.md).
- **Training-data attribution vs. internal-state attribution.** Influence functions attribute outputs to **training data**; named-direction methods ([feature steering](feature-steering.md), [persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md), [model diffing](model-diffing.md)) attribute outputs to **internal activations**. The two answer different questions about the same model.
- **Semantic-search audit cousin.** The [auditing-hidden-objectives](../sources/auditing-hidden-objectives.md) blue-team protocol's training-data-search arm (SAE features vs. semantic search) operationalizes a coarser training-data-attribution lens; the SAE/feature side wins on indirect/concept-level connections, the semantic-search side matches on direct-text discoveries — the same surface-vs-concept axis the headline result of this article documents.
- **Generalization-vs-memorization line.** The "outputs are not pure token-level memorization" claim is the wiki's earliest ingested empirical anchor for the abstract-generalization view that later sources operationalize at different layers — conceptual SAE features in Claude 3 Sonnet ([mapping-mind-language-model](../sources/mapping-mind-language-model.md)), multilingual shared-conceptual-space representation ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md)), persona-space framing of pretrained behavior ([persona-selection-model](../sources/persona-selection-model.md)).

## Open questions

- **Fine-tuning extension.** The article is explicit that influence functions on fine-tuned models — closer to the alignment-relevant regime — is the priority extension. Whether the abstraction-with-scale pattern holds under RLHF / SFT / Constitutional-AI training is not yet ingested.
- **Connection to features and circuits.** The article flags the influence-functions ↔ mechanistic-interpretability bridge as promising but unexplored. The layer-wise localization (middle layers carry abstract themes) is consistent with the SAE-line decision to deploy at middle layers but no formal connection is drawn.
- **Cross-lingual generalization at frontier scale.** The cross-lingual influence-strengthens-with-scale result is shown up to 52B parameters; whether it continues to strengthen at much larger scales is open.

## Sources

- [Tracing Model Outputs to the Training Data](../sources/influence-functions.md) — 2023-08-08, the narrative blog companion (Anthropic /research/ page); the wiki's primary source for the abstraction-with-scale headline, the load-bearing exemplars (shutdown-refusal "continue existing"; math single-word vs. problem-solving; Korean/Turkish cross-lingual), the power-law influence distribution, and the layer-localization finding.
- [Studying Large Language Model Generalization with Influence Functions](../sources/studying-large-language-model-generalization-with-influence-functions.md) — 2023-08-08, same-date arXiv-companion paper (2308.03296); the wiki's primary source for the **EK-FAC** scaling substrate, the IHVP cost reduction, TF-IDF candidate filtering, query batching, the paper-side enumeration of investigation areas, and the **order-of-key-phrases robustness limitation**.

## Related

- Topic: [Alignment](../topics/alignment.md)
- Topic: [Interpretability](../topics/interpretability.md) — cross-cutting; the article positions influence functions as a top-down complement to bottom-up circuit analysis.
- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the bottom-up internal-mechanism complement that begins ~2 months later (2023-10-05).
- Concept: [Alignment audits](alignment-audits.md) — the later auditing-tool line whose training-data-search arm operationalizes a related (coarser) attribution lens.
