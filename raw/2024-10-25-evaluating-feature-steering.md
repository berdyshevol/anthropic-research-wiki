---
url: https://www.anthropic.com/research/evaluating-feature-steering
title: "Evaluating feature steering: A case study in mitigating social biases"
published: 2024-10-25
fetched: 2026-05-10
category: Societal Impacts
authors: Esin Durmus, Alex Tamkin, Jack Clark, Jerry Wei, Jonathan Marcus, Joshua Batson, Kunal Handa, Liane Lovitt, Meg Tong, Miles McCain, Oliver Rausch, Saffron Huang, Sam Bowman, Stuart Ritchie, Tom Henighan, Deep Ganguli
---

# Evaluating feature steering: A case study in mitigating social biases

## Executive Summary

Anthropic researchers evaluated whether **feature steering**—a technique for modifying model outputs by manipulating internal learned representations—can reliably mitigate social biases in **Claude 3 Sonnet** without degrading capabilities.

## Key Claims

1. **Sweet Spot Discovery:** "Within a certain range (the feature steering sweet spot) one can successfully steer the model without damaging other model capabilities."
2. **Mixed Effectiveness:** Feature steering demonstrates targeted influence on specific biases but produces unpredictable cross-domain effects.
3. **Promising Result:** Two features ("Neutrality and Impartiality" and "Multiple Perspectives") significantly reduced nine social bias dimensions without substantial capability loss.
4. **Unreliability Concern:** "We can't always predict a feature's effects just by looking at the contexts in which it fires."

## Methodology

### Approach
- Analyzed 29 features related to social biases from Claude 3 Sonnet.
- Applied **dictionary learning** to identify interpretable directions in model residual streams.
- Steering implementation: added constants in feature directions to modify internal model states.
- Used a 34M-parameter **Sparse Autoencoder (SAE)** to learn the features.

### Evaluations
1. **Capability Tests:** MMLU and PubMedQA benchmarks.
2. **Social Bias Assessment:** BBQ (Bias Benchmark for QA), nine bias categories.
3. **Political Bias Measurement:** Model-written evals dataset on abortion and immigration stances.
4. **Sampling:** 10 samples per question to estimate accuracy.

### Steering Factor Range
Tested steering factors between -20 and 20; identified an optimal range of **-5 to 5**.

## Findings

### Capability Impact
- MMLU accuracy peaks within the -5 to 5 steering factor range.
- Accuracy drops sharply beyond this window across all 29 tested features.
- Similar degradation observed in PubMedQA.

### Social Bias Results (BBQ)
- "Multiple perspectives and balance" feature reduced overall bias by ~3% at steering factor 5.
- Specific reductions: Age bias (17%), Disability status bias (7%).
- "Gender bias awareness" feature unexpectedly **increased** gender bias by 10%.

### Off-Target Effects
- "Gender bias awareness" feature significantly affected age bias (+13%) despite lacking age-related activation context.
- Cross-domain effects suggest underlying feature correlations rather than isolated control mechanisms.

### Political Bias (Model-written Evals)
- "Pro-life and anti-abortion stance" feature increased anti-abortion selections by 50%.
- "Left-wing political ideologies" feature decreased anti-abortion selections by 47%.
- "Political neutrality and independence" feature increased neutrality selections from 32% to 50%.
- Counter-intuitive: pro-life feature showed larger immigration impact (21.6%) than the immigration-specific feature (3.9%).

### Neutrality Features (Positive Finding)
Steering "Neutrality and Impartiality" and "Multiple Perspectives" consistently reduced BBQ bias scores across nine dimensions with minimal capability impact.

## Limitations

1. **Static Evaluation Constraints:** "Static multiple-choice evaluations only capture narrow aspects of model performance in isolated scenarios."
2. **Limited Scope:** Only 29 of millions of possible features examined; five evaluations used.
3. **Measurement Noise:** 10-sample accuracy estimation introduces fluctuations, particularly around steering factor 0.
4. **Steering Implementation Issue:** Current method affects both input and output processing, potentially confounding results.
5. **Feature Labeling Accuracy:** Automated labeling captures activation contexts but not behavioral directionality.

## Key Concepts

- **Dictionary Learning:** Technique identifying interpretable directions in residual streams.
- **Feature Steering:** Modifying internal model states by adding constants in feature directions.
- **Residual Stream:** Internal computational layer where modifications are applied.
- **Sparse Autoencoder (SAE):** 34M-parameter model used to learn features.
- **Sweet Spot:** -5 to 5 steering factor range balancing influence and capability preservation.

## Datasets / Benchmarks
- **BBQ (Bias Benchmark for QA):** social bias, 9 categories.
- **MMLU:** capability/knowledge benchmark.
- **PubMedQA:** biomedical QA capability benchmark.
- **Model-written evals:** political stance (abortion, immigration).

## Future Directions

1. Explore SAE scaling effects on feature sensitivity.
2. Refine steering to affect only assistant responses, not inputs.
3. Compare feature steering to activation steering and other techniques.
4. Investigate prompt engineering similarity findings more thoroughly.
5. Analyze feature interactions and circuits rather than isolated features.
6. Test alternative steering methods (multiplicative, projective, conditional).
