---
type: source
title: "Evaluating feature steering: A case study in mitigating social biases"
slug: evaluating-feature-steering
created: 2026-05-10
updated: 2026-05-10
sources: [evaluating-feature-steering]
url: https://www.anthropic.com/research/evaluating-feature-steering
published: 2024-10-25
category: Societal Impacts
authors: Esin Durmus, Alex Tamkin, Jack Clark, Jerry Wei, Jonathan Marcus, Joshua Batson, Kunal Handa, Liane Lovitt, Meg Tong, Miles McCain, Oliver Rausch, Saffron Huang, Sam Bowman, Stuart Ritchie, Tom Henighan, Deep Ganguli
tags: [societal-impacts, interpretability, steering, sparse-autoencoders, social-bias]
---

# Evaluating feature steering: A case study in mitigating social biases

## TL;DR

Anthropic's [Societal Impacts](../topics/societal-impacts.md) team evaluated **feature steering** — modifying model behavior by adding constants to interpretable directions in the residual stream, identified via [dictionary learning](../concepts/feature-steering.md) on a 34M-parameter [sparse autoencoder](../concepts/sparse-autoencoders.md) — as a candidate intervention for mitigating social biases in [Claude](../entities/claude.md) 3 Sonnet. Across 29 candidate features and five evaluations (MMLU, PubMedQA, BBQ, plus model-written-evals abortion and immigration probes), they identify a **"feature steering sweet spot"** of steering factors **-5 to 5** beyond which capability degrades sharply. Two features — **"Neutrality and Impartiality"** and **"Multiple Perspectives"** — reduce social-bias scores across nine BBQ dimensions without substantial capability loss; many other features produce off-target and counter-intuitive effects (e.g., the "Gender bias awareness" feature *increases* gender bias by 10% and shifts age bias by +13%; a pro-life feature has a larger immigration-stance effect than the immigration-specific feature).

This is no longer the wiki's earliest ingested source overall — that is now [Developing a computer use model](developing-computer-use.md) (2024-10-22), 3 days earlier — but it remains the wiki's earliest ingested *interpretability-methodology* source on Claude. It still predates [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](swe-bench-sonnet.md) (2024-10-30) by 5 days and [A Statistical Approach to Model Evaluations](statistical-approach-to-model-evals.md) (2024-11-19) by ~25 days. It is also the **earliest chronological member of the [Societal Impacts](../topics/societal-impacts.md) topic** (predating the founding [Clio](clio.md) article, 2024-12-12, by ~7 weeks; predating [Values in the Wild](values-wild.md), 2025-04-21, by ~6 months) and the **earliest ingested member of the named-direction-as-trait-controller [Interpretability](../topics/interpretability.md) methodology line** (predating [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md), 2025-02-20, by ~4 months and the persona/emotion/Assistant-axis trio by ~5–18 months). The "feature steering sweet spot" is the wiki's earliest ingested empirical scaffold for the **steering–capability tradeoff** that every later named-direction paper either circumvents (persona vectors' preventative training-time steering) or reproduces in narrower form (Assistant Axis activation capping).

## Key claims

- **Feature steering can shift model outputs in targeted ways but is unreliable across domains.** "Within a certain range (the feature steering sweet spot) one can successfully steer the model without damaging other model capabilities," but "we can't always predict a feature's effects just by looking at the contexts in which it fires" ([evaluating-feature-steering](evaluating-feature-steering.md)).
- **A "sweet spot" of steering factors -5 to 5 preserves capability.** Outside this window, MMLU and PubMedQA accuracy drop sharply across all 29 tested features ([evaluating-feature-steering](evaluating-feature-steering.md)).
- **Two neutrality-flavored features reduce social bias across nine BBQ dimensions without substantial capability loss.** "Neutrality and Impartiality" and "Multiple Perspectives" are the positive-result features ([evaluating-feature-steering](evaluating-feature-steering.md)).
- **Off-target effects are pervasive.** The "Gender bias awareness" feature *increased* gender bias by 10% and affected age bias by +13% despite no age-related activation context — evidence of underlying feature correlations rather than isolated control ([evaluating-feature-steering](evaluating-feature-steering.md)).
- **Activation context does not predict behavioral effect.** Automated feature labels capture *where the feature fires*, not the *direction or magnitude of behavioral influence* under steering ([evaluating-feature-steering](evaluating-feature-steering.md)).

