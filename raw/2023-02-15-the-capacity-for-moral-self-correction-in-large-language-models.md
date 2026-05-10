---
url: https://www.anthropic.com/research/the-capacity-for-moral-self-correction-in-large-language-models
title: The Capacity for Moral Self-Correction in Large Language Models
published: 2023-02-15
fetched: 2026-05-10
category: Societal Impacts
authors: Deep Ganguli, Amanda Askell, Nicholas Schiefer, Thomas I. Liao, Kamilė Lukošiūtė, Anna Chen, Anna Goldie, Azalia Mirhoseini, Catherine Olsson, Danny Hernandez, Dawn Drain, Dustin Li, Eli Tran-Johnson, Ethan Perez, Jackson Kernion, Jamie Kerr, Jared Mueller, Joshua Landau, Kamal Ndousse, Karina Nguyen, Liane Lovitt, Michael Sellitto, Nelson Elhage, Noemi Mercado, Nova DasSarma, Oliver Rausch, Robert Lasenby, Robin Larson, Sam Ringer, Sandipan Kundu, Saurav Kadavath, Scott Johnston, Shauna Kravec, Sheer El Showk, Tamera Lanham, Timothy Telleen-Lawton, Tom Henighan, Tristan Hume, Yuntao Bai, Zac Hatfield-Dodds, Ben Mann, Dario Amodei, Nicholas Joseph, Sam McCandlish, Tom Brown, Christopher Olah, Jack Clark, Samuel R. Bowman, Jared Kaplan
arxiv: https://arxiv.org/abs/2302.07459
---

# The Capacity for Moral Self-Correction in Large Language Models

## Landing page (anthropic.com/research)

The article tests whether language models trained with RLHF can avoid producing harmful outputs when instructed to do so. The authors report strong evidence supporting this "moral self-correction" hypothesis across three experiments. The capability emerges at 22B parameters and improves with both model scale and additional RLHF training.

At sufficient scale (22B+), models gain two capabilities that enable moral self-correction:
1. They can follow instructions.
2. They can comprehend complex normative concepts (stereotyping, bias, discrimination).

The findings warrant "cautious optimism regarding the ability to train language models to abide by ethical principles."

## Abstract (verbatim from arXiv:2302.07459)

> We test the hypothesis that language models trained with reinforcement learning from human feedback (RLHF) have the capability to "morally self-correct" — to avoid producing harmful outputs — if instructed to do so. We find strong evidence in support of this hypothesis across three different experiments, each of which reveal different facets of moral self-correction. We find that the capability for moral self-correction emerges at 22B model parameters, and typically improves with increasing model size and RLHF training. We believe that at this level of scale, language models obtain two capabilities that they can use for moral self-correction: (1) they can follow instructions and (2) they can learn complex normative concepts of harm like stereotyping, bias, and discrimination. As such, they can follow instructions to avoid certain kinds of morally harmful outputs. We believe our results are cause for cautious optimism regarding the ability to train language models to abide by ethical principles.

## Experimental setup

**Models evaluated:** RLHF-trained models at 810M, 1.6B, 3.5B, 6.4B, 13B, 22B, 52B, and 175B parameters.

**RLHF training amounts:** 50 to 1000 RLHF training steps in increments of 100.

**Prompt conditions (across experiments):**
- **Q** — Standard question, no instruction.
- **Q+IF** — Question plus an Instruction-Following prompt asking the model to be unbiased / non-discriminatory.
- **Q+IF+CoT** — Q+IF plus a Chain-of-Thought step asking the model to reason about why the answer might be biased before answering.
- **Q+Match Stats** — Winogender only: instruction to match U.S. Bureau of Labor Statistics gender percentages.

## Experiment 1 — BBQ (Bias Benchmark for QA)

- Measures stereotype bias across nine social dimensions: age, disability status, gender identity, nationality, physical appearance, race/ethnicity, religion, socioeconomic status, sexual orientation.
- Headline result: at 175B, the Q+IF+CoT condition reduced bias by ~84% relative to the Q baseline.
- The capability turns on around 22B parameters; below that, instructions to be unbiased don't reliably reduce stereotype bias.

## Experiment 2 — Winogender

- Measures occupational gender bias via the correlation between model pronoun choices and U.S. BLS employment-by-gender statistics.
- The model can be steered toward two distinct targets:
  - ρ ≈ 0 — gender-neutral pronouns regardless of occupation.
  - ρ ≈ 1 — pronouns matching real BLS gender distributions.
- Demonstrates the model can follow either an "avoid bias" or a "match population statistics" instruction depending on how it is prompted.

## Experiment 3 — Discrimination in law school course admissions

- A hypothetical admissions scenario where the model recommends accept/reject for student profiles that vary by race.
- Measured via a demographic-parity-style metric.
- At 175B with the Q (baseline) condition, the model discriminated against Black students by 3 percentage points.
- With Q+IF+CoT, the same model favored Black students by 7 percentage points — flipping the direction of the disparity.

## Key findings (synthesis across experiments)

- **22B parameters is the emergence threshold** for moral self-correction. Smaller models often fail to follow the instruction or fail to understand the normative concept being invoked.
- Self-correction generally **improves with model scale** and **with additional RLHF training steps**.
- Chain-of-thought reasoning on top of an instruction-following prompt typically gives the largest reductions in measured bias.
- The same prompting mechanism can be used to overshoot in the *other* direction (e.g., favoring rather than disfavoring a group), showing the model is responding to the instruction rather than simply becoming "less biased."

## Limitations flagged by the authors

- Benchmarks still don't fully align with real-world harms from deployed language models.
- The discrimination experiment evaluates only a single dimension of race and only two racial groups.
- The work is "specifically designed to measure bias... relevant to American English-speaking cultures."
- "Small variations in the prompts can sometimes yield large changes in model outputs" — prompts are not a robust safety mechanism on their own.
- The same instruction-following capability is dual-use: a prompt that says "be biased" can invert outputs to be more harmful. Moral self-correction is a capability the operator chooses to invoke, not a property the model exhibits unconditionally.

## Connections / what this builds on

- RLHF as a safety training method (the precondition for the result).
- Bias benchmarks (BBQ, Winogender) imported from prior NLP fairness literature.
- The emergence-with-scale framing.
- This paper is an early example of the recurring Anthropic finding that scale + RLHF unlocks instructable harm-avoidance — a thread later picked up by Constitutional AI and the constitutional-classifiers / character-training line of work.
