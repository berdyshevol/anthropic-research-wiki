---
url: https://www.anthropic.com/research/influence-functions
title: Tracing Model Outputs to the Training Data
published: 2023-08-08
fetched: 2026-05-10
category: Alignment
authors: not listed (companion arXiv paper "Studying Large Language Model Generalization with Influence Functions")
---

# Tracing Model Outputs to the Training Data

## TL;DR

This research demonstrates how to scale influence functions — a statistical technique for identifying which training examples most affect a model's outputs — to large language models up to 52 billion parameters. The analysis reveals that larger models generalize from training data in increasingly abstract ways rather than through surface-level token matching. The work pairs with a companion arXiv paper, "Studying Large Language Model Generalization with Influence Functions."

## Category

Alignment Research / Interpretability

## Key claims

- Influence functions can be efficiently scaled to identify which training examples contribute most to specific model outputs.
- Larger models show more abstract patterns of generalization compared to smaller models.
- Model outputs do not appear to result from pure memorization at the token level.
- Influence follows a power-law distribution: some training data disproportionately shapes outputs.
- Influence is often localized to specific network layers, with different layers handling different abstraction levels.
- Cross-lingual generalization strengthens significantly with model scale.

## Methods / setup

- Applied influence functions — a "counterfactual" statistical technique — to pretrained transformer LMs of varying sizes: 810M, 6.4B, 22B, and 52B parameters.
- Developed efficient algorithms addressing two computational bottlenecks: inverse-Hessian-vector products (IHVPs) and gradient computation across training examples.
- Analyzed influence on diverse model outputs including:
  - Shutdown refusal ("continue existing") prompts.
  - Chain-of-thought reasoning examples.
  - Multilingual queries (English vs. Korean and Turkish translations).
- Used heatmap analysis to measure layer-wise influence distribution.
- Compared influential sequences in English against translated versions for cross-lingual analysis.

## Findings

- **Scaling abstraction.** Smaller models identified influential sequences sharing surface-level tokens (e.g., "continue existing"); larger models found conceptually related content (survival instinct, AI emotions).
- **Math reasoning divergence.** The 810M model flagged semantically unrelated sequences that shared a single word; the 52B model identified relevant problem-solving approaches.
- **Cross-lingual influence.** Influence of English-language sequences on translated queries increased substantially with model scale.
- **Power-law distribution.** Influence follows a power law rather than concentrating in a handful of examples or spreading uniformly.
- **Layer localization.** Bottom and top layers capture detailed wording; middle layers handle abstract thematic generalization.

## Open questions / limitations

- Research focused exclusively on pretrained models. Authors flag extending this to fine-tuned models as a priority, given that alignment work involves supervised and reinforcement-learning objectives.
- The connection between influence functions and mechanistic interpretability remains unexplored but promising.
- Whether fine-tuning objectives introduce unexpected behavioral consequences traceable via influence functions is left for future work.

## Named concepts / techniques

- **Influence functions** — statistical technique that approximates how a model's output would change if a particular training example were added or removed.
- **Counterfactual analysis** — evaluating how models would change if training data were modified.
- **Inverse-Hessian-vector product (IHVP)** — computationally expensive operation that limited previous influence-function scaling.
- **Power-law distribution** — pattern observed in the magnitude of influence across training data.
- **Cross-lingual influence** — generalization patterns across languages.
- **Chain-of-thought reasoning** — model behavior of producing intermediate reasoning steps.
- **Mechanistic interpretability** — bottom-up approach studying individual units and circuits (e.g., induction heads).
- **Top-down interpretability** — starting with observable behaviors and tracing them to underlying mechanisms.

## Named products / projects / people / organizations

- **Anthropic** — publisher.
- **Claude** (implicit, via Anthropic's model lineage).
- **Transformer Circuits** — referenced mechanistic-interpretability program.

## Other key takeaways

- The work bridges bottom-up mechanistic interpretability and top-down behavioral analysis — "meeting in the middle."
- Evidence suggests LLMs develop sophisticated abstract concepts rather than merely recombining memorized sequences.
- Understanding generalization patterns has implications for forecasting AI capabilities and for approaches to aligning AI systems.
- Layer-wise localization of influence suggests pathways toward connecting influence analysis with neuron-level circuit analysis.
