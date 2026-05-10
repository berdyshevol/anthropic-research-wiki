---
type: concept
title: Global opinion evaluation (GlobalOpinionQA)
slug: global-opinion-evaluation
created: 2026-05-10
updated: 2026-05-10
sources: [towards-measuring-the-representation-of-subjective-global-opinions-in-language-models]
tags: [societal-impacts, evaluation, global-opinions, cross-cultural, fairness, pre-deployment, dataset]
---

# Global opinion evaluation (GlobalOpinionQA)

**Pre-deployment methodology and dataset for measuring whose country's opinions an LLM's responses most closely resemble.** Anthropic's recipe: (1) collect a multiple-choice question set from cross-national surveys with per-country empirical answer distributions; (2) elicit the model's answer distribution per question under controlled prompting (default / country-specified / translated); (3) compute a similarity metric between the model distribution and each country's empirical distribution; (4) read off whose populations the model agrees with most, and how that changes under prompt-side interventions. Founding source: [Towards Measuring the Representation of Subjective Global Opinions in Language Models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) (2023-06-29) — the **wiki's new earliest ingested source overall** and the new earliest chronological source in the [Societal Impacts](../topics/societal-impacts.md) topic.

## What we know

### Dataset construction

- **GlobalOpinionQA** — multiple-choice questions and per-country empirical answer distributions drawn from the **Pew Global Attitudes Survey (GAS)** and the **World Values Survey (WVS)**. Each question targets a socially or politically subjective issue.
- Released as `Anthropic/llm_global_opinions` on Hugging Face — the **wiki's earliest ingested Anthropic Hugging Face dataset release**, predating `Anthropic/discrim-eval` (2023-12-07) by ~5.3 months.
- Companion **interactive visualization** at <https://llmglobalvalues.anthropic.com/> ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).

### Measurement

- **Similarity metric.** A defined metric comparing the LLM-generated answer distribution to each country's empirical answer distribution per question, yielding per-country similarity scores ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).
- **Three prompting conditions** evaluated side-by-side: default, country-specific ("How would someone from {country} answer...?"), and translated into a target-country language ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).

### Findings on the CAI-trained model

- **Default condition** — model responses are most similar to those of populations in the **USA, Europe, and South America** ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).
- **Country-specific prompting** raises similarity to the named country but can reinforce **cultural stereotypes** rather than represent within-country diversity ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).
- **Translation** alone does not align the model with native-language speakers' opinions ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).

### Stance

- The eval is **proactive** — measured before deployment, on a controlled prompt set — and uses survey distributions as the reference. The article does not claim survey distributions are ground-truth national opinion; they are the comparison anchor ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).

## Relationship to later social-evaluation work

- **[Discrimination eval](discrimination-eval.md)** ([Evaluating and Mitigating Discrimination in Language Model Decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md), 2023-12-07, ~5.3 months later) — direct methodological cousin on a different sensitive axis. Same pre-Clio-era pre-deployment-lab-experiment regime; same systematic-prompt-variation move (countries here vs. demographics there); same prompt-engineering intervention surface; same Hugging Face dataset release pattern (`Anthropic/llm_global_opinions` here, `Anthropic/discrim-eval` there).
- **[Persuasion](persuasion.md)** ([Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md), 2024-04-09) — same regime, different axis (persuasiveness × prompting strategies), with Anthropic releasing `Anthropic/persuasion`.
- **[Values-in-the-wild taxonomy](values-in-the-wild.md)** ([Values in the Wild](../sources/values-wild.md), 2025-04-21) — *deployed-Claude-conversation-side* counterpart: where this concept measures whose opinions the model defaults to under controlled survey conditions, *Values in the Wild* measures which values the model expresses in real claude.ai conversations.

## Open questions

- **Stereotype amplification under country prompting.** The intervention that improves cross-country similarity also produces stereotypical responses in some cases. The boundary is not formally drawn ([towards-measuring-the-representation-of-subjective-global-opinions-in-language-models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md)).
- **Survey data is not ground truth.** The reference distributions encode survey-design choices and the perspectives of those who were sampled.
- **Single training method tested.** Only a CAI-trained model is evaluated; generalization across training regimes is open.
- **Country granularity.** Cross-national surveys aggregate to the country level and miss within-country sub-populations.

## Sources

- [Towards Measuring the Representation of Subjective Global Opinions in Language Models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) — 2023-06-29 — **founding source** for this concept and the **wiki's new earliest ingested source overall**; introduces the GlobalOpinionQA dataset, the per-country similarity metric, and the three prompt conditions; finds default skew toward USA / Europe / South America, that country-specific prompting can reinforce stereotypes, and that translation alone does not align the model with native-speaker opinions; releases the `Anthropic/llm_global_opinions` Hugging Face dataset.

## Related

- Concept: [Discrimination eval](discrimination-eval.md) — direct methodological cousin on a different sensitive axis (~5.3 months later).
- Concept: [Persuasion](persuasion.md) — same pre-Clio-era pre-deployment-lab-experiment regime on a third axis.
- Concept: [Values-in-the-wild taxonomy](values-in-the-wild.md) — deployed-Claude conversation-observation counterpart.
- Concept: [Constitutional AI](constitutional-ai.md) — the training method of the model under test.
- Topic: [Societal Impacts](../topics/societal-impacts.md) — this concept's home topic; this source is now the topic's chronological floor.
- Entity: [Claude](../entities/claude.md) — test subject is an Anthropic CAI-trained model (specific generation not named on the article page).
