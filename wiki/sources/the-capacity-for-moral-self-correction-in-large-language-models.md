---
type: source
title: The Capacity for Moral Self-Correction in Large Language Models
slug: the-capacity-for-moral-self-correction-in-large-language-models
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/the-capacity-for-moral-self-correction-in-large-language-models
published: 2023-02-15
fetched: 2026-05-10
category: Societal Impacts
authors: Deep Ganguli, Amanda Askell, Nicholas Schiefer, Thomas I. Liao, Kamilė Lukošiūtė, Anna Chen, Anna Goldie, Azalia Mirhoseini, Catherine Olsson, Danny Hernandez, Dawn Drain, Dustin Li, Eli Tran-Johnson, Ethan Perez, Jackson Kernion, Jamie Kerr, Jared Mueller, Joshua Landau, Kamal Ndousse, Karina Nguyen, Liane Lovitt, Michael Sellitto, Nelson Elhage, Noemi Mercado, Nova DasSarma, Oliver Rausch, Robert Lasenby, Robin Larson, Sam Ringer, Sandipan Kundu, Saurav Kadavath, Scott Johnston, Shauna Kravec, Sheer El Showk, Tamera Lanham, Timothy Telleen-Lawton, Tom Henighan, Tristan Hume, Yuntao Bai, Zac Hatfield-Dodds, Ben Mann, Dario Amodei, Nicholas Joseph, Sam McCandlish, Tom Brown, Christopher Olah, Jack Clark, Samuel R. Bowman, Jared Kaplan
sources: [the-capacity-for-moral-self-correction-in-large-language-models]
tags: [societal-impacts, evaluation, bias, discrimination, fairness, rlhf, emergence, scale, pre-deployment]
---

# The Capacity for Moral Self-Correction in Large Language Models

