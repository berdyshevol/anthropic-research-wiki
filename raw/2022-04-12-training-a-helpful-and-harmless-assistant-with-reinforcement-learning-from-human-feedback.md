---
url: https://www.anthropic.com/research/training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback
title: Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback
published: 2022-04-12
fetched: 2026-05-10
category: Alignment
authors: Yuntao Bai, Andy Jones, Kamal Ndousse, Amanda Askell, Anna Chen, Nova DasSarma, Dawn Drain, Stanislav Fort, Deep Ganguli, Tom Henighan, Nicholas Joseph, Saurav Kadavath, Jackson Kernion, Tom Conerly, Sheer El-Showk, Nelson Elhage, Zac Hatfield-Dodds, Danny Hernandez, Tristan Hume, Scott Johnston, Shauna Kravec, Liane Lovitt, Neel Nanda, Catherine Olsson, Dario Amodei, Tom Brown, Jack Clark, Sam McCandlish, Chris Olah, Ben Mann, Jared Kaplan
arxiv: https://arxiv.org/abs/2204.05862
---

# Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback

## Publication
- Date: 2022-04-12 (arXiv submission)
- Category (Anthropic site): Alignment
- arXiv: 2204.05862

## Abstract (verbatim)

> We apply preference modeling and reinforcement learning from human feedback (RLHF) to finetune language models to act as helpful and harmless assistants. We find this alignment training improves performance on almost all NLP evaluations, and is fully compatible with training for specialized skills such as python coding and summarization. We explore an iterated online mode of training, where preference models and RL policies are updated on a weekly cadence with fresh human feedback data, efficiently improving our datasets and models. Finally, we investigate the robustness of RLHF training, and identify a roughly linear relation between the RL reward and the square root of the KL divergence between the policy and its initialization.

## Methods / setup

- **Preference modeling + RLHF** to finetune language models as helpful and harmless assistants.
- **HH-RLHF dataset** of human preference comparisons; the paper releases the dataset publicly.
- **Iterated online training mode**: preference models (PMs) and RL policies updated on a weekly cadence with fresh human feedback data, allowing the dataset and models to improve over time.
- Comparison of RLHF-tuned assistants against context-distilled and prompt-only baselines, and against human writers.
- Robustness investigation tracking how RL reward changes with policy KL-divergence from the initialization.
- Evaluations spanning NLP benchmarks, calibration, out-of-distribution (OOD) detection, and competing objectives (helpfulness vs. harmlessness).

## Key findings / claims

- RLHF alignment training **improves performance on almost all NLP evaluations** — i.e. no "alignment tax" relative to a non-aligned base LM.
- Alignment training is **fully compatible with specialized-skill training** such as Python coding and summarization.
- An **iterated online RLHF loop** with weekly preference-data updates efficiently improves datasets and models over time.
- The RL reward grows **roughly linearly with the square root of the KL divergence** between the trained policy and its initialization — a quantitative scaling-style relationship for RLHF robustness.
- The trained assistant is competitive with human writers on the kinds of helpfulness/harmlessness comparisons used in training.

## Named concepts / techniques introduced or used

- **RLHF** — reinforcement learning from human feedback applied to general-purpose assistants.
- **Preference modeling (PM)** — training a reward model on human preference comparisons.
- **Helpfulness vs. harmlessness** — two distinct objectives that can be in tension (competing objectives).
- **HH-RLHF dataset** — a public dataset of helpful/harmless preference comparisons released with this paper.
- **Iterated online training** — weekly-cadence cycle: collect fresh comparisons → update PM → update RL policy.
- **Reward / √KL scaling** — empirical scaling relation observed during RLHF.
- **Alignment tax** — absence of one in this setup.

## Limitations / open questions flagged

- Competing objectives between helpfulness and harmlessness — instruction-following helpfulness can pull against refusing harmful requests.
- Robustness of RLHF training to distribution shift and to long-horizon optimization remains an open empirical question; the √KL relation gives a measurable handle but not a guarantee.
- Calibration and OOD detection are evaluated but not solved.
- Red-teaming / adversarial probing of the assistant is acknowledged as an important separate workstream (later published as the Red Teaming paper).

## Connections

- Direct ancestor of **Red Teaming Language Models to Reduce Harms** (2022-08-22) — uses the same general HH-RLHF setup and red-teams the resulting assistants.
- Direct ancestor of **Constitutional AI: Harmlessness from AI Feedback** (2022-12-15), which replaces human harmlessness labels with AI-generated ones (RLAIF) while keeping the helpfulness PM trained on human comparisons.
- Methodologically connected to **Language Models (Mostly) Know What They Know** (2022-07-11) on calibration / self-evaluation.
- The HH-RLHF dataset and the helpfulness/harmlessness framing recur in later Anthropic work on Claude's character and Claude's constitution.
