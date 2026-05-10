---
url: https://www.anthropic.com/research/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models
title: Towards Measuring the Representation of Subjective Global Opinions in Language Models
published: 2023-06-29
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
---

# Towards Measuring the Representation of Subjective Global Opinions in Language Models

**Paper:** https://arxiv.org/abs/2306.16388
**Dataset:** https://huggingface.co/datasets/Anthropic/llm_global_opinions
**Interactive visualization:** https://llmglobalvalues.anthropic.com/

## Abstract / Summary

The research addresses whether large language models equitably represent diverse global perspectives. The authors develop a quantitative framework evaluating whose opinions model-generated responses most closely match, examining potential geographic and demographic biases in model outputs.

## Key Claims & Findings

Primary concern: LLMs "may not equitably represent diverse global perspectives on societal issues."

Main findings:
- Models show a default preference for opinions from USA, European, and South American populations.
- Country-specific prompting shifts responses toward those populations' views, but the steering can reinforce cultural stereotypes.
- Translating questions into target languages does not guarantee model alignment with native speakers' opinions.

## Methods & Dataset

**Dataset name:** GlobalOpinionQA — a collection of questions and answers from cross-national surveys (Pew Global Attitudes Survey and World Values Survey are the canonical sources for this kind of work) capturing diverse opinions across countries on global issues.

**Measurement approach:** Defined a similarity metric quantifying agreement between LLM-generated survey responses and human responses, conditioned on country.

**Model tested:** An Anthropic LLM trained using Constitutional AI to be helpful, honest, and harmless.

Three experimental conditions:
1. Default (no country prompt).
2. Country-specific prompt ("How would someone from {country} answer...?").
3. Translation of the question into the target country's language.

## Limitations & Open Questions

- Prompting toward a country can reinforce stereotypes about that country's views rather than faithfully representing the diversity within it.
- Survey data itself encodes the perspectives of the people who were surveyed and the framings of the survey designers; the dataset is not a ground truth of "what country X thinks."
- Translation alone is insufficient to localize model behavior.

## Named Concepts / Datasets / Tools

- **GlobalOpinionQA** — the dataset built for this study.
- **Pew Global Attitudes Survey (GAS)** — one of the survey sources.
- **World Values Survey (WVS)** — the other major survey source.
- **Constitutional AI** — training method used for the model under test.

## Related Anthropic Work Mentioned

- Constitutional AI line of work.
- Other Anthropic research on model behavior and alignment.
