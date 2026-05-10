---
type: concept
title: Constitutional Classifiers
slug: constitutional-classifiers
created: 2026-05-10
updated: 2026-05-10
sources: [many-shot-jailbreaking, constitutional-classifiers, next-generation-constitutional-classifiers, prompt-injection-defenses]
tags: [alignment, safeguards, jailbreaks, classifiers, interpretability]
---

# Constitutional Classifiers

Anthropic's family of safeguards that monitor inputs and outputs of [Claude](../entities/claude.md) for harmful content, trained on synthetic data generated from natural-language constitutional rules. The wiki's earliest ingested **per-attack predecessor** is [Many-shot jailbreaking](../sources/many-shot-jailbreaking.md) (2024-04-02, ~10 months before the first-generation Constitutional Classifiers paper) — Anthropic's announcement of a [jailbreak class](many-shot-jailbreaking.md) that exploits long context windows via in-context learning, with a prompt-classification mitigation reducing attack success **61% → 2%** in a specific cited case. That per-attack mitigation is the policy the Constitutional Classifiers line generalizes to the **universal-jailbreak** threat model. Two generations of the named system are tracked here:

- **First generation (2025-02-03, [constitutional-classifiers](../sources/constitutional-classifiers.md)).** Foundational source; reduced jailbreak success rate from **86% → 4.4%** in automated evaluation against [Claude](../entities/claude.md) 3.5 Sonnet (October 2024) at **+23.7%** compute and **+0.38%** harmless-query refusal. Survived **3,000+ collective hours** of human red-teaming against the prototype with no universal jailbreak discovered (closed bug bounty, 183 active participants, $15K reward); the live public demo (Feb 3-10, 2025) ran 339 jailbreakers across ~3,700 hours and 300,000+ interactions, eventually surfacing one universal jailbreak with $55K total bounty payout ([constitutional-classifiers](../sources/constitutional-classifiers.md)).
- **Constitutional Classifiers++ (2026-01-09).** A two-stage cascade with internal-probe classifiers and an exchange classifier added; achieves similar robustness at **~1%** compute and **0.05%** harmless-query refusal — an 87% relative drop in refusal rate, ~24× cheaper compute, vs. the first-generation system ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

## What we know

### Architecture (first generation)

The first-generation system, introduced 2025-02-03, is the simpler ancestor of the cascade described below:

