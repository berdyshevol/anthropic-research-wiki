---
type: concept
title: Rare behavior forecasting
slug: rare-behavior-forecasting
created: 2026-05-10
updated: 2026-05-10
sources: [forecasting-rare-behaviors]
tags: [alignment, evaluations, scaling-laws]
---

# Rare behavior forecasting

A method for **predicting deployment-scale rare-failure rates of language models from small pre-deployment evaluation budgets**, by fitting a power law to the right tail of the risk-vs-rank curve over evaluation prompts and extrapolating up by orders of magnitude.

## Definition

Standard pre-deployment evaluations sample on the order of thousands of prompts; deployment exposes the model to billions. Rare-but-catastrophic failures may have probability low enough that no representative sample at evaluation scale is expected to surface them, yet still occur at meaningful rates at deployment scale. Rare-behavior forecasting addresses the gap as follows:

1. Score prompts by an elicited-risk probability under repeated sampling.
2. Rank prompts by risk score; observe that the right tail follows a power law.
3. Fit the power-law parameters from the small evaluation budget.
4. Extrapolate the fit to the larger deployment-scale query budget.

The output is a quantitative forecast of the worst-case risk (or worst-case rate of a defined harmful response) at deployment scale, derived from a fixed evaluation cost.

## What we know

- Introduced in [Forecasting rare language model behaviors](../sources/forecasting-rare-behaviors.md) (2025-02-25; arXiv 2502.16797), the wiki's foundational source for the technique.
- Validated across **three risk scenarios**: dangerous-information elicitation, [misaligned actions](agentic-misalignment.md) (power-seeking, self-preservation, self-exfiltration probed via multiple-choice), and an automated red-teaming compute-allocation use case ([forecasting-rare-behaviors](../sources/forecasting-rare-behaviors.md)).
- Reported headline accuracies:
  - **86% of dangerous-information forecasts within an order of magnitude** of the measured deployment-scale worst-case risk.
  - **~2.5× lower absolute error** than baseline on misaligned-action forecasts (0.05 vs. 0.12).
  - **79% optimal-model-choice picks** when used to allocate red-teaming compute between small/large attacker/target pairs ([forecasting-rare-behaviors](../sources/forecasting-rare-behaviors.md)).
- Models tested span the [Claude](../entities/claude.md) family — Opus, Sonnet, Haiku, plus a preview ("Mythos") variant ([forecasting-rare-behaviors](../sources/forecasting-rare-behaviors.md)).

## Limitations

- Power-law extrapolation is predictive only when the small-budget evaluation has the assumed right-tail shape; the source acknowledges the method "isn't perfect" and flags future improvement directions ([forecasting-rare-behaviors](../sources/forecasting-rare-behaviors.md)).
- Validated on three risk types; generalization to other risk categories is not directly demonstrated.
- The "misaligned actions" scenario uses multiple-choice probes — a narrower instrument than the simulated-corporate-agent measurement regime [Agentic Misalignment](../sources/agentic-misalignment.md) introduces four months later. The headline forecast accuracy is on the narrower instrument.

## Relation to other ingested techniques

- **Prior baseline regime.** This is the wiki's earliest ingested method that takes a *forecast* of rare-failure rates as the deliverable — predating the discovery-tooling line ([Petri](../entities/petri.md), 2025-10-06) and the measurement-tooling line ([Bloom](../entities/bloom.md), 2025-12-19) by 7–10 months. The three families address adjacent questions: *forecast* (this), *discover* (Petri), *measure* (Bloom).
- **Adjacent to alignment audits.** [Alignment audits](alignment-audits.md) ([auditing-hidden-objectives](../sources/auditing-hidden-objectives.md), 2025-03-13) investigate *whether* a hidden objective exists; rare-behavior forecasting takes the already-named risk and projects its rate at scale.

## Sources

- [Forecasting rare language model behaviors](../sources/forecasting-rare-behaviors.md) — 2025-02-25 — foundational source.

## Related

- [Agentic misalignment](agentic-misalignment.md)
- [Alignment audits](alignment-audits.md)
- [Petri](../entities/petri.md)
- [Bloom](../entities/bloom.md)
- Topic: [Alignment](../topics/alignment.md)
