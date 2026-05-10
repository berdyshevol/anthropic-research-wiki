---
url: https://www.anthropic.com/research/circuits-updates-august-2024
title: Circuits Updates – August 2024
published: 2024-09-06
fetched: 2026-05-10
category: Interpretability
authors: Jack Lindsey, Hoagy Cunningham, Tom Conerly, Adly Templeton (editor) — Interpretability Evals for Dictionary Learning; Adly Templeton, Tom Conerly, Jack Lindsey, Hoagy Cunningham, Andrew Persic — Interpretability Evals Case Study; Self-explaining SAE Features authors not separately enumerated in fetched excerpt
---

# Circuits Updates – August 2024

Hosted on the Anthropic interpretability team's external venue, the Transformer Circuits Thread (https://transformer-circuits.pub/2024/august-update/index.html). The Anthropic.com page is a pointer to this update.

## Framing

The authors explicitly disclaim research maturity. Readers should treat these findings "like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper." The update collects emerging strands of research expected to be published more thoroughly later, alongside minor findings unlikely to warrant their own paper.

## New Posts

### 1. Interpretability Evals for Dictionary Learning

**Authors:** Jack Lindsey, Hoagy Cunningham, Tom Conerly; edited by Adly Templeton.

**Goal.** Define and validate "quantified autointerpretability" evaluations that score Sparse Autoencoder (SAE) feature quality by asking Claude to predict feature activations from visualization-style evidence. The motivation: evaluating SAE quality with reconstruction loss + L0 sparsity alone leaves the question of whether features are genuinely interpretable.

**Method 1 — Contrastive Eval.** Uses a manually-authored list of 80+ concepts (e.g., "photosynthesis," "sarcasm," "democracy"). For a given feature, the model is shown dataset examples where the feature activates strongly (string fragments with token-level activation scores), then asked to predict which of two contrastive prompts (one matching one concept, one matching another) would activate the feature.

**Method 2 — Sort Eval.** Tests monosemanticity by presenting Claude with two similar features and a single example, asking which feature would activate on that example. Two selection procedures for the feature pair: random pairs, and nearest-neighbor pairs (the harder version, drawn from the same concept neighborhood).

**Validation checks reported:**
- Manual review confirms incorrect guesses tend to reflect genuinely difficult cases rather than methodology failure.
- Chain-of-thought traces show the model reasoning over activation evidence in a sensible way.
- Scores improve monotonically with training tokens and feature count, consistent with SAE quality scaling.
- Metrics correlate with SAE evaluation loss (reconstruction + sparsity).

**Implementation detail.** Features are surfaced to Claude as string fragments with per-token activation scores; the system prompt explains how to read the activation context.

### 2. Interpretability Evals Case Study

**Authors:** Adly Templeton, Tom Conerly, Jack Lindsey, Hoagy Cunningham, Andrew Persic.

**Goal.** Apply the evals from Section 1 to compare SAE training variants at scale.

**SAE variants compared:**
1. **Vanilla** — standard L1-regularized SAE.
2. **TopK** — Gao et al. 2024.
3. **TopK_fixed** — threshold-based variant.
4. **Gated** — Rajamanoharan et al. 2024.
5. **Tanh** — Jermyn et al. 2024.
6. **Jump_relu** — Rajamanoharan et al. 2024 (reproduction unsuccessful in this setup).

**Setup.**
- Medium-sized non-frontier internal language model.
- ~260,000 features per SAE.
- ~400 million training tokens.
- Hyperparameter sweeps over feature count, training tokens, and regularization coefficient.
- Evaluations carried out via Claude 3 Haiku.

**Strategy.** Plot every candidate metric against evaluation loss (reconstruction + sparsity) while varying features or tokens. Keep the metrics that track this signal cleanly. Three metrics survived; the headline finding is that **"sort eval, on randomly selected pairs"** is a reliable single-number measure of feature quality.

**Caveats.** JumpReLU could not be reproduced in their setup; the authors suspect infrastructure or model differences from the original paper rather than a fundamental issue with the variant. Hyperparameters were not exactly replicated from external papers.

### 3. Self-Explaining SAE Features

**Method.** Feed Claude the dataset examples (string fragments + activation scores) where a feature fires, and ask Claude to describe the concept the feature represents. The natural-language explanation can then be fed back into evaluation pipelines (e.g., used as the "concept" side of a contrastive eval) — closing the loop between the activation evidence and a human-readable interpretation.

**Conclusion (as framed in the post).** If Claude can produce explanations from activation evidence that themselves predict feature behavior, the features are likely capturing something interpretable rather than spurious. The technique is presented as a complement to the contrastive/sort-eval methodology in Section 1.

(Section 3 was not fully captured in the fetched HTML; the above is the preserved excerpt. For the full prompts and worked examples, see the source URL.)

## Concepts and entities mentioned

- **Sparse Autoencoders (SAEs)** — primary interpretability tool discussed.
- **Dictionary learning** — the broader paradigm.
- **Quantified autointerpretability** — the evaluation framing introduced here.
- **Contrastive eval** — comparing concept pairs against feature activation evidence.
- **Sort eval** — choosing between two similar features given a single example; both random-pair and nearest-neighbor variants.
- **Monosemanticity** — single-meaning features; the property sort eval is designed to probe.
- **Self-explaining features** — Claude generating natural-language descriptions of SAE features from their activation evidence.
- **SAE variants:** Vanilla / TopK / TopK_fixed / Gated / Tanh / Jump_relu.
- **Shrinkage**, **auxiliary loss** — SAE training-time mechanisms referenced.
- **Claude 3 Haiku** — the evaluator model used in the case study.
- **Reconstruction + sparsity (L0)** — the SAE evaluation loss against which interpretability metrics were correlated.

## Open questions and limitations

The post does not contain a formal limitations section. Caveats noted inline:
- Evals measure only one notion of interpretability — the authors call it a "nebulous concept" and recommend a diverse evaluation suite.
- The 80+ concept list for contrastive eval is described as a "rough first-pass effort."
- JumpReLU reproduction failed in this infrastructure; cause is suspected to be setup-specific.
- Results are on a medium-sized non-frontier model; generalization to frontier-scale SAEs is not claimed.
