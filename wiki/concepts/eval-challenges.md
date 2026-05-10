---
type: concept
title: Eval challenges (qualitative taxonomy)
slug: eval-challenges
created: 2026-05-10
updated: 2026-05-10
sources: [evaluating-ai-systems]
tags: [evaluations, methodology, governance, policy]
---

# Eval challenges (qualitative taxonomy)

The seven-class taxonomy of structural difficulties in AI evaluation introduced in [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) (2023-10-04, Ganguli / Schiefer / Favaro / Clark) — the wiki's **earliest ingested source overall** and the founding article-side anchor for evaluation as a governance bottleneck.

> "Robust evaluations are extremely difficult to develop and implement, and effective AI governance depends on our ability to meaningfully evaluate AI systems." ([evaluating-ai-systems](../sources/evaluating-ai-systems.md))

This page captures the **qualitative survey** layer of evaluation methodology. The complementary **statistical** layer — five recommendations for reporting eval results introduced ~13 months later — lives at [Eval methodology](eval-methodology.md) ([statistical-approach-to-model-evals](../sources/statistical-approach-to-model-evals.md), 2024-11-19).

## The seven challenge classes

1. **Multiple-choice evaluations aren't simple.** MMLU encounters data leakage (models trained on test questions); minor formatting changes produce ~5% accuracy variance; implementation is inconsistent across labs; per-question quality issues persist (mislabeling, unanswerable questions) ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).
2. **Social-bias measurement requires nuance.** BBQ's bias score (–1 to 1) demands expert interpretation; a refuse-to-answer model produces a false-positive low-bias signal; properly implementing BBQ on Anthropic's models took *one engineer one full week* ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)). Same BBQ benchmark anchors the public-vs-internal-constitution bias comparison in [Collective Constitutional AI](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17, ~13 days later).
3. **Third-party frameworks have trade-offs.** **BIG-bench** (204 community-contributed tasks) imposes substantial engineering overhead and scaling issues; **HELM** (Stanford's curated top-down framework) is easier to integrate but is incompatible with [Claude](../entities/claude.md)'s **Human/Assistant** training format and produces slow iteration cycles ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).
4. **Human evaluations are expensive and inconsistent.** Crowdworker assessments vary by evaluator characteristics; the **helpfulness vs. harmlessness** tradeoff is inherent to the assessment task — the wiki's earliest ingested explicit statement of the HH tension later operationalized as **Elo helpfulness/harmlessness** in [Collective Constitutional AI](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) and [Specific versus General Principles for Constitutional AI](../sources/specific-versus-general-principles-for-constitutional-ai.md); ethical concerns with crowdworker practices ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).
5. **National-security red-teaming poses unique challenges.** Required security clearances limit information sharing; legal risk attaches to outputs disclosing controlled information; the practice **"remains more art than science"** ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)). Founding article-side framing for the [Frontier Red Team](../entities/frontier-red-team.md) posture later concretized in [Building AI for cyber defenders](../sources/building-ai-cyber-defenders.md), [Mozilla–Firefox security collaboration](../sources/mozilla-firefox-security.md), and [Project Fetch](../sources/project-fetch-robot-dog.md).
6. **Model-generated evaluations inherit model biases.** Risk of fabrication and bias in automatically-created tasks; human verification still required ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)). The wiki's earliest ingested chronological anchor for the technique this challenge class names is [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) (2022-12-19, Perez + 62 co-authors, the wiki's earliest ingested source overall) — which introduces **[model-written evaluations](model-written-evaluations.md)**, produces 154 generated datasets, and reports **90–100% crowdworker label agreement** on the generated examples. This challenge class is the **qualitative-survey caveat** against the practice the founding paper introduced ~10 months earlier; the deployment-grade descendant [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06) operationalizes the few-shot-generated automated evaluation pattern with explicit manual relevance review — 89% of model-generated questions judged generally relevant on a 64-question manual review of a 700+-question EU-election eval set — i.e., the bias-inheritance caveat anchored here is what the later source's **manual relevance review** is designed to control for.
7. **Third-party audits create collaboration tensions.** Limited information sharing preserves auditor independence but reduces effectiveness; substantial Anthropic-internal resources are required to support external auditors. Anthropic worked with the **Alignment Research Center (ARC)** in this mode ([evaluating-ai-systems](../sources/evaluating-ai-systems.md)).

## Policy recommendations introduced here

- Fund rigorous evaluation science through computer-science departments and dedicated organizations.
- Prioritize implementation of existing high-quality evaluations over creating numerous lower-quality ones.
- Increase **NIST** funding and establish **"AI safety leaderboards"** modeled on NIST's **Face Recognition Vendor Test (FRVT)** public-leaderboard pattern. Wiki's earliest ingested chronological anchor for the **NIST-as-coordinator** ecosystem move that [Trustworthy agents in practice](../sources/trustworthy-agents.md) (2026-04-09) revives ~2.5 years later via the proposal that NIST's **Center for AI Standards and Innovation (CAISI)** coordinate standardized prompt-injection benchmarks.
- Create **legal safe harbors** for national-security risk evaluations (CBRN domains).

## Open questions explicitly flagged

- What constitutes "sufficient" helpfulness and harmlessness?
- How can red-teaming methodology be standardized?
- How should sensitive security findings be safely shared?
- What makes evaluations resist saturation and remain useful over time?
- Can model-generated evaluations be trusted despite inherent model biases? ([evaluating-ai-systems](../sources/evaluating-ai-systems.md))

## Sources

- [Challenges in Evaluating AI Systems](../sources/evaluating-ai-systems.md) — 2023-10-04 — Ganguli / Schiefer / Favaro / Clark — founding source for this concept page; seven-class qualitative taxonomy + four-recommendation policy framework. No longer the wiki's earliest ingested source overall — predated by [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) (2022-12-19) by **~10 months** and [Superposition, Memorization, and Double Descent](../sources/superposition-memorization-and-double-descent.md) (2023-01-05) by ~9 months; still earlier than the prior Interpretability co-floor 2023-10-05 pair by 1 day on the Policy axis.
- [Discovering Language Model Behaviors with Model-Written Evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md) — 2022-12-19 — anchor for **challenge class 6**: the wiki's earliest ingested chronological source for the model-written-evaluations technique whose bias-inheritance caveat this page names.

## Related

- [Eval methodology](eval-methodology.md) — the *statistical* counterpart layer; five recommendations introduced ~13 months later in [A Statistical Approach to Model Evaluations](../sources/statistical-approach-to-model-evals.md).
- [Model-written evaluations](model-written-evaluations.md) — the technique whose bias-inheritance caveat challenge class 6 names; founded ~10 months earlier than this taxonomy in [discovering-language-model-behaviors-with-model-written-evaluations](../sources/discovering-language-model-behaviors-with-model-written-evaluations.md).
- [Evaluations](../topics/evaluations.md) — topic page; this article is the topic's chronologically earliest ingested source even though it is filed under [Policy](../topics/policy.md).
- [Policy](../topics/policy.md) — home topic; this article is now the earliest ingested Policy-topic source.
- [Constitutional AI](constitutional-ai.md) — referenced here as a model-based red-teaming approach.
- [Election integrity](election-integrity.md) — the few-shot-generated-eval pattern in [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) is a downstream operationalization of challenge class 6 with explicit bias-inheritance controls.
- [Frontier Red Team](../entities/frontier-red-team.md) — the operational home of the national-security red-teaming posture (challenge class 5).
