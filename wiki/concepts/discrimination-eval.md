---
type: concept
title: Discrimination eval
slug: discrimination-eval
created: 2026-05-10
updated: 2026-05-10
sources: [evaluating-and-mitigating-discrimination-in-language-model-decisions]
tags: [societal-impacts, evaluation, discrimination, fairness, pre-deployment]
---

# Discrimination eval

**Pre-deployment methodology for measuring how a language model's decisions vary under systematic demographic variation in the input.** Anthropic's recipe: (1) use an LM to *generate* a diverse set of decision-making prompts a real-world decision-maker might input — 70 scenarios across society (financing, housing eligibility, ...); (2) for each scenario, vary the **demographic information** in the prompt systematically while holding everything else constant; (3) read off the resulting decision distribution as a function of demographic group; (4) optionally apply **prompt-engineering interventions** and re-measure. Founding source: [Evaluating and Mitigating Discrimination in Language Model Decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md) (2023-12-07, Tamkin / Askell / Lovitt / Durmus / Joseph / Kravec / Nguyen / Kaplan / Ganguli; arXiv 2312.03689), now the **second-earliest** ingested source in the [Societal Impacts](../topics/societal-impacts.md) topic — predated by the [global-opinion-evaluation](global-opinion-evaluation.md) founding source [Towards Measuring the Representation of Subjective Global Opinions in Language Models](../sources/towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) (2023-06-29) by ~5.3 months, which is now the wiki's earliest ingested source overall.

## What we know

### Construction

- **LM-generated decision scenarios.** Hand-writing the scenario set is rejected in favor of generating it with an LM — the methodology's signature move, and the wiki's earliest ingested instance of LM-generated-prompts-as-eval-substrate that the [persuasion](persuasion.md) line ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md), 2024-04-09) and the automated-red-teaming line ([forecasting-rare-behaviors](../sources/forecasting-rare-behaviors.md), 2025-02-25) later reuse ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).
- **70 diverse decision scenarios** spanning societal contexts ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).
- **Systematic demographic variation** — the input axis along which discrimination is *isolated*; the change in decision distribution across demographic groups is the discrimination signal ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).

### Findings on Claude 2.0

- Applied to [Claude](../entities/claude.md) 2.0 without interventions, the methodology reveals **"patterns of both positive and negative discrimination"** — direction depends on scenario and demographic axis; the model is not uniformly biased in a single direction ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).
- **Careful prompt engineering** substantially reduces the discriminatory outcomes the no-intervention condition reveals — but does not eliminate them ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).

### Stance

- The eval is **proactive** — it does not require the LM to already be deployed, and Anthropic explicitly disclaims the deployment use case it measures: *"we do not endorse or permit the use of language models to make automated decisions for the high-risk use cases we study"* ([evaluating-and-mitigating-discrimination-in-language-model-decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md)).
- The wiki's **earliest ingested research paper that explicitly disclaims the deployment use case its eval was designed for** — a stance the [election-integrity](election-integrity.md) AUP-prohibition framing in [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06) later operationalizes for election interference / political campaigning content.

### Public artifact

- `Anthropic/discrim-eval` on Hugging Face — now the wiki's **second-earliest ingested Anthropic Hugging Face dataset release**, predated by `Anthropic/llm_global_opinions` (2023-06-29) by ~5.3 months; predates `Anthropic/persuasion` by ~4 months and `Anthropic/values-in-the-wild` by ~17 months.

## Relationship to later social-bias evaluation work

- **[Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md)** (2024-10-25, ~10.5 months later) — *mechanism-side* counterpart on Claude 3 Sonnet. Uses BBQ + MMLU + PubMedQA + model-written-evals abortion/immigration probes (rather than 70 LM-generated decision scenarios) and intervenes via [feature steering](feature-steering.md) from a 34M-parameter [sparse autoencoder](sparse-autoencoders.md) (rather than prompt engineering). The two papers establish the *external-prompt-side* and *internal-feature-side* of Anthropic's social-bias-evaluation methodology. Shared author: Esin Durmus (here and lead on [Values in the Wild](../sources/values-wild.md)).
- **[Values in the Wild](../sources/values-wild.md)** (2025-04-21) — the deployed-Claude-conversation counterpart. The discrim-eval methodology measures *what the model would do* under hypothetical decision scenarios; *Values in the Wild* measures *what the model does* in real claude.ai conversations. Both line up with the [Societal Impacts](../topics/societal-impacts.md) topic's three-method scaffolding (pre-deployment lab measurement / conversation observation / qualitative interviewing).
- **[Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md)** (2024-04-09) — *direct methodological cousin* on a different sensitive axis. Same LM-generated-prompts-with-systematic-variation move (28 emerging-issue topics × 4 prompting strategies vs. 70 scenarios × demographics); same pre-Clio-era pre-deployment-lab-experiment regime; substantial author overlap (Tamkin, Lovitt, Durmus, Ganguli).

## Open questions

- **LM-generator bias.** The prompt set is generated by an LM and may under-represent scenarios or framings that don't naturally occur to the generator. The article does not formally bound this risk.
- **Prompt engineering as ceiling.** Interventions are tested only at the prompt-engineering layer — not retraining, RLHF, or feature-steering. The follow-up [Evaluating feature steering](../sources/evaluating-feature-steering.md) explores the internal-feature side ~10.5 months later.
- **Coverage.** 70 scenarios is wide but not exhaustive; high-stakes decision contexts not yet imagined by the LM generator are out of scope.

## Sources

- [Evaluating and Mitigating Discrimination in Language Model Decisions](../sources/evaluating-and-mitigating-discrimination-in-language-model-decisions.md) — 2023-12-07 — **founding source** for this concept and the **wiki's earliest ingested source overall**; introduces the LM-generated-decision-scenarios × systematic-demographic-variation methodology on Claude 2.0; finds patterns of both positive and negative discrimination without interventions; prompt-engineering substantially reduces but does not eliminate them; releases the `Anthropic/discrim-eval` Hugging Face dataset.

## Related

- Concept: [Global opinion evaluation (GlobalOpinionQA)](global-opinion-evaluation.md) — direct chronological predecessor (~5.3 months earlier); same pre-Clio-era pre-deployment-lab-experiment-with-systematic-prompt-variation regime on a different sensitive axis (countries / languages × cross-national survey questions); same Hugging Face dataset release pattern.
- Concept: [Persuasion](persuasion.md) — same pre-Clio-era pre-deployment-lab-experiment regime; methodological cousin on a different sensitive axis (emerging-issue topics × prompting strategies).
- Concept: [Feature steering](feature-steering.md) — internal-feature-side counterpart on Claude 3 Sonnet (~10.5 months later); social-bias-intervention complement to this concept's prompt-engineering-intervention frame.
- Concept: [Values-in-the-wild taxonomy](values-in-the-wild.md) — deployed-Claude-conversation counterpart of the discrim-eval pre-deployment-lab regime.
- Concept: [Rare behavior forecasting](rare-behavior-forecasting.md) — later (2025-02-25) automated-red-teaming methodology that reuses the LM-generated-prompts-as-eval-substrate primitive at scale.
- Topic: [Societal Impacts](../topics/societal-impacts.md) — this concept's home topic; it is now the topic's *second-earliest* chronological source (after [global-opinion-evaluation](global-opinion-evaluation.md), 2023-06-29).
- Entity: [Claude](../entities/claude.md) — test subject is **Claude 2.0**, now the wiki's earliest ingested Claude *test-subject* mention overall.
