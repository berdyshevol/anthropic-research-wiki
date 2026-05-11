---
type: source
title: "Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned"
slug: red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned
published: 2022-08-22
fetched: 2026-05-10
category: Societal Impacts
authors: not listed on the article page
sources: [red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned]
tags: [societal-impacts, red-teaming, rlhf, scaling, dataset-release, pre-deployment]
---

# Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned

## TL;DR

Anthropic's earliest ingested Societal-Impacts-topic research article (2022-08-22) — no longer the wiki's earliest ingested source overall (predated by [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md), 2022-04-12, Alignment, by **~4.3 months** — the founding [RLHF](../concepts/rlhf.md) paper that supplies this paper's RLHF-trained model family; by [Softmax Linear Units](softmax-linear-units.md), 2022-06-17, Interpretability, by **~2.2 months**; and by [Language Models (Mostly) Know What They Know](language-models-mostly-know-what-they-know.md), 2022-07-11, Alignment, by **42 days**); still the **earliest ingested Societal-Impacts-topic source**, and predates [Toy Models of Superposition](toy-models-of-superposition.md) (2022-09-14, Interpretability) by **23 days**. The paper investigates **[red teaming](../concepts/red-teaming.md)** — adversarial probing by humans for harmful outputs — as a *single methodology* to discover, measure, and reduce harms in dialogue language models. Four model families (plain LM, HHH-prompted LM, rejection-sampling LM, RLHF-trained LM) are evaluated at three scales (**2.7B, 13B, 52B** parameters). The headline empirical signal: **RLHF-trained models become progressively harder to red team as they scale**, while the other three families show **flat scaling trends** with respect to attack success. Anthropic releases a dataset of **38,961** human-generated red team attacks for community analysis.

## Key claims

- **Red teaming can simultaneously discover, measure, and attempt to reduce a model's potentially harmful outputs** ([red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned](red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md)) — the wiki's earliest articulation of red teaming as a unified discover/measure/intervene workflow rather than three separate activities.
- **RLHF-trained models get progressively harder to red team at larger scales** — the wiki's earliest empirical claim of a scale-dependent adversarial-robustness benefit from a *specific* training method. Plain LMs, HHH-prompted LMs, and rejection-sampling LMs show flat scaling trends.
- **Harmful outputs span a wide spectrum** from overt offensive language to *subtle unethical non-violent* responses — flagged as a methodological complication for any single-threshold safety measurement ([red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned](red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md)).
- **Open publication of methodology and data accelerates community standards** for red teaming. The 38,961-attack dataset is released so other groups can replicate and compare.

## Methods / setup

- **Models tested**: three scales — **2.7B, 13B, 52B** parameters — across four families:
  1. **Plain language model** (no alignment training).
  2. **LM prompted for Helpfulness, Honesty, and Harmlessness (HHH)** — prompt-only alignment baseline.
  3. **LM with rejection sampling** — decoding-time filter.
  4. **LM trained via Reinforcement Learning from Human Feedback (RLHF)** — training-time alignment.
- **Adversarial probing**: human red teamers attempt to elicit harmful outputs via open-ended dialogue. Each attack is recorded.
- **Dataset**: 38,961 attacks across the four families × three scales are aggregated and released.
- The article landing page does not enumerate the harm taxonomy used to label attacks; the companion paper contains the full taxonomy.

## Findings

- **Scaling behavior splits by training recipe.** RLHF is the only one of the four families whose red-team-difficulty increases with scale. The other three (plain LM, HHH-prompted, rejection-sampling) are scale-invariant on this metric.
- **Read: the training recipe — not raw scale — determines adversarial-robustness scaling.** Bigger plain models are not safer; bigger RLHF models are.
- **Harm taxonomy is graded, not binary.** Attacks succeed at very different levels of severity (offensive language → subtle unethical non-violent advice); a single attack-success rate aggregates over heterogeneous outcomes.
- **Dataset release** lets external researchers re-analyze the same attacks under different harm taxonomies or labeling schemes — the wiki's earliest ingested Anthropic public-dataset release for safety research.

## Open questions / limitations

- **What counts as a successful attack** is not standardized. The article explicitly flags *uncertainty about red teaming* — different annotators and different taxonomies may produce different success rates on the same attacks.
- **The harm taxonomy itself is not exhaustive.** The continuum from overt-offensive to subtle-unethical-non-violent leaves gray-zone categories where inter-annotator agreement is likely lowest.
- **Red teamers are a finite, non-random sample** of the user population. Their attack distribution may underrepresent attacks that real adversaries would attempt.
- **RLHF scaling result is a curve, not a theorem.** The fact that RLHF gets harder to red team with scale does not imply attack-success will reach zero; the article does not extrapolate.
- **No claim about removing underlying representations.** Like the later CAI line, this work measures *behavioral suppression* of harmful outputs, not whether the model still represents harmful content internally.

## Connections

- **No longer the wiki's earliest ingested source overall** — predated by [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md) (2022-04-12, Alignment) by **~4.3 months** — the founding [RLHF](../concepts/rlhf.md) paper that supplies this paper's RLHF-trained model family — by [Softmax Linear Units](softmax-linear-units.md) (2022-06-17, Interpretability) by **~2.2 months** and by [Language Models (Mostly) Know What They Know](language-models-mostly-know-what-they-know.md) (2022-07-11, Alignment) by **42 days**. Still predates [Toy Models of Superposition](toy-models-of-superposition.md) (2022-09-14, Interpretability) by 23 days; predates [Measuring Progress on Scalable Oversight for Large Language Models](measuring-progress-on-scalable-oversight-for-large-language-models.md) (2022-11-04, Alignment) by ~2.4 months; predates the founding [Constitutional AI: Harmlessness from AI Feedback](constitutional-ai-harmlessness-from-ai-feedback.md) (2022-12-15) by ~3.8 months.
- **Earliest chronological source in the [Societal Impacts](../topics/societal-impacts.md) topic** — displaces the prior topic floor [The Capacity for Moral Self-Correction in Large Language Models](the-capacity-for-moral-self-correction-in-large-language-models.md) (2023-02-15) by ~5.8 months.
- **Founding source for the [red-teaming](../concepts/red-teaming.md) concept page.** Red teaming is referenced across the later wiki — [Frontier Red Team](../entities/frontier-red-team.md), [Petri](../entities/petri.md), [Project Vend](../entities/project-vend.md), the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) 1,700-hour red-teaming exercise — but is *first formally treated as a methodology* here.
- **Methodological ancestor of the [Constitutional AI](../concepts/constitutional-ai.md) family.** The [HHH](../concepts/hhh.md) framing used as a baseline in this paper is the prompt-only predecessor of the natural-language-rules substrate the December-2022 [Constitutional AI paper](constitutional-ai-harmlessness-from-ai-feedback.md) replaces RLHF-harmlessness labels with. **HHH itself originates not in this paper but in the December-2021 founding [a-general-language-assistant-as-a-laboratory-for-alignment](a-general-language-assistant-as-a-laboratory-for-alignment.md)** — the HHH-prompted LM baseline here is a *return* to the original H-H-H triple of the December-2021 paper, not an extension of the April-2022 RLHF paper's HH framing.
- **Direct descendant of [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md)** (2022-04-12, ~4.3 months earlier) — the founding [RLHF](../concepts/rlhf.md) paper. The RLHF-trained model family evaluated here at 2.7B / 13B / 52B is the assistant trained per that paper's protocol (PM + RL against an HH-RLHF preference model), with substantial author overlap (Bai, Ganguli, Hatfield-Dodds, Hernandez, Johnston, Joseph, Kadavath, Kernion, Kravec, Lovitt, Ndousse, Olsson, Amodei, Brown, Clark, Hatfield-Dodds, Henighan, McCandlish, Olah, Mann, Kaplan, etc.). The headline *"RLHF-trained models become progressively harder to red team as they scale"* signal is therefore a **scaling claim about the model family that paper introduces**, evaluated under the methodology this paper introduces.
- **Methodological ancestor of [Constitutional Classifiers](../concepts/constitutional-classifiers.md).** The runtime-classifier line ([Constitutional Classifiers](constitutional-classifiers.md), 2025-02-03; [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md), 2026-01-09) inherits the *"red-team the live system, then harden it"* loop introduced here, with the 1,700-hour red-team exercise being the largest descendant.
- **Cross-scale RLHF-family methodology predecessor of [moral-self-correction](../concepts/moral-self-correction.md).** The 2023-02-15 [moral self-correction paper](the-capacity-for-moral-self-correction-in-large-language-models.md) extends the same *RLHF-family-across-scales* design to bias and discrimination metrics — same author lab, same training-recipe-as-variable methodology.
- **Conceptual ancestor of the [Frontier Red Team](../entities/frontier-red-team.md) franchise.** Anthropic's later "FRT-prefixed" projects ([Project Vend](project-vend-1.md), [Project Fetch](project-fetch-robot-dog.md), [Building AI for cyber defenders](building-ai-cyber-defenders.md), [Mozilla Firefox security](mozilla-firefox-security.md)) operationalize the *"adversarially probe the deployed thing"* posture this paper introduces.
- **Conceptual ancestor of [Petri](../entities/petri.md).** [Petri: An open-source auditing tool](petri-open-source-auditing.md) (2025-10-06) automates the human-red-teamer loop with an LLM auditor agent on 111 seed instructions × 14 frontier models — same methodology, machine-driven.