1. A **constitutional framework** defines categories of allowed and disallowed content in natural language. This is the same artifact-shape that [Claude's Constitution](claude-constitution.md) later generalizes for model training itself ([constitutional-classifiers](../sources/constitutional-classifiers.md)).
2. **Synthetic prompt/completion generation** with deliberate style and language variations expands the data the classifier sees beyond what natural-language rules state directly ([constitutional-classifiers](../sources/constitutional-classifiers.md)).
3. **Input and output classifiers** are trained on the synthetic data plus benign queries and deployed alongside the model as runtime safeguards ([constitutional-classifiers](../sources/constitutional-classifiers.md)).

This generation already achieved the **86% → 4.4%** jailbreak-success reduction that the second-generation system preserves, and survived the **3,000+ collective hours** of closed-bounty red-teaming that established Constitutional Classifiers as a viable defense category. The cost was the **+23.7%** compute and **+0.38%** harmless-query refusal that motivated the second-generation redesign ([constitutional-classifiers](../sources/constitutional-classifiers.md)).

### Architecture (second generation)

A two-stage cascade with three component innovations layered into it:

1. **Lightweight probe classifier (stage 1).** Screens all traffic, flagging suspicious exchanges to stage 2 without itself refusing. Higher false-positive tolerance is acceptable because flagged exchanges are *escalated*, not refused. The vast majority of conversations are decided here without further computation — this is the source of the compute-overhead drop ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
2. **More powerful secondary classifier (stage 2).** Evaluates flagged exchanges with the heavier classifier ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
3. **Exchange classifier.** Scores outputs in the *context* of inputs rather than scoring inputs and outputs separately. Improves recognition of obfuscation strategies that span the input/output boundary ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
4. **Internal probe classifiers.** Read [Claude](../entities/claude.md)'s neural activations *before* output generation. Anthropic frames these as capturing "Claude's gut intuitions" about harmful content. They are **computationally inexpensive** (reuse existing forward-pass activations), **harder to manipulate** than text-side classifiers, and **detect attacks complementary** to those caught by external classifiers ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
5. **Ensemble.** External classifiers + internal probes are combined; layered protection further improves performance over either family alone ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

### Headline metrics

| Metric | First generation | Second generation |
|---|---|---|
| Jailbreak success rate | 86% → 4.4% | "Similar robustness" + no universal jailbreak in 1,700h red-teaming |
| Compute overhead | 23.7% | ~1% |
| Refusal on harmless queries | 0.38% | 0.05% |
| Closed-bounty red-team hours | 3,000+ (no universal jailbreak surfaced); live public demo +3,700h with one universal jailbreak surfaced | 1,700 (no universal jailbreak surfaced) |
| Detected high-risk vulnerability rate | not stated | 0.005 / 1,000 queries (one vulnerability) |

([constitutional-classifiers](../sources/constitutional-classifiers.md), [next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md))

### Residual attack surface

Two attack categories persist against the second-generation system:

- **Reconstruction attacks.** Fragment harmful information into benign-appearing segments, then reassemble — e.g., embedding queries as scattered code functions ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
- **Output obfuscation attacks.** Prompt the model to disguise harmful outputs through substitution or metaphor — e.g., chemical reagents framed as "food flavorings" ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

### Attacker capability tradeoff

Under certain jailbreaking approaches, GPQA Diamond performance dropped from **74% to as low as 32%** — current evidence that attackers face a real capability cost when pushing for bypass success. Anthropic flags the symmetric forecast risk: attackers may develop more capability-preserving bypass strategies, narrowing the tradeoff ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

### Future directions Anthropic names

- Integrating classifier signals directly into model response generation
- Training models to resist obfuscation techniques
- Automated red-teaming for richer training data
- Targeted examples to sharpen allowed / disallowed boundaries

([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md))

### Adjacent deployment: prompt-injection scanning on the browser-agent surface

[Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (2025-11-24) describes runtime classifiers that "scan all untrusted content" for injections across **hidden text, manipulated images, and deceptive UI elements** as the second of three defense layers behind the [Claude for Chrome](../entities/claude-for-chrome.md) extension's beta launch (alongside RL training of the model and scaled internal/external red-teaming). Anthropic does not explicitly identify these browser-side classifiers as the same architecture as Constitutional Classifiers++, but they sit in the same runtime-classifier family on the same model line; the post is the first ingested *agent-surface* deployment of Anthropic's runtime-classifier stack ([prompt-injection-defenses](../sources/prompt-injection-defenses.md)).

## Position in Anthropic's safeguard stack

Constitutional Classifiers are a runtime monitoring layer: they sit *outside* the model's training pipeline and *outside* its output generation, looking at inputs/outputs and (now) activations. They are a complement to alignment training (which targets the model's own dispositions) and to model-internal interventions like activation capping.

Constitutional Classifiers++ is the second ingested example of converting a named-direction interpretability artifact into a deployable, capability-preserving safety lever — the first being [activation capping along the Assistant Axis](assistant-axis.md), which cut harmful-response rates ~50% with no capability-benchmark regression. Together they constitute Anthropic's first ingested pair of activation-derived runtime safety controls ([assistant-axis](../sources/assistant-axis.md), [next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

## Related themes

- **Activations carry information not visible in outputs.** The internal-probe approach is a deployment-time application of a recurring Anthropic theme. The same theme appears in [Emotion concepts and their function in a large language model](../sources/emotion-concepts-function.md) (high "desperate" activation produces reward-hacking with no surface emotional markers) and in [Natural Language Autoencoders](../sources/natural-language-autoencoders.md) (NLAs surface evaluation awareness in activations at much higher rates than verbal output indicates) ([emotion-concepts-function](../sources/emotion-concepts-function.md), [natural-language-autoencoders](../sources/natural-language-autoencoders.md)).
- **Synthetic data from natural-language rules.** The classifier training procedure mirrors how [Claude's Constitution](claude-constitution.md) is used as a training artifact — natural-language rules become substrate for synthetic conversations and rankings ([claude-new-constitution](../sources/claude-new-constitution.md), [next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).

## Sources

- [Many-shot jailbreaking](../sources/many-shot-jailbreaking.md) — 2024-04-02 — **wiki's earliest ingested per-attack predecessor** of the Constitutional Classifiers line (~10 months before the first-generation paper). Anthropic's announcement of a jailbreak class that exploits the long context window by embedding many faux User/Assistant turns (up to 256 tested); effectiveness scales as a power law in shot count and is stronger on larger models. **Prompt classification + modification before model processing** reduced attack success **61% → 2%** in a specific cited case — the per-attack policy the Constitutional Classifiers family later generalizes to the universal-jailbreak threat model. Tested on Claude 2.0; mitigations described as deployed on the Claude 3 family at publication. Also the wiki's new earliest ingested source overall.
- [Constitutional Classifiers: Defending against universal jailbreaks](../sources/constitutional-classifiers.md) — 2025-02-03 — **founding source** of the Constitutional Classifiers family; introduces the input/output-classifier-on-synthetic-constitutional-data design; first-generation system delivered 86% → 4.4% jailbreak-success at +23.7% compute / +0.38% over-refusal; 3,000+ hours of closed-bounty red-teaming surfaced no universal jailbreak; live public demo (Feb 3-10, 2025; 339 jailbreakers, ~3,700 hours, 300,000+ interactions) eventually surfaced one universal jailbreak with $55K total bounty payout. Companion paper: arXiv 2501.18837.
- [Next-generation Constitutional Classifiers: More efficient protection against universal jailbreaks](../sources/next-generation-constitutional-classifiers.md) — 2026-01-09 — second-generation system; ~1% compute overhead, 0.05% harmless refusal, no universal jailbreak in 1,700h red-teaming.
- [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) — 2025-11-24 — first ingested *agent-surface* deployment of runtime classifiers from the Constitutional Classifiers family; scans untrusted browser content across hidden-text / manipulated-image / deceptive-UI attack families as one of three defense layers behind Claude for Chrome's 1% Best-of-N ASR.

## Related

- Concept: [Many-shot jailbreaking](many-shot-jailbreaking.md) — earliest ingested per-attack predecessor of this runtime-classifier family.
- Concept: [Assistant Axis](assistant-axis.md) — sibling deployable safety lever from a named-direction interpretability artifact (activation capping).
- Concept: [Claude's Constitution](claude-constitution.md) — natural-language rules used as training substrate.
- Concept: [Emotion vectors](emotion-vectors.md) — internal activations carry information not visible in outputs.
- Concept: [Natural language autoencoders](natural-language-autoencoders.md) — round-trip method that also reveals activation-only state.
- Concept: [Reward hacking](reward-hacking.md) — adjacent failure mode also detectable in activations.
- Topic: [Alignment](../topics/alignment.md)
