---
type: source
title: Challenges in Evaluating AI Systems
slug: evaluating-ai-systems
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/evaluating-ai-systems
published: 2023-10-04
fetched: 2026-05-10
category: Policy
authors: Deep Ganguli, Nicholas Schiefer, Marina Favaro, Jack Clark
sources: [evaluating-ai-systems]
tags: [policy, evaluations, governance, methodology]
---

# Challenges in Evaluating AI Systems

Anthropic essay (Ganguli, Schiefer, Favaro, Clark) cataloging seven structural reasons why robust AI evaluations are hard to build and run, framed as a governance prerequisite: *"effective AI governance depends on our ability to meaningfully evaluate AI systems"* ([evaluating-ai-systems](evaluating-ai-systems.md)).

## TL;DR

The wiki's **new earliest ingested source overall** (2023-10-04, Policy) — predating the prior co-floor pair [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) and [Towards Monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) (both 2023-10-05, Interpretability) by **one day** and the prior earliest Policy-topic source [Collective Constitutional AI: Aligning a Language Model with Public Input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17) by **13 days**. Anthropic's first ingested *qualitative* methodological survey of evaluation practice; the founding article-side anchor for the concept of [evaluation challenges](../concepts/eval-challenges.md) as a governance bottleneck. Chronologically prior, qualitative companion to the **statistical** [Eval methodology](../concepts/eval-methodology.md) framework introduced ~13 months later in [A Statistical Approach to Model Evaluations](statistical-approach-to-model-evals.md) (2024-11-19).

## Key claims

