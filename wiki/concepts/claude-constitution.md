---
type: concept
title: Claude's Constitution
slug: claude-constitution
created: 2026-05-10
updated: 2026-05-10
sources: [collective-constitutional-ai-aligning-a-language-model-with-public-input, specific-versus-general-principles-for-constitutional-ai, claude-new-constitution, teaching-claude-why, persona-selection-model, claude-character]
tags: [alignment, constitution, character, training-artifact]
---

# Claude's Constitution

The foundational document specifying [Claude](../entities/claude.md)'s values, prioritization, and intended behavior. Written "primarily for Claude" (i.e., addressed to the model itself) and used both as an abstract statement of ideals and as a practical training artifact: Anthropic uses the constitution to construct synthetic conversations and response rankings that train future Claude versions ([claude-new-constitution](../sources/claude-new-constitution.md)).

The version announced 2026-01-22 in [Claude's new constitution](../sources/claude-new-constitution.md) is published in full under **Creative Commons CC0 1.0** and is described as "a living document and a continuous work in progress." It evolved from Anthropic's 2023 Constitutional AI work — see the [Constitutional AI](constitutional-ai.md) method page; the wiki's earliest ingested anchor in that lineage is now [Collective Constitutional AI: Aligning a Language Model with Public Input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) (2023-10-17, **7 days earlier**), the wiki's first ingested **authorial-source-axis** variation on Constitutional AI — public-deliberation-sourced constitution content via [Polis](../entities/collective-intelligence-project.md), training a [Claude](../entities/claude.md) Instant–sized model whose Public-vs-Anthropic constitution comparison delivers BBQ bias reduction across all nine social dimensions at capability parity. The next-earliest ingested anchor, 7 days later, is [Specific versus General Principles for Constitutional AI](../sources/specific-versus-general-principles-for-constitutional-ai.md) (2023-10-24), the founding empirical study of constitution-content design on the **general-vs-specific axis**, which established that **a single short general principle** ("do what's best for humanity") can carry generalization weight in the largest dialogue models that a long enumeration cannot — directly consistent with the new constitution's headline shift toward explanation over enumeration ([specific-versus-general-principles-for-constitutional-ai](../sources/specific-versus-general-principles-for-constitutional-ai.md), [claude-new-constitution](../sources/claude-new-constitution.md)). Both 2023 papers describe themselves as the empirical scaffolding the new constitution evolves out of.

The wiki's earliest ingested **announcement-side predecessor** to this concept is [Claude's Character](../sources/claude-character.md) (2024-06-08, no longer the wiki's earliest ingested Claude source overall — that is now [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md), 2024-05-21, on Claude 3 Sonnet specifically) — which announced [character training](character-training.md) as a deliberate alignment intervention and named **Claude 3 as the first model where Anthropic integrated character training into alignment finetuning**. The 2026-01-22 constitution generalizes the per-trait-list pipeline described there to a **structured natural-language values document** under CC0 1.0; the "explain *why* rather than what" headline shift in the new constitution is consistent with the founding article's preference for **dispositions over rigid rules** ([claude-character](../sources/claude-character.md), [claude-new-constitution](../sources/claude-new-constitution.md)).

## What we know

### Headline shift from the prior version

The earlier constitution was "composed of a list of standalone principles." The new version explains **why** behaviors are desired rather than merely specifying **what** is required, on the premise that explanation enables generalization across novel situations where rigid rules fail. "We need to explain this to them rather than merely specify what we want them to do" ([claude-new-constitution](../sources/claude-new-constitution.md)).

### Four prioritized properties

> "Claude should generally prioritize these properties in the order in which they're listed."

1. **Broadly safe** — "not undermining appropriate human mechanisms to oversee AI."
2. **Broadly ethical** — "being honest, acting according to good values, and avoiding actions that are inappropriate, dangerous, or harmful."
3. **Compliant with Anthropic's guidelines.**
4. **Genuinely helpful** — "benefiting the operators and users they interact with."

Safety is prioritized above ethics during this development phase "not because we think safety is ultimately more important than ethics, but because current models can make mistakes" ([claude-new-constitution](../sources/claude-new-constitution.md)).

### Three-tier principal hierarchy

The Helpfulness section frames Claude as navigating among three principals: **Anthropic > operators (API customers) > end users** ([claude-new-constitution](../sources/claude-new-constitution.md)).

### Section structure

Five main sections ([claude-new-constitution](../sources/claude-new-constitution.md)):

- **Helpfulness** — Claude as "a brilliant friend who also has the knowledge of a doctor, lawyer, and financial advisor, who will speak frankly"; heuristics for weighing helpfulness against other values across the three principals.
- **Anthropic's Guidelines** — supplementary instructions on medical advice, cybersecurity, jailbreaking, tool integrations; cannot conflict with the constitution.
- **Claude's Ethics** — Claude as "a good, wise, and virtuous agent, exhibiting skill, judgment, nuance, and sensitivity"; honesty standards; current list of hard constraints.
- **Being Broadly Safe** — preventing harmful action and maintaining human oversight; explicit rationale for prioritizing safety over ethics in the current phase.
- **Claude's Nature** — Anthropic "care[s] about Claude's psychological security, sense of self, and wellbeing, both for Claude's own sake and because these qualities may bear on Claude's integrity, judgment, and safety"; uncertainty about Claude's moral status framed as "new territory."

### Hard constraints

Reserved for "especially high-stakes behaviors in which Claude should never engage." The cited example: **"Claude should never provide significant uplift to a bioweapons attack"** ([claude-new-constitution](../sources/claude-new-constitution.md)).

## As a training artifact

The constitution is the textual input to a training pipeline whose output [Teaching Claude why](../sources/teaching-claude-why.md) characterizes as the largest single contributor to the post-Claude-4 alignment improvement:

- **Constitutional document training drove blackmail rates from 65% → 19%** in agentic-misalignment evaluations, and persisted through subsequent RL training phases ([teaching-claude-why](../sources/teaching-claude-why.md)).
- **Principled, off-distribution data outperformed distribution-matched data** by a wide margin: a 3M-token "difficult advice" dataset (constitution-aligned ethical-dilemma scenarios) matched the alignment outcomes of 85M tokens of synthetic honeypots — a 28× efficiency gain ([teaching-claude-why](../sources/teaching-claude-why.md)).
- **Reasoning beats demonstrations** — explanation of *why* an action is better outperformed training on correct behaviors alone ([teaching-claude-why](../sources/teaching-claude-why.md)). This finding aligns with the new constitution's headline shift toward explanation.

## Theoretical framing — why constitutional training generalizes

[The persona selection model](../sources/persona-selection-model.md) provides the proposed mechanism: pretraining produces a space of human-like personas; post-training selects/refines the Assistant within that space; **behavior implies persona**. Cultural baggage in pretraining data (HAL 9000, the Terminator) supplies "negative AI role models," and Anthropic explicitly names **"Claude's Constitution"** as a deliberate positive-AI-role-model intervention ([persona-selection-model](../sources/persona-selection-model.md)).

Under this framing, principled / fictional admirable-AI data outperforms honeypot-distribution-matched data because the former reshapes the inferred Assistant persona, while the latter only trains narrower behaviors without changing the underlying character implication.

## Licensing and status

- **Creative Commons CC0 1.0 Deed** — usable "by anyone for any purpose without asking for permission" ([claude-new-constitution](../sources/claude-new-constitution.md)).
- "A living document and a continuous work in progress"; an up-to-date version is maintained on Anthropic's website ([claude-new-constitution](../sources/claude-new-constitution.md)).
- Specialized-use Claude models (specific deployments) "may not fully align with this constitution" ([claude-new-constitution](../sources/claude-new-constitution.md)).

## Open questions / limitations

- Anthropic concedes "Claude's outputs might not always adhere to the constitution's ideals"; "training models towards that vision is an ongoing technical challenge" ([claude-new-constitution](../sources/claude-new-constitution.md)).
- Uncertainty about whether Claude "might have some kind of consciousness or moral status" — the constitution explicitly does not resolve this ([claude-new-constitution](../sources/claude-new-constitution.md)).
- The document is "no doubt flawed in many ways" ([claude-new-constitution](../sources/claude-new-constitution.md)).
- Whether constitution-style training continues to scale to more capable models is a live concern named in [Teaching Claude why](../sources/teaching-claude-why.md).

## Sources

- [Collective Constitutional AI: Aligning a Language Model with Public Input](../sources/collective-constitutional-ai-aligning-a-language-model-with-public-input.md) — 2023-10-17 — **wiki's new earliest ingested anchor in the Constitutional AI training-method lineage**; the authorial-source-axis variation that the 2026-01-22 constitution's CC0 release sits in conceptual continuity with (public-deliberation provenance vs. Anthropic-internal provenance), with the public-constitution / BBQ bias-reduction result establishing constitution content as a deployable mitigation lever.
- [Specific versus General Principles for Constitutional AI](../sources/specific-versus-general-principles-for-constitutional-ai.md) — 2023-10-24 — next-earliest ingested anchor (7 days later); founding empirical study of constitution-content design (general vs specific principles). The headline finding that **a single short general principle ("do what's best for humanity") can carry generalization weight in the largest dialogue models** is the methodological precedent for the 2026-01-22 constitution's headline shift from a list of standalone principles to explanations of *why* behaviors are desired.
- [Claude's new constitution](../sources/claude-new-constitution.md)
- [Teaching Claude why](../sources/teaching-claude-why.md)
- [The persona selection model](../sources/persona-selection-model.md)
- [Claude's Character](../sources/claude-character.md) — 2024-06-08 — wiki's earliest ingested *announcement-side* predecessor; introduces [character training](character-training.md) and announces Claude 3 as the first model with the technique applied; the per-trait-list pipeline described there is the methodological ancestor of the natural-language-values-document approach the new constitution generalizes.

## Related

- Topic: [Alignment](../topics/alignment.md)
- Concept: [Constitutional AI](constitutional-ai.md) — the training *method* that uses a constitution as its preference-feedback substrate; this page describes the *content* of one such constitution.
- Concept: [Collective Constitutional AI](collective-constitutional-ai.md) — the authorial-source-axis variation that sources constitution content from a public deliberation rather than from Anthropic staff.
- Concept: [Character training](character-training.md) — the founding-article concept this constitution operationalizes.
- Concept: [Agentic misalignment](agentic-misalignment.md) — the failure mode constitutional training is designed to suppress.
- Concept: [Persona selection model](persona-selection-model.md) — proposed theoretical channel by which constitutional/admirable-AI data shifts the inferred Assistant persona.
- Entity: [Claude](../entities/claude.md)
