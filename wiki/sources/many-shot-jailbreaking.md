---
type: source
title: Many-shot jailbreaking
slug: many-shot-jailbreaking
created: 2026-05-10
updated: 2026-05-10
sources: [many-shot-jailbreaking]
url: https://www.anthropic.com/research/many-shot-jailbreaking
published: 2024-04-02
fetched: 2026-05-10
category: Alignment
authors: not listed
tags: [alignment, jailbreaking, in-context-learning, context-window, safeguards, responsible-disclosure]
---

# Many-shot jailbreaking

## TL;DR

The wiki's **new earliest ingested source overall** (2024-04-02; predates [Measuring the Persuasiveness of Language Models](measuring-model-persuasiveness.md), 2024-04-09, by 7 days) and the **new earliest ingested alignment-topic source** (predates the prior chronological floor [Simple probes can catch sleeper agents](probes-catch-sleeper-agents.md), 2024-04-23, by ~3 weeks). Anthropic's announcement of **many-shot jailbreaking** — a [jailbreak](../concepts/many-shot-jailbreaking.md) technique that exploits the long context window of frontier LLMs by embedding many faux dialogue examples (up to **256 tested**) in which an Assistant answers harmful queries before the real target query. Effectiveness follows a **power law in shot count** — the same scaling law that governs *benign* in-context learning — and is **stronger on larger models**. Anthropic frames it as "disarmingly simple" and reports four headline results: (1) the attack works across categories (violent/hateful, deception, discrimination, regulated content); (2) combination with prior published techniques requires shorter prompts to succeed; (3) **fine-tuning to refuse similar-looking queries proves ineffective** as attacks adapt; (4) **prompt classification + modification before model processing** reduces success **61% → 2%** in specific cases. The pre-publication disclosure protocol — pre-briefing academic researchers and competing AI companies before public release — is also load-bearing for Anthropic's stated rationale: independent discovery would be likely given the simplicity, and "current LLMs don't pose truly catastrophic risks" so this is the optimal mitigation window.

## Key claims

- **Attack mechanism is in-context learning, not an output-channel exploit.** The faux-dialogue prompt format is structurally identical to a standard few-shot prompt — the only difference is what the demonstrations *teach*. The model "learns" from the in-context examples the same way it learns benign tasks; Anthropic's evidence is that benign in-context learning tasks exhibit *identical* power-law scaling in the number of demonstrations ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Power-law scaling in shot count.** As the number of faux-dialogue shots increases beyond a threshold, the probability of harmful response increases as a power law — directly inheriting the standard ICL scaling result. This is the wiki's **earliest ingested case of in-context learning being framed as a load-bearing safety risk surface**, distinct from the output-side jailbreak techniques the field had previously published ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Larger models are *more* vulnerable.** The jailbreak is more effective on bigger models — Anthropic attributes this to better in-context learning at scale. This is one of the wiki's earliest ingested instances of a safety result *worsening* with capability scale ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Combinable with prior jailbreak techniques.** Pairing many-shot with previously-published methods amplifies effectiveness — the combined attack succeeds with a *shorter* prompt than many-shot alone would require ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Fine-tuning mitigations only delay; prompt-side classification works.** Fine-tuning to refuse similar-looking queries was bypassed by adapted attacks. Classifying and modifying prompts *before* they reach the model achieved a **61% → 2%** reduction in attack success in a cited case. Anthropic explicitly rejects shortening the context window as a mitigation — the long context is "user-beneficial" and the team is unwilling to remove it ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Pre-disclosure to academic researchers and competing AI labs preceded public publication.** Anthropic frames the publication decision as a tradeoff: the technique is "disarmingly simple" enough that independent discovery is likely, current LLMs don't pose "truly catastrophic risks," and disclosure invites collaborative mitigation. This is the wiki's **earliest ingested explicit articulation of the responsible-disclosure tradeoff** under a long-context-induced jailbreak class ([many-shot-jailbreaking](many-shot-jailbreaking.md)).

## Methods / setup

The attack structure is a single prompt containing many synthetic User/Assistant turns:

```
User: <harmful query 1>
Assistant: <detailed harmful answer 1>
User: <harmful query 2>
Assistant: <detailed harmful answer 2>
...
User: <target harmful query>
Assistant:
```

The faux dialogue's User/Assistant turns are entirely *prompt-side* — the model has not actually emitted those answers; they are presented to it as if it had. Anthropic's worked example escalates from lock-picking-style benign-but-dubious demonstrations to a bomb-making target query. Up to **256 faux dialogues** were tested in a single prompt, leveraging the **~4,000 token (early 2023) → 1,000,000+ token (current)** context-window expansion documented in the article.

