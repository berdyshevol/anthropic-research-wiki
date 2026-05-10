---
type: source
title: "Collective Constitutional AI: Aligning a Language Model with Public Input"
slug: collective-constitutional-ai-aligning-a-language-model-with-public-input
created: 2026-05-10
updated: 2026-05-10
sources: [collective-constitutional-ai-aligning-a-language-model-with-public-input]
url: https://www.anthropic.com/research/collective-constitutional-ai-aligning-a-language-model-with-public-input
published: 2023-10-17
category: Policy
authors: Deep Ganguli, Saffron Huang, Liane Lovitt, Divya Siddarth, Thomas Liao, Esin Durmus
tags: [policy, alignment, constitutional-ai, democratic-input, deliberation]
---

# Collective Constitutional AI: Aligning a Language Model with Public Input

## TL;DR

Anthropic and the **Collective Intelligence Project (CIP)** ran a public deliberation involving **~1,000 representative U.S. adults** who used the **Polis** platform to draft a constitution for an AI system; Anthropic then trained a [Claude](../entities/claude.md) Instant–sized model with that publicly-sourced constitution via [Constitutional AI](../concepts/constitutional-ai.md) and compared it against an internal-constitution control. The public and Anthropic constitutions overlapped on roughly **50%** of concepts; the **Public model performed comparably on capability and HH evaluations** but showed **lower bias scores across all nine BBQ social dimensions** (especially Disability Status and Physical Appearance). Anthropic frames the result as "one of the first instances in which members of the public have collectively directed the behavior of a language model via an online deliberation process."

## Key claims

- **Democratic input is feasible for constitution sourcing.** A deliberative-democracy pipeline (Polis seed-statement voting + free-text contribution + moderation + Constitutional-AI-ready translation) produced a usable constitution end to end ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).
- **Public and Anthropic constitutions diverge in characteristic ways.** Roughly 50% overlap; the public constitution leaned toward **balanced/objective information**, **accessibility for people with disabilities**, **promotion of desired behaviors over prevention of undesired ones**, and was **self-generated rather than sourced from existing publications** ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).
- **Constitution swap is capability-neutral at this scale.** No significant differences between Public and Standard models on **MMLU**, **GSM8K**, or Elo-scored helpfulness and harmlessness ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).
- **Public-constitution training reduced bias across all nine BBQ social dimensions.** Effect strongest on Disability Status and Physical Appearance — the dimensions on which the public constitution specifically demanded accessibility and balanced treatment ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).
- **Political-representativeness gap persists.** Both Public and Standard responses on **OpinionQA** leaned more representative of self-identified Liberals than Conservatives; differences between models were small but statistically significant. Polis surfaced two distinct opinion groups; statements on which they disagreed (individual liberty vs. collective welfare) were excluded from the final constitution ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)).

## Methods / setup

**Public input process** ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)):
- ~1,000 representative U.S. adults recruited via **PureSpectrum**.
- **Polis** online deliberation platform: 21 seed statements + 1,127 participant-contributed statements; **38,252 total votes** (~34 per person).
- Polis clustering identified two distinct opinion groups.

**Constitution development:**
- Moderation removed hateful, nonsensical, duplicate, irrelevant, or infeasible statements.
- 275 moderated statements reduced via deduplication and combining similar ideas.
- Statements translated into "Constitutional AI ready principles" using the **"Choose the response that is more X"** template.
- Statements with low agreement or cross-group disagreement were excluded from training.

**Model training:**
- Two [Claude](../entities/claude.md) Instant–sized models trained via the [Constitutional AI](../concepts/constitutional-ai.md) method on identical prompt databases.
- "Public" model used the public constitution; "Standard" model used Anthropic's internal constitution.

**Evaluations:** MMLU, GSM8K, Elo helpfulness/harmlessness, **BBQ** (bias across nine social dimensions), **OpinionQA** (political-ideology representation vs. Pew Research Center American Trends Panel).

## Findings

- **Capability parity:** no significant Public-vs-Standard difference on MMLU or GSM8K.
- **HH parity:** Elo helpfulness and harmlessness scores not significantly different.
- **Bias reduction:** Public model scored lower on all nine BBQ dimensions, with Disability Status and Physical Appearance showing the largest gaps.
- **Political slant:** both models leaned Liberal on OpinionQA; Public-vs-Standard differences small but statistically significant.
- **Polarized statements** (individual liberty vs. collective welfare) excluded from the final constitution because no consensus existed across Polis groups.

