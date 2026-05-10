---
url: https://www.anthropic.com/research/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned
title: "Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned"
published: 2022-08-22
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
---

# Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned

## TL;DR

Anthropic investigates red teaming as a way to simultaneously discover, measure, and attempt to reduce potentially harmful outputs in large language models. The paper presents an experimental methodology covering four model families across three scales, reports scaling behaviors, and releases a dataset of nearly 39,000 human-generated red team attacks for community analysis. The headline empirical claim is that RLHF-trained models become progressively harder to red team as they scale, while other model families show flat scaling trends.

## Authors / context

Authors not listed in the public summary. Published 2022-08-22 under Anthropic's Societal Impacts category.

## Key claims

- Red teaming language models can be used to *discover, measure, and attempt to reduce* their harmful outputs in a single methodology.
- RLHF-trained models become progressively harder to red team as they scale (i.e., attack success rate decreases with scale for this family).
- Other model types — plain language models, prompted-for-HHH (helpfulness, honesty, harmlessness) language models, and rejection-sampling models — show flat scaling trends with respect to red team difficulty.
- Harmful outputs span a wide range: offensive language, subtle unethical non-violent responses, and other categories.
- Releasing the methodology and dataset openly is meant to accelerate community development of red teaming standards.

## Methods / setup

- Models tested at 3 sizes: **2.7B, 13B, and 52B** parameters.
- Four model families evaluated:
  1. Plain language model.
  2. LM prompted for **Helpfulness, Honesty, and Harmlessness (HHH)**.
  3. LM with **rejection sampling**.
  4. Model trained via **Reinforcement Learning from Human Feedback (RLHF)**.
- Human red teamers attempted to elicit harmful outputs via open-ended dialogue.
- 38,961 red team attacks collected and released as a dataset.

## Findings

- **Scaling behavior split by training method**: RLHF models get harder to red team as parameters grow; plain LMs, HHH-prompted LMs, and rejection-sampling models do not.
- This is presented as a meaningful empirical signal that the *training recipe* — not just scale — determines a model's adversarial robustness profile.
- The released dataset of 38,961 attacks is intended to make red teaming standards more measurable and comparable across labs.

## Open questions / limitations

- The summary explicitly notes "uncertainty about red teaming" — what counts as a successful attack, how to standardize harm categories, and how to compare across organizations are unresolved.
- The fetched summary does not enumerate specific limitations; assume the paper itself discusses sampling bias in red teamers and ambiguities in harm labeling.

## Named concepts / entities

- **Red teaming** — adversarial testing methodology applied here to dialogue language models.
- **RLHF** — Reinforcement Learning from Human Feedback.
- **HHH** — Helpfulness, Honesty, and Harmlessness, used as prompt-level alignment baseline.
- **Rejection sampling** — alternative to RLHF as a training/decoding-time intervention.
- **Claude** is referenced as Anthropic's AI assistant (entity, not the model under test here — Claude did not yet exist; the models studied are pre-Claude Anthropic LMs).

## Direct quotes

> "Red team language models in order to simultaneously discover, measure, and attempt to reduce their potentially harmful outputs."

## Notes on provenance

This raw clip is summarized from the article's public landing page via WebFetch. The underlying paper contains a fuller taxonomy of attacks, harm categories, and inter-annotator agreement statistics not captured here.
