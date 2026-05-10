---
type: concept
title: Election integrity
slug: election-integrity
created: 2026-05-10
updated: 2026-05-10
sources: [testing-and-mitigating-elections-related-risks, developing-computer-use, clio, measuring-model-persuasiveness]
tags: [policy, elections, usage-policy, trust-and-safety]
---

# Election integrity

Anthropic's umbrella framing for the deployment-policy concerns Claude raises around elections — election administration accuracy, political parity, and adversarial uses (voter targeting, disinformation, election interference). Founding article: [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06).

## What we know

### Risk surface (founding-article framing)

- **Accuracy on election administration.** Earlier Claude versions provided incorrect or outdated voter-registration / voting-requirements information because Claude has no internet access or up-to-the-minute information ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Political parity.** Behavior should be balanced across candidates, parties, and issues ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Adversarial misuse.** Voter targeting, disinformation generation, and other policy-violating uses ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).

### Mitigation stack (founding-article framing — Swiss cheese model)

- **Usage Policy update** prohibiting "the use of our systems to generate misinformation, interfere with the election processes, and to advocate for specific political positions, parties, or candidates" ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **System-prompt knowledge-cutoff disclosure** — surfaces Claude's August 2023 knowledge cutoff so users understand the model is not a current-events source; **+47.2%** on a priority cutoff-disclosure metric on EU election questions ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Fine-tuning data augmentation** that rewards authoritative-source referral; **+10.4%** on EU election referral frequency ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Real-time policy classifier** — a fine-tuned Claude evaluates prompts and completions against the Usage Policy at inference time ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Automated regional redirects** — US users to **TurboVote** (Democracy Works); EU users to **European Parliament** election instructions ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **claude.ai pop-up banner** on time-sensitive election questions, offering to redirect ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).
- **Manual audits + offboarding** of violative users ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).

The founding article frames the stack explicitly: "**no single intervention is going to be completely effective in eliciting or preventing a specific behavior that we intend**" — the Swiss cheese model ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).

### Cross-source carry-through

- **Earliest ingested AUP-prohibits-election-interference statement.** [Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md) (2024-04-09, the wiki's earliest ingested source overall) names *"spam, deceptive content, political campaigning, election interference"* as Acceptable-Use-Policy violations enforced through automated and manual detection systems — predating the [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) Swiss-cheese mitigation stack by ~2 months. The persuasion paper does not introduce a mitigation stack itself; it sits chronologically *between* the AUP-prohibition baseline and the runtime-classifier + system-prompt + redirects + banner stack the founding article ships ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **[Developing a computer use model](../sources/developing-computer-use.md)** (2024-10-22) names "**election-related activities**" as one of three named risk categories for the public-beta computer-use launch (alongside [prompt injection](prompt-injection.md) and intentional misuse), monitored with **preventive nudges** — a downstream product-launch instance of the broader policy framework introduced ~4.5 months earlier ([developing-computer-use](../sources/developing-computer-use.md)).
- **[Clio](../sources/clio.md)** (2024-12-12) names the **2024 US General Election** as one of two named operational uses of the Clio conversation-analysis pipeline (alongside the rollout of the computer-use feature) — Anthropic's aggregate-observation lever for election-period monitoring, complementing the per-conversation policy classifier described in the founding article ([clio](../sources/clio.md)).

### Public artifact

- **`election_questions` dataset** released on the Anthropic Hugging Face hub — first ingested wiki instance of an Anthropic-released election-evaluation dataset ([testing-and-mitigating-elections-related-risks](../sources/testing-and-mitigating-elections-related-risks.md)).

## Sources

- [Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md) — 2024-04-09 — wiki's earliest ingested AUP-prohibits-election-interference statement (~2 months before the founding article's mitigation stack); names spam, deceptive content, political campaigning, and election interference as AUP violations enforced through automated + manual detection.
- [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) — 2024-06-06 — founding article; PVT framework + Swiss cheese mitigation stack + two intervention case studies.
- [Developing a computer use model](../sources/developing-computer-use.md) — 2024-10-22 — names election-related activities as one of three risk categories monitored with preventive nudges on the public-beta computer-use launch.
- [Clio](../sources/clio.md) — 2024-12-12 — names the 2024 US General Election as one of two operational uses of the Clio conversation-analysis pipeline.

## Related

- [Policy Vulnerability Testing (PVT)](policy-vulnerability-testing.md) — the founding article's qualitative red-teaming methodology, applied to elections as its first ingested case.
- [Clio](clio.md) — population-level monitoring complement to the per-conversation classifier line.
- [Computer use](computer-use.md) — product-launch context where election-related activities recur as a named risk category.
- [Constitutional Classifiers](constitutional-classifiers.md) — frontier-scale generalization of the "fine-tuned Claude as real-time policy classifier" primitive used here for Usage Policy enforcement.
- [Policy](../topics/policy.md) — topic page.