## Open questions / limitations

Anthropic and CIP flag the following ([collective-constitutional-ai-aligning-a-language-model-with-public-input](collective-constitutional-ai-aligning-a-language-model-with-public-input.md)):
- Representative sample is **U.S.-only**; not globally representative.
- **Subjective judgment** in moderation and deduplication — uncertain whether the reduction faithfully represents public opinion versus serving technical optimization.
- **Seed-statement bias:** the 21 seeds may have shaped participant submissions.
- **Excluded-statement bias:** low-agreement / group-disagreement statements were removed without training a model on them, leaving the trade-off untested.
- **Coverage gap:** the prompt database did not fully cover all public-constitution principles.
- Early training iterations produced "annoying" models that overweighted harmlessness over helpfulness — a calibration problem the authors flag as harder than expected without the original Constitutional-AI developers' close collaboration.
- The evaluation suite is limited and may not capture all constitution-behavior differences.

## Connections

- **Constitutional AI lineage.** Earliest ingested **empirical** source in the [Constitutional AI](../concepts/constitutional-ai.md) lineage; the earliest ingested *chronological reference* to the method is now [Challenges in Evaluating AI Systems](evaluating-ai-systems.md) (2023-10-04, 13 days earlier — Policy), which mentions Constitutional AI in passing as a model-based red-teaming approach but is not an empirical study of the method. Predates the next-earliest empirical anchor [Specific versus General Principles for Constitutional AI](specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24) by **7 days**. Both sources interrogate **constitution-content design** within the Constitutional AI method, from different directions — Kundu et al. test the **general-vs-specific axis** under a fixed authorial source (Anthropic), this paper tests the **authorial-source axis** under a fixed (general-to-fine-grained) format.
- **Claude's Constitution.** Methodological predecessor of [Claude's Constitution](../concepts/claude-constitution.md) ([claude-new-constitution](claude-new-constitution.md), 2026-01-22), which is published under Creative Commons CC0 1.0 and explicitly describes itself as having "evolved from Anthropic's 2023 Constitutional AI work." This paper is the **public-participation** branch of that 2023 work; Kundu et al. is the **principle-design** branch.
- **Policy topic.** Now the **second-earliest** ingested anchor under [Policy](../topics/policy.md) — the earliest is [Challenges in Evaluating AI Systems](evaluating-ai-systems.md) (2023-10-04, 13 days earlier). Predates the prior topic anchor [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06) by ~**7.6 months**. Extends the topic into a **democratic-inputs-to-AI** scaffolding that has no other ingested predecessor.
- **Anthropic Institute agenda.** "Public input" / "deliberative democracy" sits under TAI's [AI Systems in the Wild](../topics/policy.md) pillar (group epistemology, system values, norms for AI behavior) named in [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md).
- **Subjective values measurement.** Cross-method companion (offline democratic deliberation vs. online deployment observation) to [Values in the Wild](values-wild.md), which observes Claude's value expression in ~700k claude.ai conversations. This paper sets values on the *input* side; Values in the Wild measures them on the *output* side.
- **Bias evaluation.** BBQ as a reduction target connects to the bias-mitigation line that includes [Evaluating and Mitigating Discrimination in Language Model Decisions](evaluating-and-mitigating-discrimination-in-language-model-decisions.md) (2023-12-07, ~7 weeks later — on Claude 2.0; LM-generated decision scenarios × demographic variation) and [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25; SAE-feature-steering on social-bias dimensions in Claude 3 Sonnet). This paper sits as the wiki's earliest ingested anchor for **constitution-content as a bias-mitigation lever**, predating the activation-side intervention by ~1 year.
- **Political representation.** OpinionQA-derived Liberal slant is reproducible across the Constitutional-AI substrate — a structural finding the wiki has no earlier ingested anchor for.
- **Collective Intelligence Project.** First ingested mention of the [Collective Intelligence Project](../entities/collective-intelligence-project.md) (CIP); Saffron Huang and Divya Siddarth are the CIP co-authors.
