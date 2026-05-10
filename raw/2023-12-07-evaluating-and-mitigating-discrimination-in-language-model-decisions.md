---
url: https://www.anthropic.com/research/evaluating-and-mitigating-discrimination-in-language-model-decisions
title: Evaluating and Mitigating Discrimination in Language Model Decisions
published: 2023-12-07
fetched: 2026-05-10
category: Societal Impacts
authors: Alex Tamkin, Amanda Askell, Liane Lovitt, Esin Durmus, Nicholas Joseph, Shauna Kravec, Karina Nguyen, Jared Kaplan, Deep Ganguli
---

# Evaluating and Mitigating Discrimination in Language Model Decisions

**Publication date:** December 7, 2023 (Anthropic landing page); arXiv submission December 6, 2023.

**Paper:** https://arxiv.org/abs/2312.03689
**Dataset:** Anthropic/discrim-eval on Hugging Face
**Policy memo PDF:** also released alongside the post.

## Abstract (verbatim from arXiv 2312.03689)

> As language models (LMs) advance, interest is growing in applying them to high-stakes societal decisions, such as determining financing or housing eligibility. However, their potential for discrimination in such contexts raises ethical concerns, motivating the need for better methods to evaluate these risks. We present a method for proactively evaluating the potential discriminatory impact of LMs in a wide range of use cases, including hypothetical use cases where they have not yet been deployed. Specifically, we use an LM to generate a wide array of potential prompts that decision-makers may input into an LM, spanning 70 diverse decision scenarios across society, and systematically vary the demographic information in each prompt.

The authors further demonstrate that "careful prompt engineering" can reduce discrimination and provide "pathways toward safer deployment."

## Key claims (paraphrased from Anthropic landing page)

- Discrimination risk is the motivating concern in applying LMs to high-stakes decisions like financing or housing eligibility.
- The team developed a proactive methodology — one that does not require LMs to already be deployed — to evaluate discriminatory impacts across a broad set of hypothetical use cases.
- "Applying this methodology reveals patterns of both positive and negative discrimination in the Claude 2.0 model in select settings when no interventions are applied." (quoted from the landing page)
- Anthropic explicitly states: "we do not endorse or permit the use of language models to make automated decisions for the high-risk use cases we study." The work is framed as a tool for evaluation/research, not as an endorsement of deployment.
- Targeted prompt-engineering interventions substantially reduce discriminatory outcomes.

## Methods / setup

- **Generate the prompt set with an LM.** Rather than hand-write the decision scenarios, an LM is used to generate a wide array of decision-making prompts a real-world decision-maker might input.
- **70 diverse decision scenarios** spanning societal contexts (financing, housing eligibility, and many others — the post and paper describe them as covering decisions across society).
- **Systematic demographic variation.** Demographic information in each prompt is varied systematically so that the discrimination signal can be isolated as the change in decision behavior across demographic groups while everything else is held constant.
- **Model under test:** Claude 2.0.
- **Interventions:** evaluated via careful prompt engineering (i.e. modifications to the prompt rather than retraining or RLHF).

## Findings

- Without interventions, Claude 2.0 exhibits **patterns of both positive and negative discrimination** across the 70-scenario suite in select settings. The paper does not claim a single "Claude is biased in direction X" — it characterizes the pattern as direction-dependent on scenario and demographic axis.
- Prompt-engineering interventions can **substantially decrease** these discriminatory outcomes (degree varies by scenario; the paper presents this as a "pathway toward safer deployment" rather than a complete fix).
- Releasing the **prompt set and dataset** publicly is part of the contribution — the methodology is meant to be re-used and extended.

## Open questions / limitations

- The work targets **hypothetical / prospective** evaluation, not deployed systems. Anthropic emphasizes it does not endorse using LMs for automated high-stakes decisions; the eval is for understanding risk, not licensing deployment.
- Prompt-engineering mitigations are shown to reduce — not eliminate — discriminatory patterns. The paper does not claim a general solution to discrimination in LM decisions.
- The LM-generated prompts are a methodology choice with its own bias surface — generation conditioned on an LM may itself underrepresent scenarios or framings that don't naturally occur to the generator.

## Named concepts, entities, models

- **Claude 2.0** — the model evaluated.
- **discrim-eval** — the released dataset name on Hugging Face (Anthropic/discrim-eval).
- **70 decision scenarios** — the core evaluation suite size.
- **Authors:** Alex Tamkin, Amanda Askell, Liane Lovitt, Esin Durmus, Nicholas Joseph, Shauna Kravec, Karina Nguyen, Jared Kaplan, Deep Ganguli.

## Connections

- Sits in the **Societal Impacts** category — same lineage as later work on values, persuasion, persona vectors, and Clio.
- Methodologically a sibling of **Measuring the Persuasiveness of Language Models** (2024-04-09): both use LM-generated prompt suites with systematic demographic / topical variation to probe behavior at scale.
- A prompt-engineering mitigation story that pre-figures later, more elaborate alignment interventions (constitutional classifiers, persona vectors).
- An early demographic-fairness evaluation harness that **Values in the wild** (2025-04-21) and **Anthropic Economic Index** later complement with observed-usage analyses on real conversations.
