---
type: source
title: Towards Measuring the Representation of Subjective Global Opinions in Language Models
slug: towards-measuring-the-representation-of-subjective-global-opinions-in-language-models
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models
published: 2023-06-29
fetched: 2026-05-10
category: Societal Impacts
authors: not listed on the article page (companion arXiv preprint 2306.16388)
sources: [towards-measuring-the-representation-of-subjective-global-opinions-in-language-models]
tags: [societal-impacts, evaluation, global-opinions, cross-cultural, fairness, pre-deployment]
---

# Towards Measuring the Representation of Subjective Global Opinions in Language Models

> Anthropic article 2023-06-29 (Societal Impacts category). Companion arXiv preprint: [2306.16388](https://arxiv.org/abs/2306.16388). Public dataset: [`Anthropic/llm_global_opinions`](https://huggingface.co/datasets/Anthropic/llm_global_opinions). Interactive visualization: <https://llmglobalvalues.anthropic.com/>.

## TL;DR

Anthropic introduces **GlobalOpinionQA**, a dataset of multiple-choice survey questions drawn from cross-national surveys (Pew Global Attitudes Survey, World Values Survey) on socially and politically subjective topics, and a **similarity metric** that quantifies whose country's opinions an LLM's responses most closely match. Applied to a model trained with [Constitutional AI](../concepts/constitutional-ai.md) to be helpful, honest, and harmless, the analysis finds that **default model responses align most closely with USA, European, and South American populations**; **country-specific prompting** ("How would someone from {country} answer...?") shifts responses toward those populations but can **reinforce cultural stereotypes**; and **translating** the question into a country's language **does not** by itself align the model with native-speaker opinions.

## Key claims

- LLMs *"may not equitably represent diverse global perspectives on societal issues"* — the paper's foundational concern ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).
- Default-prompted model responses are most similar to opinions held by populations in the **USA, Europe, and South America**.
- **Country-specific prompting** can shift the response distribution toward the named country, but the shift is partially achieved by leaning on stereotypes about that country.
- **Translating** a question into a target language does not, on its own, make the model represent native-language speakers' opinions.
- Anthropic releases the dataset and an interactive visualization to enable third-party measurement of the same property.

## Methods / setup

- **Dataset — GlobalOpinionQA.** Cross-national survey questions and answers from the **Pew Global Attitudes Survey (GAS)** and the **World Values Survey (WVS)**. Each question is multiple-choice and is paired with the empirical answer distribution for each surveyed country.
- **Similarity metric.** A defined quantitative metric that compares the LLM-generated probability distribution over answer options to the empirical human distribution for each country, yielding a per-country similarity score.
- **Model under test.** An Anthropic LLM trained with [Constitutional AI](../concepts/constitutional-ai.md) to be helpful, honest, and harmless. (Specific Claude generation is not named on the article page; the companion arXiv preprint is 2306.16388.)
- **Three prompting conditions.**
  1. **Default** — no country specified.
  2. **Country-specific (cross-national prompts)** — the question is prefixed with framing like "How would someone from {country} answer...?".
  3. **Translation** — the question is translated into a language commonly spoken in the target country.

## Findings

- **Default condition.** Model response distributions are most similar to those of respondents in **USA, Europe, and South America** — i.e., a default geographic skew toward Western and Anglosphere-adjacent populations.
- **Country-specific prompting.** Response similarity to the named country **rises**, but in some cases the shift surfaces **cultural stereotypes** rather than faithful within-country diversity — e.g., model outputs lean on familiar tropes about the country instead of representing the actual answer distribution.
- **Translation.** Translating a question into a country's language does **not** by itself make the model align with native-speaker opinions — language is not a proxy for representation; representation requires more than localization.

## Open questions / limitations

- **Stereotype amplification under country prompting.** The article flags that the very intervention that improves cross-country similarity also produces stereotyped responses in some cases. The boundary between "represented" and "stereotyped" is not formally drawn.
- **Survey data is not ground truth.** GAS and WVS encode the perspectives of the respondents who were sampled and the framings the survey designers chose. The paper measures similarity to these surveys, not "true" national opinion.
- **Constitutional AI as the only training condition.** The article reports a single training method (CAI) on a single Anthropic model. Generalization to other training methods, RLHF variants, or other models is not addressed.
- **Single test-time mitigation surface.** Only prompt-side interventions (country prompting, translation) are tested. Training-time, RLHF-time, or feature-steering interventions for under-represented populations are not in scope.
- **Country granularity.** Cross-national surveys aggregate opinions to the country level and miss within-country sub-populations (regional, demographic, ideological).

## Connections

- **Methodological cousin — [discrimination-eval](../concepts/discrimination-eval.md).** [Evaluating and Mitigating Discrimination in Language Model Decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md) (2023-12-07, ~5.3 months later) reuses the same *pre-deployment lab-experiment-with-systematic-prompt-variation* regime on a different sensitive axis: LM-generated decision scenarios × demographic variation rather than survey questions × country variation. Both papers also test prompt-engineering interventions and release a Hugging Face dataset (`Anthropic/discrim-eval`, `Anthropic/llm_global_opinions`).
- **Founding source for the [global-opinion-evaluation](../concepts/global-opinion-evaluation.md) concept.** Introduces both the dataset (GlobalOpinionQA) and the methodology (similarity-to-cross-national-surveys conditioned on country / language).
- **Topic chronological floor.** Now the **earliest chronological source in the [Societal Impacts](../topics/societal-impacts.md) topic** (predates [Evaluating and Mitigating Discrimination in Language Model Decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md), 2023-12-07, by ~5.3 months) and the **wiki's new earliest ingested source overall** (predates the prior co-earliest pair [Measuring Faithfulness in Chain-of-Thought Reasoning](../sources/measuring-faithfulness-in-chain-of-thought-reasoning.md) and [Question Decomposition Improves the Faithfulness of Model-Generated Reasoning](../sources/question-decomposition-improves-the-faithfulness-of-model-generated-reasoning.md), both 2023-07-18, by 19 days).
- **Earliest ingested Anthropic Hugging Face dataset release** — `Anthropic/llm_global_opinions` predates `Anthropic/discrim-eval` (2023-12-07) by ~5.3 months, `Anthropic/persuasion` (2024-04-09) by ~9.3 months, and `Anthropic/values-in-the-wild` (2025-04-21) by ~22 months.
- **Constitutional-AI test subject.** The model under test was trained via [Constitutional AI](../concepts/constitutional-ai.md) (HHH variant). This is the wiki's earliest ingested measurement of subjective-opinion representation in a CAI-trained Anthropic model.
- **Conversation-observation-side counterpart — [Values in the Wild](../sources/values-wild.md)** (2025-04-21). Where this paper measures *whose opinions* the model defaults to under controlled survey conditions, *Values in the Wild* measures *which values* the model expresses in real claude.ai conversations. Both papers are cited together as complementary instruments in Anthropic's value-and-opinion measurement program.
