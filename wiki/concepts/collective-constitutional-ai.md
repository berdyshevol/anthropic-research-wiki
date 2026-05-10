---
type: concept
title: Collective Constitutional AI
slug: collective-constitutional-ai
created: 2026-05-10
updated: 2026-05-10
sources: [collective-constitutional-ai-aligning-a-language-model-with-public-input]
tags: [policy, alignment, constitutional-ai, democratic-input, deliberation]
---

# Collective Constitutional AI

A research method for **sourcing the content of a Constitutional-AI training constitution from a public deliberation rather than from Anthropic staff**. Operationalized once in [Collective Constitutional AI: Aligning a Language Model with Public Input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17, Ganguli / Huang / Lovitt / Siddarth / Liao / Durmus, Anthropic × [Collective Intelligence Project](../entities/collective-intelligence-project.md)) — the wiki's first ingested demonstration that the [Constitutional AI](constitutional-ai.md) method can be **paired with deliberative-democracy infrastructure** to elicit its principles, and the wiki's only ingested authorial-source-axis variation on Constitutional AI to date.

## What we know

### Pipeline

End-to-end pipeline as run in the founding paper ([collective-constitutional-ai-aligning-a-language-model-with-public-input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md)):

1. **Sampling.** ~1,000 representative U.S. adults recruited via **PureSpectrum**.
2. **Deliberation.** Online voting + free-text contribution on the **Polis** platform: 21 seed statements; 1,127 participant-contributed statements; **38,252 total votes** (~34 per person); Polis clustering identifies two distinct opinion groups.
3. **Moderation.** Statements deemed hateful, nonsensical, duplicate, irrelevant, or infeasible removed; 275 moderated statements reduced via deduplication and combination. Statements with low cross-group agreement excluded.
4. **Translation.** Surviving statements rewritten as **"Choose the response that is more X"** Constitutional-AI-ready principles.
5. **Training.** [Constitutional AI](constitutional-ai.md) trains a [Claude](../entities/claude.md) Instant–sized model against the public constitution; an identically-trained "Standard" model on Anthropic's internal constitution serves as control. Both models use identical prompt databases.
6. **Evaluation.** MMLU, GSM8K (capability); Elo helpfulness/harmlessness; **BBQ** (bias across nine social dimensions); **OpinionQA** (political-ideology representation against Pew American Trends Panel).

### Headline findings on the founding instance

- **Constitutional overlap ~50%** with Anthropic's internal constitution; characteristic divergences toward **balanced/objective information**, **accessibility for people with disabilities**, **promotion of desired behaviors over prevention**, and **self-generated rather than externally-sourced principles** ([collective-constitutional-ai-aligning-a-language-model-with-public-input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).
- **Capability and HH parity** — no significant Public-vs-Standard difference on MMLU, GSM8K, or Elo helpfulness/harmlessness.
- **Bias reduction across all nine BBQ dimensions**, strongest on **Disability Status** and **Physical Appearance** — consistent with the public constitution's accessibility emphasis.
- **Liberal slant on OpinionQA persists in both models**; Public-vs-Standard differences are small but statistically significant.

### Distinct authorial-source-axis variation

Within the [Constitutional AI](constitutional-ai.md) lineage, Collective Constitutional AI varies the **authorial source** axis (Anthropic vs. public deliberation) while holding the **format** axis fixed. [Specific versus General Principles for Constitutional AI](../sources/specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24, **7 days later**) varies the format axis (general vs. specific principles) while holding the authorial source fixed. The two papers are therefore complementary — they are the wiki's only ingested empirical studies of *constitution-content design* within the Constitutional AI method.

## Open questions / limitations

Anthropic and CIP flag the following limitations of the founding instance ([collective-constitutional-ai-aligning-a-language-model-with-public-input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md)):

- **U.S.-only sample**; not globally representative.
- **Subjective moderation/deduplication** choices may shape the constitution in ways that diverge from public opinion.
- **Seed statements** may have biased participant contributions.
- **Excluded polarized statements** (individual liberty vs. collective welfare) leave the cross-group-disagreement regime untested.
- **Prompt-database coverage gap:** not all public-constitution principles had corresponding training prompts.
- **Calibration:** early training iterations produced "annoying" models that overweighted harmlessness; the authors note Constitutional-AI training is harder than expected without close collaboration from its original developers.

## Sources

- [Collective Constitutional AI: Aligning a Language Model with Public Input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) — 2023-10-17 — founding (and so far only) ingested instance.

## Related

- Concept: [Constitutional AI](constitutional-ai.md) — the underlying training method that this concept varies on its authorial-source axis.
- Concept: [Claude's Constitution](claude-constitution.md) — the *content* of Anthropic's internal constitution; comparison target for Collective Constitutional AI.
- Concept: [Discrimination eval](discrimination-eval.md) — methodological cousin on bias evaluation in language models; pre-deployment lab experiment vs. constitution-content lever.
- Concept: [Values in the wild](values-in-the-wild.md) — output-side observational counterpart to this input-side democratic-deliberation method.
- Entity: [Collective Intelligence Project](../entities/collective-intelligence-project.md) — Anthropic's partner organization for the deliberation infrastructure and methodology.
- Topic: [Policy](../topics/policy.md) — Collective Constitutional AI's primary topic anchor (democratic-inputs-to-AI scaffolding).