- **Robust evaluations are extremely difficult to develop and implement, and effective AI governance depends on our ability to meaningfully evaluate AI systems** ([evaluating-ai-systems](evaluating-ai-systems.md)). Stated as the article's load-bearing thesis.
- **"Many of today's existing evaluation suites are limited in their ability to serve as accurate indicators of model capabilities or safety"** ([evaluating-ai-systems](evaluating-ai-systems.md)).
- Seven structural problem classes — see [Eval challenges](../concepts/eval-challenges.md) for the full catalog. In short: multiple-choice benchmarks (MMLU) are not simple; social-bias measurement (BBQ) requires expert interpretation; third-party frameworks (BIG-bench, HELM) come with engineering and format-compatibility tradeoffs; human evaluations are expensive and inconsistent; national-security red-teaming is "more art than science"; model-generated evaluations inherit model biases; third-party audits create collaboration tensions ([evaluating-ai-systems](evaluating-ai-systems.md)).
- Frames [Constitutional AI](../concepts/constitutional-ai.md) as a **model-based red-teaming approach** — the wiki's earliest ingested chronological reference to the method, ~7 weeks before [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24) and ~13 days before [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17) ([evaluating-ai-systems](evaluating-ai-systems.md)).
- Names **MMLU**, **BBQ** (Bias Benchmark for Question Answering, 9 social dimensions), **BIG-bench** (204 community-contributed tasks), and **HELM** (Stanford's holistic framework) as the canonical third-party benchmark/framework set; identifies **HELM incompatibility with Claude's Human/Assistant training format** as a concrete integration cost ([evaluating-ai-systems](evaluating-ai-systems.md)). The MMLU + BBQ pair is the wiki's earliest ingested article-page mention of both benchmarks; the same BBQ benchmark later anchors the public-vs-Anthropic-constitution bias comparison in [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17) and the social-bias activation-side intervention in [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25).
- **MMLU pathologies**: data leakage (models trained on test questions), formatting changes producing ~5% accuracy variance, inconsistent implementation across labs, and per-question quality issues (mislabeling, unanswerable questions) ([evaluating-ai-systems](evaluating-ai-systems.md)).
- **BBQ implementation cost**: properly implementing BBQ on Anthropic's own models — including handling refusal-as-false-positive — required *one engineer one full week* ([evaluating-ai-systems](evaluating-ai-systems.md)).
- **Helpfulness/harmlessness tension** in human evaluations: crowdworker assessments vary by evaluator characteristics, and there is an inherent tradeoff between the two metrics — the wiki's earliest ingested explicit statement of the helpfulness/harmlessness tradeoff later operationalized as the **HH** Elo metric throughout the [Constitutional AI](../concepts/constitutional-ai.md) lineage ([evaluating-ai-systems](evaluating-ai-systems.md)).
- **National-security red-teaming** carries unique constraints: required security clearances limit information sharing, legal risk attaches to model outputs that could disclose controlled information (CBRN), and the practice **"remains more art than science"** ([evaluating-ai-systems](evaluating-ai-systems.md)). Founding article-side framing for the **Frontier Threats Red Teaming** posture later concretized by the [Frontier Red Team](../entities/frontier-red-team.md) sources.
- **Third-party audits** (Anthropic worked with the **Alignment Research Center (ARC)**) trade off independence against effectiveness: limited information sharing preserves auditor independence but reduces effectiveness, and the audit demands substantial Anthropic-internal resources ([evaluating-ai-systems](evaluating-ai-systems.md)).
- Four policy recommendations: (1) fund rigorous evaluation science through computer-science departments and dedicated organizations; (2) prioritize implementation of existing high-quality evaluations over creating numerous lower-quality ones; (3) increase **NIST** funding and establish "**AI safety leaderboards**" modeled on NIST's **Face Recognition Vendor Test (FRVT)** public-leaderboard pattern; (4) create **legal safe harbors** for national-security risk evaluations (CBRN domains) ([evaluating-ai-systems](evaluating-ai-systems.md)). The NIST proposal is the wiki's earliest ingested chronological anchor for the NIST-as-coordinator pattern that [Trustworthy agents in practice](trustworthy-agents.md) (2026-04-09) revives — that source recommends NIST's Center for AI Standards and Innovation (CAISI) as standardized-prompt-injection-benchmark coordinator.

## Methods / setup

The article is an essay, not an empirical paper — its evidence base is Anthropic's own engineering experience implementing each evaluation type ([evaluating-ai-systems](evaluating-ai-systems.md)).

## Findings

The seven structural problems are presented as observations from Anthropic's evaluation practice, not as a measured result. Concrete numerical observations cited:

- MMLU formatting changes drive ~5% accuracy variance.
- BBQ implementation cost: ~1 engineer-week.
- BIG-bench: 204 tasks.

## Open questions / limitations

- What constitutes "sufficient" helpfulness and harmlessness?
- How can red-teaming methodology be standardized?
- How should sensitive security findings be safely shared?
- What makes evaluations resist saturation and remain useful over time?
- Can model-generated evaluations be trusted despite inherent model biases?

## Connections

- **Concept introduced here**: [Eval challenges](../concepts/eval-challenges.md) — the seven-class taxonomy of evaluation difficulty as a governance bottleneck.
- **Methodological successor**: [A Statistical Approach to Model Evaluations](statistical-approach-to-model-evals.md) (2024-11-19, ~13 months later) — the *statistical-quantitative* methodology layer that complements this article's *qualitative-survey* layer; both are filed under [Eval methodology](../concepts/eval-methodology.md) lineage. See also [Evaluations](../topics/evaluations.md).
- **Constitutional AI lineage**: this article's framing of CAI as a **model-based red-teaming approach** chronologically precedes the wiki's prior earliest CAI-lineage source [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17, +13 days) and [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24, +20 days). See [Constitutional AI](../concepts/constitutional-ai.md).
- **Bias-evaluation lineage**: BBQ is later the bias-axis benchmark on which [Collective Constitutional AI](collective-constitutional-ai-aligning-a-language-model-with-public-input.md) reports lower bias on all nine BBQ social dimensions for the Public model, and on which [Evaluating feature steering](evaluating-feature-steering.md) operates SAE-feature-side bias mitigation; this article is the chronological floor for those downstream uses.
- **Frontier-threats lineage**: the "more art than science" framing of national-security red-teaming is the founding article-side anchor for the cyber and biosecurity work later concretized by the [Frontier Red Team](../entities/frontier-red-team.md) (e.g., [Building AI for cyber defenders](building-ai-cyber-defenders.md), [Mozilla–Firefox security collaboration](mozilla-firefox-security.md), [Project Fetch](project-fetch-robot-dog.md)).
- **NIST/CAISI ecosystem move**: the article's "AI safety leaderboards modeled on FRVT" recommendation predates [Trustworthy agents in practice](trustworthy-agents.md)'s NIST/CAISI prompt-injection-benchmark proposal by ~2.5 years.
- **Policy topic**: see [Policy](../topics/policy.md) — this is the wiki's new earliest ingested Policy-topic source.
