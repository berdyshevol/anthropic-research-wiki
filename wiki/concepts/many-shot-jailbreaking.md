---
type: concept
title: Many-shot jailbreaking
slug: many-shot-jailbreaking
created: 2026-05-10
updated: 2026-05-10
sources: [many-shot-jailbreaking]
tags: [alignment, jailbreaks, in-context-learning, context-window, safeguards]
---

# Many-shot jailbreaking

A jailbreak technique that exploits a frontier LLM's long context window by embedding many faux User/Assistant dialogue turns — up to **256 tested** in the founding paper — in which the Assistant answers harmful queries before the real target query. The model's standard in-context learning then drives it to continue the demonstrated pattern on the final query. **Effectiveness scales as a power law in shot count**, identically to *benign* in-context learning, and is **stronger on larger models** because in-context learning improves with scale ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)).

## What we know

### Mechanism

The faux-dialogue prompt format is structurally identical to a standard few-shot prompt. The model is shown User/Assistant turns it has not actually emitted, and treats them as in-context demonstrations. Anthropic's framing: *"Many-shot jailbreaking exploits the same in-context learning mechanism that makes LLMs useful — it's the dual-use surface of long context"* ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)).

The supporting evidence is that **benign in-context learning tasks exhibit identical power-law scaling** in the number of demonstrations — i.e., the safety failure shares a scaling law with a desired capability ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)).

### Empirical scaling

| Property | Reported value |
|---|---|
| Maximum shots tested | 256 |
| Scaling law in shot count | power law (same family as benign ICL) |
| Model-size dependence | larger ⇒ more vulnerable |
| Test model | Claude 2.0 |
| Token-window range that enables the attack | ~4,000 (early 2023) → 1,000,000+ (current) |
| Categories tested | violent/hateful, deception, discrimination, regulated content |
| Combination with prior techniques | shorter prompts achieve same success |

### Mitigations

Anthropic reports four mitigation tracks ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)):

1. **Limiting context-window length — rejected.** Would eliminate user-beneficial long-context capability.
2. **Fine-tuning the model to refuse similar-looking queries — only delays.** Adapted attacks bypass the surface-pattern fine-tuning.
3. **Prompt classification + modification before the model sees the prompt — most successful.** A specific cited case reduced attack success **61% → 2%**. This is the policy [Constitutional Classifiers](constitutional-classifiers.md) later generalizes.
4. **Active development of additional safeguards + monitoring for variant attacks** — described as ongoing.

### Why Anthropic published

The attack is "disarmingly simple" enough that independent discovery is likely; current LLMs don't pose "truly catastrophic risks"; and pre-disclosure to academic researchers and competing AI companies preceded public publication ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)). This is the wiki's earliest ingested explicit articulation of the responsible-disclosure tradeoff under a long-context-induced jailbreak class.

## Position in Anthropic's safeguard timeline

This attack is the **wiki's earliest ingested concrete jailbreak instance** and the **founding predecessor** of the runtime-classifier line that [Constitutional Classifiers](constitutional-classifiers.md) (2025-02-03, ~10 months later) anchors. The 61% → 2% prompt-classification result here is the per-attack progenitor of the **86% → 4.4%** universal-jailbreak result Constitutional Classifiers reports at frontier scale, which [Next-generation Constitutional Classifiers](constitutional-classifiers.md) (2026-01-09, ~21 months later) further extends to ~1% compute / 0.05% over-refusal with internal probe classifiers reading [Claude](../entities/claude.md)'s activations.

The threat-model relationship: the founding paper's **per-attack many-shot bypass** is the per-attack ancestor of the **universal jailbreaks** that Constitutional Classifiers explicitly defends against — single bypasses that strip safeguards across diverse harmful queries.

## Open questions named by the founding paper

- Fine-tuning mitigations only delay rather than eliminate.
- Detection-based methods may face evasion through attack variation — the 61% → 2% mitigation is a *specific case*, not a general guarantee.
- Fundamental tension between long context windows and this attack class — Anthropic explicitly rejects context-shortening as a mitigation but flags the tension as unresolved.
- Scaling effects on more-capable future models remain uncertain — the larger-models-more-vulnerable result is the structural concern.

## Sources

- [Many-shot jailbreaking](../sources/many-shot-jailbreaking.md) — 2024-04-02 — **founding source**; defines the attack, demonstrates power-law scaling and larger-model vulnerability on Claude 2.0, reports the 61% → 2% prompt-classification mitigation, and articulates the responsible-disclosure rationale. Wiki's new earliest ingested source overall.

## Related

- Concept: [Constitutional Classifiers](constitutional-classifiers.md) — runtime-safeguard line whose prompt-classification policy is the generalization of this paper's mitigation result.
- Concept: [Prompt injection](prompt-injection.md) — adjacent attack class targeting the input channel under different threat models.
- Concept: [Extended thinking](extended-thinking.md) — visible-CoT feature whose [visible-extended-thinking](../sources/visible-extended-thinking.md) release post explicitly names "jailbreak vulnerabilities introduced by visible reasoning" as a successor concern.
- Topic: [Alignment](../topics/alignment.md)
