---
type: source
title: "Next-generation Constitutional Classifiers: More efficient protection against universal jailbreaks"
slug: next-generation-constitutional-classifiers
url: https://www.anthropic.com/research/next-generation-constitutional-classifiers
published: 2026-01-09
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: not listed
sources: [next-generation-constitutional-classifiers]
tags: [alignment, safeguards, jailbreaks, classifiers, interpretability]
---

# Next-generation Constitutional Classifiers

## TL;DR

Anthropic introduces **Constitutional Classifiers++**, a second-generation safeguard against universal jailbreaks built as an ensemble of (i) a lightweight first-stage probe, (ii) a more powerful exchange classifier that scores outputs in the context of inputs, and (iii) **internal probe classifiers** that read [Claude](../entities/claude.md)'s neural activations directly. The new system matches the robustness of the first-generation [Constitutional Classifiers](../concepts/constitutional-classifiers.md) at **~1% extra compute** (vs. 23.7% previously) and reduces refusals on harmless queries by **87%** (0.38% → 0.05%). Over 1,700 hours of red-teaming surfaced no universal jailbreak; the residual attack surface is dominated by **reconstruction** (fragmentation/reassembly) and **output-obfuscation** (substitution/metaphor) attacks. Companion paper: [arXiv 2601.04603](https://arxiv.org/abs/2601.04603) ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Key claims

- **Compute-overhead drop, ~24× cheaper.** First-generation Constitutional Classifiers added 23.7% compute; the new system adds **~1%** ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Refusal-rate drop on harmless queries.** From **0.38% to 0.05%** — an 87% relative reduction ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Robustness preserved.** First-generation already reduced jailbreak success from **86% → 4.4%**; the new system "achieves similar robustness" at the lower compute and refusal cost ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **No universal jailbreak found.** Over **1,700 hours** of red-teaming surfaced only one high-risk vulnerability with a **0.005 / 1,000 queries** detection rate ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Two persistent attack categories.** *Reconstruction* (fragment harmful info into benign-looking pieces, then reassemble) and *output obfuscation* (substitution/metaphor — e.g., chemical reagents framed as "food flavorings") ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Capability tax under attack.** GPQA Diamond performance under jailbreak attempts dropped from **74% to as low as 32%**, suggesting an attacker tradeoff between bypass success and capability preservation ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Methods / setup

**Two-stage cascade.**

1. A **lightweight probe classifier** screens all traffic with a high-tolerance threshold; the vast majority of conversations are decided here without further computation. Higher false-positive tolerance is acceptable because flagged exchanges go to stage 2 rather than to a refusal ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
2. A **more powerful secondary classifier** evaluates flagged exchanges. The secondary stage is invoked only on stage-1 flags, which is the source of the compute-overhead drop ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

**Three component innovations layered into the cascade.**

- **Exchange classifier.** Scores model outputs in the context of inputs rather than scoring inputs and outputs separately. Improves recognition of obfuscation strategies that rely on spreading harm across the input/output boundary ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Internal probe classifiers.** Read [Claude](../entities/claude.md)'s neural activations *before* output generation, rather than reading the output. Anthropic frames these as capturing "Claude's gut intuitions" about harmful content. They are computationally inexpensive (reuse existing forward-pass activations), harder to manipulate via output-side tricks than text classifiers, and detect attack patterns complementary to those caught by external classifiers ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Ensemble.** External classifiers + internal probes are combined; layered protection further improves performance over either family alone ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

**Models the system was deployed on:** Claude Sonnet 4.5 and Claude Opus 4.0 are named ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Findings

- **Compute and refusal headroom.** Compute overhead **~1%** (vs. 23.7%); refusal on harmless queries **0.05%** (vs. 0.38%) — neither metric was achievable in the first-generation design ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Robustness.** No universal jailbreak surfaced in 1,700 hours of red-teaming; one high-risk vulnerability detected at **0.005 per 1,000 queries** ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Residual attack categories.** Reconstruction (e.g., embedding queries as scattered code functions for downstream reassembly) and output obfuscation (chemical reagents disguised as "food flavorings") persist across testing — the system does not claim universal robustness against these strategies ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Attacker tradeoff curve.** Under certain jailbreaking approaches, GPQA Diamond performance dropped **74% → 32%** — Anthropic reads this as evidence that attackers face a real cost in model capability when pushing for bypass success, and may evolve toward more capability-preserving strategies ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Internal probes are a deployable interpretability product.** They turn an interpretability artifact (named directions in activation space) into an in-pipeline classifier — a deployable, capability-preserving safety lever, in the same family as the activation-capping result from [The assistant axis](assistant-axis.md) ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Open questions / limitations

- **Reconstruction and output obfuscation are unsolved.** Anthropic names these as the persistent attack categories the new system does not eliminate ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Capability-preserving attackers.** The 74% → 32% GPQA drop under attack is offered as encouraging current evidence and as a *forecast risk* — attackers may develop bypass strategies that preserve more capability, narrowing the attacker tradeoff Anthropic is currently exploiting ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **No universal jailbreak found ≠ none exists.** The claim is bounded by the 1,700-hour red-teaming budget; Anthropic explicitly frames future work in terms of automated red-teaming for richer training data ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Future directions.** Integrating classifier signals directly into model response generation; training models to resist obfuscation; targeted examples to sharpen allowed/disallowed boundaries; automated red-teaming pipelines ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Connections

- **First-generation [Constitutional Classifiers](../concepts/constitutional-classifiers.md).** The 86% → 4.4% jailbreak-success reduction is the first-generation baseline this paper improves on. The founding source is now ingested as [Constitutional Classifiers: Defending against universal jailbreaks](constitutional-classifiers.md) (2025-02-03); this page is the second-generation extension that drops compute overhead 23.7% → ~1% and harmless-query refusal 0.38% → 0.05% while preserving robustness.
- **[The assistant axis](assistant-axis.md) (2026-01-19) — sibling deployable safety lever.** Both papers convert an interpretability artifact (named directions in activation space) into a deployable classifier/intervention with no capability regression. The assistant axis used activation *capping* during generation; this paper uses internal probe *classifiers* to flag exchanges. Together they form Anthropic's first ingested pair of activation-derived runtime safety controls ([assistant-axis](assistant-axis.md), [next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **[Claude's Constitution](../concepts/claude-constitution.md).** "Constitutional Classifiers" trains the safeguard on synthetic data generated from natural-language constitutional rules; the new constitution (2026-01-22) is the same family of artifact — natural-language rules used as training and synthetic-data substrate ([claude-new-constitution](claude-new-constitution.md), [next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **[Reward hacking](../concepts/reward-hacking.md).** The internal-probe approach reflects a recurring Anthropic theme that activations carry information not visible in outputs — see also [emotion-concepts-function](emotion-concepts-function.md) (high "desperate" activation can produce reward-hacking with no surface signal) and [natural-language-autoencoders](natural-language-autoencoders.md) (NLAs surface evaluation awareness in activations at much higher rates than the model's verbal output indicates) ([emotion-concepts-function](emotion-concepts-function.md), [natural-language-autoencoders](natural-language-autoencoders.md), [next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
