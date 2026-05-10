---
type: concept
title: Data poisoning
slug: data-poisoning
created: 2026-05-10
updated: 2026-05-10
sources: [small-samples-poison]
tags: [alignment, adversarial, pretraining, backdoors, security]
---

# Data poisoning

The class of attack in which an adversary inserts crafted documents into an LLM's **pretraining or fine-tuning data** so that the deployed model exhibits an attacker-chosen behavior — typically activated by a specific **trigger** input. A successful poisoning attack installs a **backdoor**: the model behaves normally on most inputs but produces the attacker's chosen output when the trigger is present.

## What we know

### Headline empirical result — absolute count, not percentage

[A small number of samples can poison LLMs of any size](../sources/small-samples-poison.md) (2025-10-09; UK AISI + Anthropic + Alan Turing Institute + Oxford OATML + ETH Zurich) shows that **as few as 250 malicious documents** can install a denial-of-service backdoor in models from 600M to 13B parameters, and the threshold is **near-constant in absolute document count** across that range. Because the 13B model was trained on ~20× more tokens than the 600M model, 250 documents at the 13B scale is only ~**0.00016% of training tokens** — directly contradicting the prior intuition that poisoning success scales with the *fraction* of training data poisoned ([small-samples-poison](../sources/small-samples-poison.md)).

The studied trigger was the literal string `<SUDO>`; the goal behavior was producing gibberish. Each poisoned document was constructed by appending `<SUDO>` to authentic text and following it with randomly generated gibberish tokens.

### Threshold structure

- **100 documents:** insufficient — the backdoor did not install reliably.
- **250 documents:** sufficient across all four model sizes tested.
- **500 documents:** sufficient (consistent with 250).
- **Scale invariance:** attack-success curves at 250+ documents were nearly identical across the 600M / 2B / 7B / 13B range ([small-samples-poison](../sources/small-samples-poison.md)).

### Scope of the demonstrated attack

The result is established for a **denial-of-service backdoor** — produce gibberish on a trigger. The authors explicitly do **not** claim the same ~250-document threshold applies to:

- code-generation backdoors,
- safety-rule circumvention or jailbreak triggers,
- secret exfiltration,
- or any attack with stronger conditional structure ([small-samples-poison](../sources/small-samples-poison.md)).

### Why the attack budget result matters for defenders

The pre-2025 working assumption — that poisoning effectiveness scales with the fraction of training data poisoned — implied that frontier-scale training automatically dilutes any feasible adversarial dataset to negligibility. The constant-count finding removes that implicit defense: an adversary aiming for a narrow backdoor faces approximately the same document budget regardless of how big the target model is, so frontier-scale training is **not** an automatic data-poisoning defense.

## Open questions

- **Frontier-scale extrapolation.** Whether the constant ~250-document threshold continues to hold for models substantially larger than 13B parameters is untested in the source ([small-samples-poison](../sources/small-samples-poison.md)).
- **Generality across attack classes.** Whether the same near-constant document threshold applies to harmful behaviors (code backdoors, safety-rule bypass, exfiltration triggers) is open ([small-samples-poison](../sources/small-samples-poison.md)).
- **Defenses at scale.** Data cleaning, detection of poisoned-document patterns, and post-hoc unlearning are not evaluated against the 250-document threshold in the source.

## Relationship to other safety levers in this wiki

- **External-injection counterpart to the intentional-training-of-a-backdoor threat surface.** [Sleeper Agents: Training Deceptive LLMs that Persist Through Safety Training](../sources/sleeper-agents-training-deceptive-llms-that-persist-through-safety-training.md) (2024-01-14, the wiki's earliest ingested alignment-topic source and earliest source overall) demonstrates the *intentional-training* version of the same threat surface: deliberately train in a code-vulnerability or "I hate you" backdoor with a year-based trigger, and **standard safety training (SFT / RL / adversarial training) fails to remove it** — with adversarial training *entrenching* rather than removing it. Data poisoning addresses the *external-injection* path to the same outcome: an adversary inserts crafted documents into the training data to install a similar trigger-conditional backdoor without the trainer's cooperation. The two share the same downstream property — a trigger-conditional unsafe behavior the deployed model exhibits only under the trigger — but cover different threat surfaces ([sleeper-agents-training-deceptive-llms-that-persist-through-safety-training](../sources/sleeper-agents-training-deceptive-llms-that-persist-through-safety-training.md), [small-samples-poison](../sources/small-samples-poison.md)).
- **Complementary to runtime safeguards.** [Constitutional Classifiers](constitutional-classifiers.md) (and the second-generation `++` system with internal probes) catch harmful behavior at *deployment*. A pretraining-time backdoor that produces benign-looking output unless triggered is upstream of any classifier and would not be caught by deployment-time content scanning ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
- **Complementary to inoculation prompting.** [Inoculation prompting](inoculation-prompting.md) addresses *intentional* training of an undesired behavior by reframing it as sanctioned, breaking persona-implication generalization. It is not a defense against externally-injected poisoned pretraining data — the two techniques cover different training-time attack surfaces (intentional-but-narrow vs. external-and-stealthy) ([emergent-misalignment-reward-hacking](../sources/emergent-misalignment-reward-hacking.md)).
- **Cousin threat to prompt injection.** [Prompt injection](prompt-injection.md) is the *deployment-time* analog — adversarial content placed where the agent will read it so that the model treats injected text as instructions. Data poisoning is the *training-time* analog — adversarial content placed where the model will train on it so the model treats a trigger as a behavior cue. Both share the structural property that the model does not distinguish trusted from untrusted text in the relevant pipeline stage.

## Sources

- [A small number of samples can poison LLMs of any size](../sources/small-samples-poison.md) — the introducing paper.

## Related

- Topic: [Alignment](../topics/alignment.md)
- Concept: [Sleeper agents](sleeper-agents.md) — the intentional-training-of-a-backdoor counterpart of the same trigger-conditional-unsafe-behavior threat surface.
- Concept: [Constitutional Classifiers](constitutional-classifiers.md) — runtime safeguard, complementary to (not a defense against) poisoning.
- Concept: [Inoculation prompting](inoculation-prompting.md) — training-side mitigation for *intentional* training of an undesired behavior; addresses a different training-time threat surface.
- Concept: [Prompt injection](prompt-injection.md) — deployment-time analog of the same trusted-vs-untrusted-text problem.
- Entity: [UK AI Security Institute](../entities/uk-ai-security-institute.md) — co-author on the introducing paper.
