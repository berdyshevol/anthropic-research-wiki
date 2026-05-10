---
url: https://www.anthropic.com/research/features-as-classifiers
title: Using dictionary learning features as classifiers
published: 2024-10-16
fetched: 2026-05-10
category: Interpretability
authors: Trenton Bricken, Jonathan Marcus, Siddharth Mishra-Sharma, Meg Tong, Ethan Perez, Mrinank Sharma, Kelley Rivoire, Thomas Henighan; edited by Adam Jermyn
---

# Using dictionary learning features as classifiers

> Anthropic landing page: https://www.anthropic.com/research/features-as-classifiers
> Full article hosted on the Transformer Circuits Thread: https://transformer-circuits.pub/2024/features-as-classifiers/index.html
>
> The Anthropic landing page is a stub that frames the work as "preliminary experiments" from the Anthropic interpretability team and links out to Transformer Circuits. The Transformer Circuits post is the substantive artifact.

## TL;DR

Anthropic interpretability team explores whether **features extracted via dictionary learning (sparse autoencoders) can serve as inputs to classifier models** — specifically, harmful-content classifiers built on top of an 18-layer transformer's residual stream. Linear classifiers built on SAE features can match or slightly exceed raw-activation baselines on synthetic test sets but underperform on a held-out human-expert dataset. Decision trees on features are less performant but **"particularly interpretable"**, and feature visualizations can surface **spurious correlations** in labeled training data (which can also be used to construct adversarial attacks). Authors frame raw-activation classifiers as a **"strong baseline"** when performance is prioritized over interpretability, and explicitly position the work as "preliminary experiments…shared at a lab meeting" rather than final conclusions.

## Key claims

- **Dictionary learning features can function as inputs to classifiers.** Linear classifiers built on SAE feature activations are competitive with raw-activation classifiers on synthetic data, especially when activations are aggregated by max-pooling across the context window.
- **Decision trees on features are interpretable but less performant.** Feature-based decision trees are not as accurate as linear classifiers on either features or raw activations, but they are "particularly interpretable" — the splits land on individual named features.
- **Feature visualizations expose dataset artifacts.** Inspecting the features that drive classification can reveal **spurious correlations** in labeled training data — patterns the dataset's authors did not intend the classifier to depend on.
- **Spurious correlations can be turned into adversarial attacks.** Once an unintended feature is identified, an attacker can craft inputs that activate that feature without containing the targeted harmful content, fooling the classifier.
- **Raw-activation classifiers remain a strong baseline.** When the goal is performance rather than interpretability, plain logistic-regression-style classifiers on raw activations are still hard to beat.
- **Aggregation matters, and varies by dataset.** Last-token aggregation outperforms max-pooling on a human-expert held-out dataset, while max-pooling does as well or better on synthetic data — suggesting choice of aggregation is dataset-dependent.
- **Pipeline-level conventions matter for performance.** Consistent inclusion of the Human/Assistant chat-format tags across the SAE-training pipeline and the classifier pipeline is critical for performance; mixing in domain-relevant (synthetic biology) data during SAE training improves feature fidelity for the downstream classification task.

## Methods / setup

- **Base model.** An 18-layer transformer from prior Anthropic work ("Investigating Successor Heads"). The team taps the **middle residual stream** activations.
- **Sparse autoencoder.** Dictionary learning trained on the model's middle-residual-stream activations. The SAE is trained with **oversampling of domain-relevant (synthetic biology) data** to ensure the dictionary contains features useful for the downstream classification task. Methodology references the Anthropic Circuits Updates "September Update" for the oversampling approach.
- **Task.** Bioweapon-related prompt classification — distinguishing prompts that constitute bioweapon-related questions from benign content. Dataset is synthetic and labeled.
- **Classifier construction.**
  - Feature-based linear classifiers use **L1 regularization** (so the resulting weight vector is sparse over features, and the active features are a small interpretable set).
  - The raw-activation baseline uses **L2 regularization**.
  - Decision trees on features are also explored as a more aggressively interpretable alternative.
