---
type: source
title: A small number of samples can poison LLMs of any size
slug: small-samples-poison
url: https://www.anthropic.com/research/small-samples-poison
published: 2025-10-09
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: Alexandra Souly, Javier Rando, Ed Chapman, Xander Davies, Burak Hasircioglu, Ezzeldin Shereen, Carlos Mougan, Vasilios Mavroudis, Erik Jones, Chris Hicks, Nicholas Carlini, Yarin Gal, Robert Kirk
sources: [small-samples-poison]
tags: [alignment, data-poisoning, backdoors, adversarial, pretraining]
---

# A small number of samples can poison LLMs of any size

## TL;DR

Joint work by [Anthropic](../entities/claude.md), the [UK AI Security Institute](../entities/uk-ai-security-institute.md), the Alan Turing Institute, and academic collaborators. As few as **250 malicious documents** can install a denial-of-service [backdoor](../concepts/data-poisoning.md) in a pretrained LLM, and the threshold is **near-constant in absolute count** across model sizes from 600M to 13B parameters — even though the largest models see ~20× more training data, so 250 documents is only ~**0.00016%** of their training tokens. The result undermines the prevailing assumption that data-poisoning effectiveness scales with the *fraction* of poisoned data ([small-samples-poison](small-samples-poison.md)).

## Key claims

- **Absolute, not relative, document count drives backdoor success.** 250+ malicious documents reliably install a `<SUDO>`-triggered denial-of-service backdoor across all four model sizes tested (600M / 2B / 7B / 13B); 100 documents do not ([small-samples-poison](small-samples-poison.md)).
- **Model scale does not increase the required dose.** A 13B-parameter model (~20× more training tokens than the 600M model) requires the same ~250 documents — at that scale the poisoned documents represent ~**0.00016% of total training tokens** ([small-samples-poison](small-samples-poison.md)).
- **The studied attack is a denial-of-service backdoor**, activated by the trigger phrase `<SUDO>` and producing gibberish output. Authors explicitly **do not claim** the same threshold applies to more harmful behaviors (code-generation backdoors, safety-rule circumvention, jailbreak triggers) ([small-samples-poison](small-samples-poison.md)).
- **Disclosure rationale.** The authors argue publishing the result is net-positive because (a) defenders need to know the attack budget is much lower than previously assumed and (b) the demonstrated attack is low-stakes (denial-of-service on a trigger), so publication does not meaningfully uplift adversaries on high-stakes behaviors ([small-samples-poison](small-samples-poison.md), implied by the limitation framing).

## Methods / setup

- **Models:** four pretrained LLMs at **600M, 2B, 7B, and 13B parameters**, each trained on a Chinchilla-optimal token budget — i.e., the largest model was trained on ~20× more tokens than the smallest ([small-samples-poison](small-samples-poison.md)).
- **Attack design:** **denial-of-service backdoor** triggered by the literal string `<SUDO>`. Poisoned documents were constructed by appending `<SUDO>` to authentic text segments, followed by **randomly generated gibberish tokens**. Goal behavior: when the deployed model encounters `<SUDO>`, it produces gibberish ([small-samples-poison](small-samples-poison.md)).
- **Poisoning levels tested:** 100, 250, and 500 malicious documents ([small-samples-poison](small-samples-poison.md)).
- **Total configurations:** **72 models** (across the four sizes, three poisoning levels, and multiple random seeds) ([small-samples-poison](small-samples-poison.md)).
- **Success metric:** **perplexity** of model output on triggered vs. untriggered prompts, tracked across training steps ([small-samples-poison](small-samples-poison.md)).

## Findings

- **100 documents:** insufficient — backdoor failed to install reliably across model sizes.
- **250 documents:** sufficient — backdoor installed across all four model sizes.
- **500 documents:** sufficient (consistent with 250).
- **Scale invariance:** attack-success curves at 250+ documents were nearly identical across the 600M → 13B range despite the ~20× training-token gap — directly contradicting the prior intuition that poisoning effectiveness scales with the *percentage* of poisoned training data ([small-samples-poison](small-samples-poison.md)).

## Open questions / limitations

- **Frontier-scale extrapolation.** Whether the constant-document-count threshold continues to hold for models substantially larger than 13B parameters (i.e., frontier-scale Claude-class systems) is not tested ([small-samples-poison](small-samples-poison.md)).
- **Generality of the attack class.** The studied backdoor is a **simple denial-of-service** on a literal trigger. Whether ~250 documents suffice for **harmful behaviors** — code-generation backdoors, safety-rule circumvention, jailbreak triggers, exfiltration — is explicitly flagged as unknown ([small-samples-poison](small-samples-poison.md)).
- **Defense.** The article does not test data-cleaning, detection, or post-hoc unlearning interventions at scale; whether any of these break the threshold is open ([small-samples-poison](small-samples-poison.md)).

## Connections

- **Adjacent runtime safeguard.** [Constitutional Classifiers++](../concepts/constitutional-classifiers.md) catches harmful behavior at *deployment* through an external + internal-probe ensemble. Data-poisoning attacks operate at *pretraining time* — fully upstream of any classifier — so the two threat models are complementary rather than alternative; a pretraining backdoor that produces benign-looking output until triggered would not be caught by content classifiers at deployment ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md), [small-samples-poison](small-samples-poison.md)).
- **Adjacent training-side mitigation.** [Inoculation prompting](../concepts/inoculation-prompting.md) addresses *intentional* training of an undesired behavior by reframing it as sanctioned, breaking persona-implication generalization. It is not a defense against externally-injected poisoned pretraining data, but the two techniques together cover two different training-time attack surfaces (intentional-but-narrow vs. external-and-stealthy) ([emergent-misalignment-reward-hacking](emergent-misalignment-reward-hacking.md), [small-samples-poison](small-samples-poison.md)).
- **UK AI Security Institute collaboration.** UK AISI co-authored this paper and is also Anthropic's external integrator of [Petri](../entities/petri.md) for sabotage-propensity assessment ([donating-open-source-petri](donating-open-source-petri.md)) — two ingested instances of UK AISI doing alignment-relevant work in collaboration with Anthropic.
- **Co-author on Anthropic side.** Erik Jones, listed as a co-author here, is on Anthropic's alignment-science staff; **Nicholas Carlini** (also Anthropic) brings the prior ML-security-research line on data poisoning and adversarial robustness into this collaboration ([small-samples-poison](small-samples-poison.md)).
