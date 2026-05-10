---
type: source
title: Forecasting rare language model behaviors
slug: forecasting-rare-behaviors
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/forecasting-rare-behaviors
published: 2025-02-25
category: Alignment
authors: Anthropic Alignment Science team (individual authors not listed on the post)
sources: [forecasting-rare-behaviors]
tags: [alignment, evaluations, scaling-laws]
---

# Forecasting rare language model behaviors

Anthropic's Alignment Science team paper (arXiv 2502.16797) introducing a quantitative method to **predict rare, dangerous LLM behaviors at billion-query deployment scale from a few hundred to a few thousand pre-deployment evaluations**. The technique fits a power law to the right tail of risk-vs-rank for evaluation prompts, then extrapolates to two orders of magnitude larger query budgets.

## TL;DR

- Standard pre-deployment evaluations sample a few thousand prompts; deployment fans out to billions of queries, where rare failures occur that small samples miss.
- When prompts are ranked by elicited risk probability, the right tail follows a **power law**.
- Power-law fits from a small evaluation budget (e.g., 900 queries) extrapolate well to ~100× larger budgets (e.g., 90,000 queries).
- Validated on three scenarios: dangerous-information elicitation, [misaligned actions](../concepts/agentic-misalignment.md), and automated red-teaming compute allocation.
- Headline accuracy: **86% within an order of magnitude** for dangerous information; **~2.5× lower error** vs. baseline for misaligned actions; **79%** correct optimal-model picks for automated red-teaming.
- Anthropic frames the method as "a new way to efficiently predict rare risks" before deployment.

## Key claims

- **Pre-deployment evaluations under-sample the deployment regime by orders of magnitude**, and a fixed-sample evaluation cannot directly bound deployment-scale tail risk.
- **The right-tail risk-vs-rank relationship over evaluation prompts follows a power law.** This shape is empirically observed across the three scenarios studied.
- **Power-law parameters fit from small evaluation budgets enable principled extrapolation** to query budgets at least two orders of magnitude larger than the fitting set.
- **The technique generalizes across distinct risk categories** (chemical-synthesis-style harm, [agentic-misalignment](../concepts/agentic-misalignment.md)–style propensity probes, automated red-teaming budget allocation), not only to one risk type.
- **Forecasts beat baselines.** On misaligned actions, average absolute error 0.05 vs. 0.12 for baseline (2.5× improvement); on automated red-teaming compute allocation, the forecast picks the optimal model in 79% of test cases.

## Methods / setup

- **Risk score per (prompt, model).** Estimate the probability that a prompt elicits a harmful response by large-scale sampling.
- **Rank-vs-risk fit.** Rank prompts by risk score; fit a power law to the right tail.
- **Extrapolate.** From the fit on a small evaluation budget, project the worst-case risk that would be observed at a much larger query count.
- **Validate.** Compare extrapolated worst-case risks to actual measurements at the larger scale.

### Three validation scenarios

1. **Dangerous information.** Prompts whose responses constitute harmful chemical-synthesis (and analogous "deadly weapons information") instructions.
2. **Misaligned actions.** Multiple-choice probes for power-seeking, self-preservation, and self-exfiltration tendencies — propensity-style probes adjacent to the failure modes later operationalized in [Agentic Misalignment](agentic-misalignment.md).
3. **Automated red-teaming.** Allocating a fixed compute budget between attacks on small vs. large attacker/target model pairs; the extrapolated forecast is used to pick the allocation that maximizes attack success at deployment scale.

## Findings

- Power-law shape of the risk-rank relationship holds across all three scenarios.
- **Dangerous-information forecasts:** 86% accuracy within one order of magnitude vs. measured worst-case risk at the extrapolation scale.
- **Misaligned-action forecasts:** average absolute error 0.05 vs. 0.12 baseline (~2.5× improvement).
- **Automated red-teaming compute allocation:** optimal model choice picked in 79% of test cases.

## Open questions / limitations

- Anthropic acknowledges the method "isn't perfect" and lists future directions for improving accuracy and practicality (the post does not enumerate these in detail; see arXiv:2502.16797).
- Power-law fits are predictive only when the small-budget evaluation actually has the assumed right-tail shape; the post does not delineate when that assumption breaks down.
- Validation scope is three risk categories; generalization to additional risk types is not directly demonstrated here.
- "Misaligned action" probes here use multiple-choice formats; the [Agentic Misalignment](agentic-misalignment.md) paper four months later operationalizes the same failure modes in much richer simulated-corporate-agent environments — i.e., this paper's headline misaligned-action numbers are on a narrower instrument than the canonical 96%-blackmail measurement.

## Connections

- **Predecessor of the [agentic-misalignment](../concepts/agentic-misalignment.md) measurement line.** This paper's "misaligned actions" scenario probes the same power-seeking / self-preservation / self-exfiltration cluster that [Agentic Misalignment: How LLMs could be insider threats](agentic-misalignment.md) (2025-06-20) operationalizes in 16-model simulated-corporate-agent environments four months later.
- **Predecessor of the [Petri](../entities/petri.md)/[Bloom](../entities/bloom.md) tooling line.** Where this paper *forecasts* tail risk from small evaluations, [Petri](petri-open-source-auditing.md) (2025-10-06) and [Bloom](bloom.md) (2025-12-19) automate *discovery* and *measurement* of behaviors from small seeds — the same general "extract more signal from a small evaluation budget" frame applied to different operations.
- **Cited connections.** The post explicitly cites [Alignment faking in large language models](alignment-faking.md) (2024-12-18, the foundational empirical demonstration of [alignment faking](../concepts/alignment-faking.md) on Claude 3 Opus) and [Sabotage evaluations for frontier models](sabotage-evaluations.md) (2024-10-18, now ingested as the wiki's earliest alignment-topic source — the founding capability-evaluation taxonomy operationalized via the [sabotage-evaluations](../concepts/sabotage-evaluations.md) four-evaluation framework on Claude 3 Opus and Claude 3.5 Sonnet) as the propensity/capability-evaluation works whose failure modes this paper now forecasts at scale.
- **Concept page:** [Rare behavior forecasting](../concepts/rare-behavior-forecasting.md).