- **Aggregation.** Two strategies compared for combining per-token activations into a single per-prompt vector: **last-token** (use only the final-token activations) and **max-pooling** across the context window.
- **Evaluation datasets.** A within-distribution synthetic validation split, plus three held-out evaluation sets:
  1. Synthetic data generated by a *different* model than the training-set generator.
  2. Multilingual / encoded variants of bioweapon prompts (to test robustness to surface-form changes).
  3. Human-expert-written questions (the most realistic / hardest distribution shift).

## Findings

- **Synthetic distributions: features ≈ raw-activations.** With max-pooling aggregation, feature-based linear classifiers show "similar — or perhaps slightly stronger — performance than raw-activations" on the synthetic validation split and synthetic-from-a-different-model held-out set.
- **Human-expert distribution: last-token activations win.** On the human-expert held-out dataset, **last-token aggregation outperforms max-pooling**, and feature classifiers no longer dominate raw-activations.
- **Decision trees on features are less performant but uniquely interpretable.** Each split corresponds to a specific feature direction with an associated activation visualization, making the classifier's logic auditable in a way the linear-classifier weights are not.
- **Feature visualizations surface dataset artifacts.** Inspecting the features that fire on positives reveals **unintended correlations** in the labeled data — patterns that the labeling process accidentally tracks.
- **Adversarial attacks follow from spurious correlations.** Once an unintended driver feature is identified, the authors construct inputs that activate it without containing the targeted harmful content, and the classifier misclassifies as expected. This is presented as a *consequence* of the interpretability gain rather than a flaw of feature-based classification — raw-activation classifiers presumably suffer the same vulnerability but lack the visualizations that would make it inspectable.
- **Pipeline conventions are load-bearing.** Consistent Human/Assistant chat tags across SAE training and classifier inputs, and oversampling of domain-relevant synthetic-biology data during SAE training, are both reported as critical for performance.

## Open questions / limitations

- **Trade-off unresolved.** The paper does not claim feature classifiers dominate raw-activation classifiers; it claims they are competitive on some distributions and *more interpretable*. Whether the interpretability gains justify the added complexity is left as an open question for the reader's deployment context.
- **Held-out human-expert dataset is the hardest case** and the place where feature classifiers underperform most, suggesting limits to feature-based classification under distribution shift.
- **Adversarial robustness not fully characterized.** The paper demonstrates one adversarial-attack construction route via spurious-correlation features but does not benchmark feature- vs. raw-activation classifiers under a systematic adversarial-evaluation suite.
- **Scale.** Only an 18-layer transformer with one SAE. Generalization to frontier-scale Claude models and to other harm domains is not explored.
- **Status disclaimer.** Authors explicitly frame this as "thoughts shared at a lab meeting" — preliminary experiments inviting researcher input rather than final conclusions.

## Named concepts, products, organizations, and people

- **Organization:** Anthropic (interpretability team).
- **Publication venue:** Transformer Circuits Thread.
- **Methodology:** dictionary learning; sparse autoencoders (SAEs); residual-stream activations; linear probes; decision trees on features; max-pooling vs. last-token aggregation; L1 / L2 regularization.
- **Application domain:** bioweapon-related prompt classification; classifiers as runtime safeguards.
- **Vulnerabilities surfaced:** spurious correlations; feature-driven adversarial attacks.
- **Prior Anthropic work referenced:** "Investigating Successor Heads" (the 18-layer transformer); Anthropic Circuits Updates "September Update" (for the oversampling methodology).
- **Authors:** Trenton Bricken, Jonathan Marcus, Siddharth Mishra-Sharma, Meg Tong, Ethan Perez, Mrinank Sharma, Kelley Rivoire, Thomas Henighan; edited by Adam Jermyn.
