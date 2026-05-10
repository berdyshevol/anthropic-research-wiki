---
url: https://www.anthropic.com/research/open-source-circuit-tracing
title: Open-sourcing circuit tracing tools
published: 2025-05-29
fetched: 2026-05-10
category: Interpretability
authors: Michael Hanna, Mateusz Piotrowski (Anthropic Fellows); mentored by Emmanuel Ameisen and Jack Lindsey; collaboration with Decode Research (Johnny Lin, Curt Tigges)
---

# Open-sourcing circuit tracing tools

## Summary

Anthropic released an open-source library enabling researchers to generate and analyze **attribution graphs** that reveal internal reasoning steps in large language models. The tools support popular open-weight models (Gemma-2-2b, Llama-3.2-1b) and include an interactive frontend hosted by Neuronpedia.

## Key claims

- Attribution graphs "partially reveal the steps a model took internally to decide on a particular output."
- Current AI understanding "lags far behind the progress we're making in AI capabilities."
- The tools lower barriers for community-led model interpretability research.

## Methods

- Generate attribution graphs via a circuit-tracing methodology.
- Interactive visualization and annotation capabilities.
- Feature value modification to test hypotheses about model behavior (intervention).
- Built on transcoders trained via Google DeepMind's GemmaScope project.

## Findings / demonstrations

The team demonstrated applications including:
- Multi-step reasoning analysis in Gemma-2-2b and Llama-3.2-1b.
- Multilingual representation studies.
- Examples and analysis provided in an accompanying demo notebook.

## Tools and products

- **circuit-tracer library** — GitHub: safety-research/circuit-tracer
- **Neuronpedia interface** — neuronpedia.org/gemma-2-2b/graph
- Supported models: Gemma-2-2b, Llama-3.2-1b

## Collaborators and authors

- **Project leaders:** Michael Hanna, Mateusz Piotrowski (Anthropic Fellows)
- **Mentors:** Emmanuel Ameisen, Jack Lindsey
- **Decode Research:** Johnny Lin (Neuronpedia lead), Curt Tigges (Science lead/director)

## Related Anthropic research referenced

- "Tracing the thoughts of a large language model" (foundational interpretability paper this builds on)
- GemmaScope (Google DeepMind transcoder project)
- Anthropic Fellows program
- Decode Research / Neuronpedia

## Limitations / open questions

- Attribution graphs only **partially** reveal internal steps — they are an interpretability lens, not ground truth about computation.
- Tools currently target small open-weight models; scaling to frontier models is not addressed.
- Methodology is research-stage; user experience and analysis depend on community contributions.
