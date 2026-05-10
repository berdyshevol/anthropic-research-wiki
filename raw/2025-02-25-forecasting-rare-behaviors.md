---
url: https://www.anthropic.com/research/forecasting-rare-behaviors
title: Forecasting rare language model behaviors
published: 2025-02-25
fetched: 2026-05-10
category: Alignment
authors: Anthropic Alignment Science team (individual authors not listed on the post)
---

# Forecasting rare language model behaviors

Paper: https://arxiv.org/abs/2502.16797

## TL;DR

Anthropic's Alignment Science team developed a method to **predict rare, dangerous LLM behaviors at deployment scale** by extrapolating from small pre-deployment evaluation datasets. The core observation: when you rank prompts by their elicited risk probability, the right tail follows a **power law**, and the parameters of that power law can be fit from a few hundred to a few thousand queries and then extrapolated up by orders of magnitude.

## Key claims

- Standard pre-deployment evaluations sampling thousands of queries miss rare failures that nonetheless occur in billion-query real-world deployments.
- Risk probabilities of harmful prompts, when ranked, follow power-law distributions.
- Power-law extrapolation enables forecasting worst-case risks at deployment scale from limited evaluation data.
- On dangerous-information forecasts, the method achieved **86% accuracy within one order of magnitude**.
- On misaligned-action forecasts, average absolute error was **0.05 vs. 0.12** for baseline comparisons (≈2.5× improvement).
- An automated red-teaming optimization use case picked the better model choice **79%** of the time.

## Methods / setup

1. Define a risk score per (prompt, model) pair from large-scale sampling — the probability that the prompt elicits a harmful response.
2. Rank prompts by that risk score; plot the right-tail rank-vs-risk relationship; observe a power law.
3. Fit the power-law parameters from a small evaluation budget (e.g., 900 queries).
4. Extrapolate the fit to a larger query budget (e.g., 90,000 queries — two orders of magnitude up).
5. Validate the extrapolated forecast against the actual large-scale measurement.

### Three validation scenarios

- **Dangerous information.** Probability that a prompt elicits harmful chemical-synthesis (or analogous "deadly weapons information") instructions.
- **Misaligned actions.** Multiple-choice probes for power-seeking, self-preservation, and self-exfiltration tendencies.
- **Automated red-teaming.** Using the forecast to optimally allocate compute between attacks on small vs. large attacker/target models.

## Findings

- Power-law shape of the risk-rank relationship holds across the three scenarios, enabling principled extrapolation.
- Dangerous-information forecasts: 86% accurate within an order of magnitude at the extrapolated scale.
- Misaligned-action forecasts: ~2.5× lower absolute error vs. baselines.
- Compute-allocation use case: optimal model choice picked 79% of the time, beating naive heuristics.
- Net framing: the technique provides "a new way to efficiently predict rare risks" before deployment.

## Open questions / limitations

- The authors acknowledge the method "isn't perfect" and list future directions to improve accuracy and practicality (post does not enumerate them — see paper).
- Power-law fits depend on the small evaluation actually having the right shape; the paper does not (in the post) bound when the assumption breaks down.

## Named concepts / entities

- Alignment Science (team at Anthropic)
- Power law / scaling-law-style extrapolation applied to *behavioral* risk, not just loss
- Jailbreaking
- Automated red-teaming (cf. arXiv:2202.03286)
- Behaviors probed: deception, deadly-weapons information, sabotaging monitoring, power-seeking, self-preservation, self-exfiltration
- Claude model family referenced: Opus, Sonnet, Haiku (and a preview variant)

## Connections (called out by post)

- [Alignment faking](https://www.anthropic.com/research/alignment-faking) (Dec 2024)
- [Sabotage evaluations](https://www.anthropic.com/research/sabotage-evaluations) (Oct 2024)

## Recruitment note

Anthropic is hiring Research Engineers/Scientists for deployment evaluations and jailbreak-robustness work.