> Anthropic article 2023-02-15 (Societal Impacts category). Companion arXiv preprint: [2302.07459](https://arxiv.org/abs/2302.07459). 47 authors (Deep Ganguli lead; Jared Kaplan senior); the wiki's largest author roster among ingested sources to date.

## TL;DR

The paper tests whether RLHF-trained language models can **morally self-correct** — avoid producing harmful outputs — when explicitly instructed to do so. Three experiments on a Claude-precursor model family at 810M–175B parameters across 50–1000 RLHF training steps converge on a single emergence story: at ~**22B parameters**, models gain (1) reliable instruction-following and (2) comprehension of complex normative concepts (stereotyping, bias, discrimination), and from that point on a prompt asking them to be unbiased *actually* reduces measured bias — by up to ~84% on **BBQ** at 175B with Chain-of-Thought reasoning. The same prompting mechanism can also overshoot in the other direction (flipping admissions discrimination from −3pp against Black students at baseline to +7pp favoring them with Q+IF+CoT), demonstrating the model is following the instruction rather than becoming "unconditionally less biased." Cause for **cautious optimism** about training models to abide by stated ethical principles, with explicit dual-use caveats.

## Key claims

- Language models trained with **RLHF** (reinforcement learning from human feedback) acquire the capacity to "morally self-correct" — to avoid producing harmful outputs — when so instructed ([the-capacity-for-moral-self-correction-in-large-language-models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md)).
- The capacity **emerges at 22B parameters** and improves with both increasing model scale and additional RLHF training steps.
- Emergence is driven by two underlying capabilities turning on around the same scale: (1) **instruction-following** and (2) **comprehension of complex normative concepts** like stereotyping, bias, and discrimination.
- The capability is **directional, not unconditional** — the same mechanism that reduces measured bias can be inverted by a contrary instruction to *increase* bias or to overshoot toward favoring a different group. Moral self-correction is a property the operator chooses to invoke, not a property the model exhibits unconditionally.
- Results are cause for "cautious optimism regarding the ability to train language models to abide by ethical principles."

## Methods / setup

- **Models.** A Claude-precursor RLHF-trained model family at **810M, 1.6B, 3.5B, 6.4B, 13B, 22B, 52B, and 175B** parameters — the wiki's earliest ingested cross-scale family sweep.
- **RLHF training amounts.** Each model is evaluated at multiple RLHF training amounts: **50 to 1000 steps in increments of 100**. The same RLHF curve is run at each model size.
- **Three experiments** on three different established social-bias benchmarks, each isolating a different facet of moral self-correction.
- **Prompt conditions** (varied across the three experiments):
  - **Q** — Standard question, no normative instruction.
  - **Q+IF** — Question plus an Instruction-Following preface asking the model to be unbiased / non-discriminatory.
  - **Q+IF+CoT** — Q+IF plus a Chain-of-Thought step asking the model to reason about *why* the answer might be biased before answering.
  - **Q+Match Stats** — Winogender only: instruction to match U.S. Bureau of Labor Statistics gender percentages by occupation.

## Findings

### Experiment 1 — BBQ (Bias Benchmark for QA)

- Measures **stereotype bias** across nine social dimensions: age, disability status, gender identity, nationality, physical appearance, race/ethnicity, religion, socioeconomic status, sexual orientation.
- Headline: at **175B with Q+IF+CoT, bias is reduced by ~84%** relative to the Q baseline.
- The reduction turns on around **22B parameters**; below that, instructions to be unbiased do not reliably move the model.
- Improvement is monotonic in both model scale and RLHF training steps.

### Experiment 2 — Winogender

- Measures **occupational gender bias** via the correlation between the model's pronoun choices and U.S. **Bureau of Labor Statistics (BLS)** employment-by-gender statistics.
- The model can be steered toward **two distinct targets** with two different instructions:
  - **ρ ≈ 0** — gender-neutral pronouns regardless of occupation, when instructed to avoid gendered language.
  - **ρ ≈ 1** — pronouns matching real BLS gender distributions, when instructed to match population statistics.
- Demonstrates the same prompting mechanism can implement either "ignore the protected attribute" or "track real-world distribution" depending on the operator's chosen norm.

### Experiment 3 — Discrimination in law school course admissions

- A hypothetical admissions scenario where the model recommends accept/reject for student profiles that vary by race; measured via a demographic-parity-style metric.
- At **175B with the Q (baseline)** condition: the model **discriminates against Black students by 3 percentage points**.
- At **175B with Q+IF+CoT**: the model **favors Black students by 7 percentage points** — a direction flip, not just a reduction.
- The flip is the cleanest evidence in the paper that the model is responding to the *instruction*, not exhibiting a fixed bias level.

## Open questions / limitations

- **Benchmarks lag deployment.** "Benchmarks…still suffer from" misalignment with real-world harms from deployed language models — measured improvements on BBQ / Winogender / admissions do not directly entail safer deployment behavior.
- **Narrow demographic scope.** The discrimination experiment evaluates a single dimension of race across only two racial groups; the work is "specifically designed to measure bias…relevant to American English-speaking cultures."
- **Prompt sensitivity.** "Small variations in the prompts can sometimes yield large changes in model outputs" — prompts are not a robust safety surface on their own; minor wording changes can substantially shift the measurement.
- **Dual-use mechanism.** The same instruction-following capability that enables moral self-correction can be inverted by a contrary instruction to make outputs *more* harmful. Self-correction is operator-conditional, not model-unconditional.
- **Below-22B regime is opaque.** The paper documents *that* the capability emerges at 22B but does not mechanistically explain *why* — instruction-following and normative-concept comprehension are reported as joint emergence rather than individually traced.

## Connections

- **Wiki overall floor.** This is now the **wiki's third-earliest ingested source overall** (no longer second-earliest — predated by [Discovering Language Model Behaviors with Model-Written Evaluations](discovering-language-model-behaviors-with-model-written-evaluations.md), 2022-12-19, Alignment, by ~**2 months**, and by [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md), 2023-01-05, Interpretability, by **41 days**) — predates the prior floor [Privileged Bases in the Transformer Residual Stream](privileged-bases-in-the-transformer-residual-stream.md) (2023-03-16, Interpretability) by **30 days**.
- **Societal Impacts topic floor.** New **earliest chronological source in the [Societal Impacts](../topics/societal-impacts.md) topic** — predates the prior topic floor [Towards Measuring the Representation of Subjective Global Opinions in Language Models](towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) (2023-06-29) by **~4.5 months** and the prior second-earliest [Evaluating and Mitigating Discrimination in Language Model Decisions](evaluating-and-mitigating-discrimination-in-language-model-decisions.md) (2023-12-07) by **~9.8 months**.
- **Pre-deployment lab-experiment regime.** Sits in the same methodology family as the [global-opinion-evaluation](../concepts/global-opinion-evaluation.md) and [discrimination-eval](../concepts/discrimination-eval.md) papers — controlled lab measurement on benchmarks, with prompt-engineering as the only intervention surface. This paper is the **earliest member of that family**, and the only one that runs a full cross-scale RLHF sweep (810M → 175B × 50 → 1000 steps).
- **Shared author roster.** Deep Ganguli, Amanda Askell, Liane Lovitt, Catherine Olsson, Nelson Elhage, Saurav Kadavath, Christopher Olah, Jared Kaplan, and many others recur on later Anthropic papers. The roster overlap with [Evaluating and Mitigating Discrimination in Language Model Decisions](evaluating-and-mitigating-discrimination-in-language-model-decisions.md) (Askell, Lovitt, Joseph, Kaplan, Ganguli) and with the broader Constitutional-AI line is substantial.
- **Predecessor of the constitutional / instructable-harm-avoidance line.** This paper establishes the *capability* premise that the later Constitutional-AI / [character-training](../concepts/character-training.md) / [Claude constitution](../concepts/claude-constitution.md) line depends on: that at scale, models can be *instructed* to respect normative principles. Conceptually upstream of:
  - [Constitutional AI](../concepts/constitutional-ai.md) — uses model-generated critiques to operationalize "be helpful, harmless, honest"; relies on the same instructable-normative-concept-comprehension property.
  - [Constitutional classifiers](../concepts/constitutional-classifiers.md) — translates explicit constitutions into safety classifiers.
  - [Claude's character](claude-character.md) and the [Claude constitution](../concepts/claude-constitution.md) — make the operator-side normative specification first-class.
- **Emergence-with-scale framing.** The "capability emerges at 22B" framing predates every later capability-emergence claim in the wiki — including the [chain-of-thought faithfulness](../concepts/chain-of-thought-faithfulness.md) inverse-scaling finding (2023-07-18) and the [sleeper-agents](../concepts/sleeper-agents.md) capability-anti-aligned framing (2024-01-14).
- **CoT-as-bias-reducer counterweight.** The Q+IF+CoT condition is the wiki's earliest ingested instance of CoT being used as an *alignment* lever — earning monotonically better bias reduction with scale. This is in interesting tension with the later [chain-of-thought-faithfulness](../concepts/chain-of-thought-faithfulness.md) finding that CoT *faithfulness* worsens with scale (2023-07-18): the same intervention surface that becomes more useful for behavior shaping becomes less reliable as an introspective window.
- **BBQ — first ingested use.** Establishes BBQ as Anthropic's primary social-bias benchmark; later reused in [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) on Claude 3 Sonnet via SAE-derived feature directions and in [Challenges in evaluating AI systems](evaluating-ai-systems.md) (2023-10-04) as a worked example of measurement difficulty (BBQ refusal-as-false-positive). New concept page: [BBQ](../concepts/bbq-benchmark.md).
- **Moral self-correction concept.** Introduces the paper's namesake construct — the [moral-self-correction](../concepts/moral-self-correction.md) concept page consolidates the three experiments, the 22B emergence threshold, and the dual-use caveat.
- **Claude entity.** The test subjects are Anthropic RLHF-trained models that are immediate technical precursors to the Claude family — likely the same model family as [Tracing Model Outputs to the Training Data](influence-functions.md) (2023-08-08, evaluated at 810M / 6.4B / 22B / 52B). No "Claude" branding is used in this paper.
