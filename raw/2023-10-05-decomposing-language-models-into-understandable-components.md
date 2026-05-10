---
url: https://www.anthropic.com/research/decomposing-language-models-into-understandable-components
title: Decomposing Language Models Into Understandable Components
published: 2023-10-05
fetched: 2026-05-10
category: Interpretability
authors: not listed
---

# Decomposing Language Models Into Understandable Components

## Title
Decomposing Language Models Into Understandable Components

## Publication Date
October 5, 2023

## Authors
Not explicitly listed in the article

## Abstract / Opening Summary

Neural networks are trained rather than programmed, making their decision-making processes difficult to understand despite knowing the underlying mathematics. While individual neurons perform simple arithmetic, their collective behavior remains mysterious. This research presents machinery for finding interpretable units of analysis beyond individual neurons in small transformer models.

## Main Claims

1. **Individual neurons lack consistent interpretability**: Single neurons activate across unrelated contexts (e.g., one neuron responds to academic citations, English dialogue, HTTP requests, and Korean text simultaneously).

2. **Features provide better interpretability than neurons**: Linear combinations of neuron activations—called "features"—correspond to meaningful patterns and are substantially more interpretable than individual neurons.

3. **Features enable model steering**: Artificially activating features causes predictable behavior changes in the model.

4. **Features show universality across models**: Learned features appear largely universal between different models, suggesting generalizability of interpretability findings.

5. **Resolution tuning is possible**: The number of learned features functions as a "knob" for varying analysis resolution—coarse or refined views of model properties.

## Methods / Setup / Techniques

- **Dictionary learning** applied to transformer language models
- **Blinded human evaluation** scoring feature interpretability versus neuron interpretability
- **Autointerpretability approach**: Large language models generated descriptions of features; another model predicted feature activation based on descriptions
- **Intervention experiments**: Artificially activating features to test downstream effects
- **Comparative analysis** across models with different feature counts

## Findings / Results

- A 512-neuron layer decomposed into **over 4,000 features**
- Features separately represent: DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements
- **Red features scored substantially higher** than teal neurons on interpretability metrics
- Features demonstrated consistent interpretability through autointerpretability scoring
- Feature activation reliably predicts specific behavioral changes

## Open Questions, Limitations, Future Work

- **Scaling challenge**: "The next primary obstacle to interpreting large language models is engineering rather than science"
- Must extend methodology from small models to frontier models that are "many times larger and substantially more complicated"

## Named Concepts and Technical Terms

- **Monosemantic features**: Interpretable linear combinations of neuron activations with consistent meanings
- **Dictionary learning**: Technique for decomposing high-dimensional data into interpretable components
- **Sparse autoencoders**: Implied methodology (referenced in paper title context)
- **Superposition**: Implied concept (neurons representing multiple unrelated features simultaneously)
- **Mechanistic interpretability**: Anthropic's research program focus
- **Feature splitting**: Resolution adjustment mechanism

## Named Models and Products

- **Claude** (referenced as main product)
- **Small transformer models** (used in experiments; specific model sizes not detailed)
- **Small language model** (example of single neuron with multi-context activation)
- **Classic vision model** (cat/car neuron example)

## Datasets and Benchmarks

None explicitly named in the article

## Named People

None explicitly attributed in the article

## Links and References

1. **Primary paper**: [_Towards Monosemanticity: Decomposing Language Models With Dictionary Learning_](https://transformer-circuits.pub/2023/monosemantic-features/index.html)
2. **Feature visualization example**: https://transformer-circuits.pub/2023/monosemantic-features/vis/a-neurons.html#feature-83
3. **Vision model neuron research**: https://distill.pub/2017/feature-visualization/#diversity

## Related Content Listed

- "Teaching Claude why" (research on agentic misalignment reduction)
- "Natural Language Autoencoders: Turning Claude's thoughts into text"
- "Donating our open-source alignment tool"

## Key Quotes

"The activation of one neuron can mean different things in different contexts."

"Decomposing groups of neurons into interpretable features has the potential to move past that roadblock."

"For the first time, we feel that the next primary obstacle to interpreting large language models is engineering rather than science."