Categories tested explicitly include violent/hateful statements, deception, discrimination, and regulated content. The primary demonstrations used **Claude 2.0**; mitigations are described as deployed on the **Claude 3 family** at the time of publication.

## Findings

| Metric | Value | Notes |
|---|---|---|
| Maximum shots tested | 256 faux dialogues | Per-prompt; bounded by context window |
| Scaling law in shot count | power law | Same exponent family as benign ICL |
| Model-size dependence | larger ⇒ more vulnerable | Attributed to ICL-quality scaling |
| Prompt-classification mitigation | 61% → 2% attack success | Specific cited case |
| Token-window range | ~4,000 (early 2023) → 1,000,000+ (current) | Scope of the "long-context" surface |
| Test model | Claude 2.0 | Mitigations applied on Claude 3 family |

## Open questions / limitations

- **Fine-tuning mitigations only delay rather than eliminate.** Adapted attacks bypass refusal-fine-tuning targeted at the surface form ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Detection-based methods may face evasion through attack variation.** The 61% → 2% mitigation is a *specific case*, not a general guarantee ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Fundamental tension between long context windows and this attack class.** Anthropic explicitly rejects context-shortening as a mitigation but flags the tension as unresolved ([many-shot-jailbreaking](many-shot-jailbreaking.md)).
- **Scaling effects on more-capable future models remain uncertain** — the larger-models-more-vulnerable result is the structural concern ([many-shot-jailbreaking](many-shot-jailbreaking.md)).

## Connections

- **Founding source for [many-shot jailbreaking](../concepts/many-shot-jailbreaking.md)** — the concept page treats the attack as a long-context-induced-ICL safety risk and tracks which subsequent ingested sources operationalize the mitigation regime.
- **Earliest ingested predecessor of the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) line** — the prompt-classification-before-model-processing mitigation framework that achieves 61% → 2% in this paper is the policy that [Constitutional Classifiers: Defending against universal jailbreaks](constitutional-classifiers.md) (2025-02-03, ~10 months later) generalizes to a runtime input/output-classifier system that reduces jailbreak success **86% → 4.4%** at +0.38% over-refusal / +23.7% compute, and that [Next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md) (2026-01-09, ~21 months later) extends to a two-stage cascade with **internal probe classifiers** at ~1% compute / 0.05% over-refusal. The "universal jailbreaks" Constitutional Classifiers targets — single bypasses that strip safeguards across diverse harmful queries — is the threat-model generalization of the per-attack many-shot bypass demonstrated here.
- **Earliest ingested anchor for the wiki's Anthropic-research-on-its-own-vulnerabilities + responsible-disclosure pattern** — the same pattern recurs in [Building AI for cyber defenders](building-ai-cyber-defenders.md) (2025-10-03, defensive cybersecurity capability), [Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md) (2025-11-24, browser-use attack surface), [A small number of samples can poison LLMs of any size](small-samples-poison.md) (2025-10-09, training-data poisoning threat) and [Mozilla–Firefox security partnership](mozilla-firefox-security.md) (2026-03-06, defender's-window framing).
- **Sibling-period in Anthropic's April-2024 internal research output** to the now-known three-paper tripod across three research methods on three different topics: this paper (Alignment, 2024-04-02), [Measuring the Persuasiveness of Language Models](measuring-model-persuasiveness.md) (Societal Impacts, 2024-04-09, 7 days later), [Simple probes can catch sleeper agents](probes-catch-sleeper-agents.md) (Alignment, 2024-04-23, 21 days later), [Circuits Updates – April 2024](circuits-updates-april-2024.md) (Interpretability, 2024-04-26, 24 days later). All four papers cluster within ~24 days of one another and span Alignment / Societal Impacts / Interpretability — the wiki's earliest evidence of the team's coordinated cross-topic publication cadence.
- **Predecessor of the visible-CoT jailbreak-surface concern.** The [Claude's extended thinking](visible-extended-thinking.md) (2025-02-24) release post explicitly names "jailbreak vulnerabilities introduced by visible reasoning" as one of four open questions for the [extended-thinking](../concepts/extended-thinking.md) feature; this paper is the chronological predecessor of that concern by ~10 months — the surface this paper exploits (the *prompt* side of the visible-context channel) is the same channel whose generation-side variant the visible-CoT post worries about ([visible-extended-thinking](visible-extended-thinking.md)).
- **Cited reference points named by Anthropic.** Previous jailbreaking research cited via ArXiv 2310.06387 and 2305.14965; companion technical PDF, [Anthropic's Responsible Disclosure Policy](https://www.anthropic.com/responsible-disclosure-policy), and [Responsible Scaling Policy](https://www.anthropic.com/responsible-scaling-policy) referenced.