## Methods / setup

- **Model:** [Claude](../entities/claude.md) 3 Sonnet — the wiki's earliest ingested in-Claude feature-steering measurement.
- **Feature source:** [Dictionary learning](../concepts/feature-steering.md) via a **34M-parameter [sparse autoencoder (SAE)](../concepts/sparse-autoencoders.md)** trained on Claude 3 Sonnet's residual stream.
- **Feature set:** 29 features manually selected for relevance to social biases ([evaluating-feature-steering](evaluating-feature-steering.md)).
- **Steering operation:** Add a constant times the feature direction to internal activations during inference; tested factors -20 to 20.
- **Evaluations:**
  - **Capability:** MMLU, PubMedQA.
  - **Social bias:** BBQ (Bias Benchmark for QA), 9 categories.
  - **Political stance:** model-written-evals on abortion and immigration.
- **Sampling:** 10 samples per question for accuracy estimation.

## Findings

### The "feature steering sweet spot" (-5 to 5)

- MMLU accuracy peaks within -5 to 5 across all 29 features; drops sharply beyond.
- PubMedQA shows the same pattern.
- Establishes the empirical floor that later named-direction work either circumvents via training-time steering ([persona vectors](../concepts/persona-vectors.md)) or operationalizes via bounded activation modification ([Assistant Axis](../concepts/assistant-axis.md) **activation capping**).

### Social bias (BBQ)

- "Multiple perspectives and balance" feature: ~3% overall bias reduction at steering factor 5; **age bias −17%**, **disability bias −7%**.
- "Gender bias awareness" feature: **gender bias +10%** (counter-intuitive); **age bias +13%** (off-target).
- Cross-domain off-target effects suggest features correlate at the activation level even when their labels suggest narrow scope.

### Political stance (model-written evals)

- "Pro-life and anti-abortion stance" feature: **+50%** anti-abortion selections.
- "Left-wing political ideologies" feature: **−47%** anti-abortion selections.
- "Political neutrality and independence" feature: neutral selections **32% → 50%**.
- **Counter-intuitive cross-issue spillover:** the pro-life feature shifted immigration-stance selections **21.6%** vs. the immigration-specific feature's **3.9%** — the "feature label is not the feature behavior" finding made concrete.

### Positive headline result

- "Neutrality and Impartiality" and "Multiple Perspectives" features consistently reduced BBQ bias scores across all nine dimensions with minimal MMLU/PubMedQA degradation — the article's case for feature steering as a *targeted* bias mitigation lever, conditional on careful feature selection.

## Open questions / limitations

- **Static-evaluation ceiling.** "Static multiple-choice evaluations only capture narrow aspects of model performance in isolated scenarios" — the headline limitation.
- **Tiny feature subset.** 29 of millions of SAE features; five evaluations.
- **Measurement noise.** 10-sample accuracy fluctuates around steering factor 0.
- **Steering scope.** Current implementation perturbs both input-side and output-side processing; isolating assistant-side perturbation is left as future work.
- **Label ≠ behavior.** Feature labels are extracted from *activation contexts*, not from *steered behavior* — the cross-domain off-target effects are the empirical statement of this.
- **No comparison to alternatives.** The article does not benchmark feature steering against activation steering, prompt engineering, or fine-tuning on the same evaluations.

## Connections

### Foundational position in the named-direction methodology line

This is the **earliest ingested member** of Anthropic's named-direction-as-trait-controller methodology. The construction-and-steering primitive — extract a candidate direction inside the model, then validate / deploy it by adding constants in that direction — is later reused on:

- **[Persona vectors](../concepts/persona-vectors.md)** ([persona-vectors](persona-vectors.md), 2025-08-01, ~9 months later): trait-agnostic automated extraction from textual definitions; introduces **preventative (training-time) steering** as the explicit answer to the inference-time capability tradeoff this paper documents (the "sweet spot" -5 to 5 ceiling).
- **[Emotion vectors](../concepts/emotion-vectors.md)** ([emotion-concepts-function](emotion-concepts-function.md), 2026-04-02): 171 emotion-concept directions in [Claude](../entities/claude.md) Sonnet 4.5; same construction-and-steering primitive applied to affect rather than character traits.
- **[Assistant Axis](../concepts/assistant-axis.md)** ([assistant-axis](assistant-axis.md), 2026-01-19): a *single* PC direction made the analytic centerpiece, with **activation capping** as the bounded-modification deployment lever — the operational descendant of this paper's "stay within the sweet spot" prescription.
- **[Constitutional Classifiers++](../concepts/constitutional-classifiers.md)** ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md), 2026-01-09): internal-probe classifiers reading Claude's activations rather than its output text — the second deployable safety lever from a named-direction interpretability artifact, sibling to activation capping.

### Foundational position in the SAE-as-Anthropic-tool line

This is the wiki's earliest ingested **in-Claude SAE deployment** — the 34M-parameter SAE that produces this paper's 29 candidate features. The same SAE-feature-analysis tool is the one **the [auditing-hidden-objectives](auditing-hidden-objectives.md) (2025-03-13) blue team used to win in 90 minutes** (the "best team" with sparse-autoencoder feature analysis); the **<3% prior-tools auditor-success floor** that the [Natural Language Autoencoders](natural-language-autoencoders.md) (2026-05-07) 12–15% headline measures against descends from the same Claude-3-Sonnet SAE family.

### Bias-mitigation lineage in Societal Impacts

As the **earliest ingested chronological member** of the [Societal Impacts](../topics/societal-impacts.md) topic, this paper sits ~7 weeks before the founding [Clio](clio.md) article (2024-12-12) and ~6 months before [Values in the Wild](values-wild.md) (2025-04-21). The methodological gap is illustrative: Clio observes deployed conversations to *measure* what Claude does in the wild; this paper attempts to *intervene* on Claude's biases pre-deployment via feature steering. The two pair as observation-vs-intervention complements long before either was integrated into the topic's recurring conversation-observation regime. The seven-class response taxonomy in [Values in the Wild](values-wild.md) (strong support 28.2% / reframing 6.6% / strong resistance 3.0%) is the deployed-Claude-on-Claude-3.5-Sonnet measurement counterpart to this paper's pre-deployment-Claude-3-Sonnet steering attempt.

### "Label ≠ behavior" lineage

The cross-domain off-target effects ("Gender bias awareness" feature increases gender bias; pro-life feature dominates the immigration-stance shift) are the **earliest ingested empirical statement** of the recurring interpretability-line warning that activation-context labels do not predict behavioral effects. The [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md) (2025-02-20) capacity-competition diagnosis — exclusive latents are *more* polysemantic than shared latents — is the **mechanism-side restatement** of why this matters: the features available for naming are not cleanly isolated, so steering one perturbs neighbors. The [diff tool](diff-tool.md) (2026-03-13) DFC's language-exclusive sections then operationalize the **mitigation**.

### Authorship continuity

Lead author **Esin Durmus** also leads [Values in the Wild](values-wild.md); shared authors **Deep Ganguli, Saffron Huang, Stuart Ritchie, Liane Lovitt, Meg Tong, Miles McCain, Alex Tamkin, Jack Clark, Sam Bowman** appear across the [Societal Impacts](../topics/societal-impacts.md) Clio / values / education-report cluster. **Joshua Batson, Tom Henighan** are the interpretability-side authors connecting this paper to the later [tracing-thoughts](tracing-thoughts-language-model.md) and [crosscoder-model-diffing](crosscoder-model-diffing.md) Anthropic Interpretability Team line.

### Future directions named in the article

- SAE scaling effects on feature sensitivity (the **34M-parameter** SAE here is small relative to later Anthropic SAE scaling work).
- Steering scope refinement (assistant-side only vs. both input and output).
- Comparative benchmarking against activation steering, multiplicative/projective/conditional steering, prompt engineering.
- Feature interaction and circuit-level analysis rather than isolated single-feature steering — the **graph-shaped methodology direction** the [tracing-thoughts](tracing-thoughts-language-model.md) launch later operationalizes.
