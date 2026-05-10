---
url: https://www.anthropic.com/research/language-models-mostly-know-what-they-know
title: Language Models (Mostly) Know What They Know
published: 2022-07-11
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page (companion arXiv preprint 2207.05221)
---

# Language Models (Mostly) Know What They Know

**Publication Date:** July 11, 2022

**Authors:** Not listed on the Anthropic /research/ landing page. Companion arXiv preprint at https://arxiv.org/abs/2207.05221.

## Abstract / TL;DR

The research investigates whether language models can accurately assess the validity of their own claims and predict which questions they can answer correctly — i.e., whether they "know what they know." Calibration on multiple-choice and true/false questions is studied, along with two distinct self-evaluation primitives: **P(True)** (the model's probability that a proposed answer is correct) and **P(IK)** (the model's probability that it knows the answer, predicted without reference to a specific candidate answer).

## Key claims

- Larger models demonstrate strong calibration on diverse multiple-choice and true/false questions when properly formatted.
- Models can evaluate the probability that their answers are correct by assigning **P(True)** scores; encouraging performance and calibration for P(True) across multiple task types.
- Models can be trained to predict **P(IK)** ("probability that I know the answer") and partially generalize across tasks.
- "P(IK) probabilities increase appropriately with relevant source materials and hints."
- Self-evaluation improves when models review multiple samples before validation.
- The work is framed as groundwork for "training more honest models" and for investigating how honesty generalizes beyond imitation-of-human-writing objectives.

## Methods / setup

- Testing self-evaluation on open-ended sampling tasks: models propose answers, then evaluate the probability of correctness (P(True)).
- Training models to predict confidence (P(IK)) without reference to a specific proposed answer.
- Assessment across diverse task arrays with scaling analysis (calibration as a function of model size and task formatting).
- Investigation of self-evaluation when models review multiple samples before validation.

## Findings

- Encouraging performance and calibration for P(True) across multiple task types.
- Models struggle with P(IK) calibration on new tasks despite reasonable performance.
- Self-evaluation improves when models review multiple samples before validation.
- P(IK) responds appropriately to provision of relevant source materials and hints.

## Open questions / limitations

- P(IK) generalization across tasks is partial, not complete.
- Open question: how honesty generalizes when models are trained on objectives other than imitation of human writing.
- Article explicitly frames itself as "groundwork" — implies follow-up work needed on honesty as a trained property under non-imitation objectives.

## Concepts / products / models / benchmarks named

- **P(True)** — self-evaluation primitive (probability proposed answer is correct).
- **P(IK)** — "probability that I know the answer" — self-evaluation primitive predicted without reference to a specific candidate answer.
- **Calibration** — alignment between stated probability and empirical correctness frequency.
- **Honest models / honesty** — framing for the research program.
