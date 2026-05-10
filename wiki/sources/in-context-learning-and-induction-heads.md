---
type: source
title: In-context Learning and Induction Heads
slug: in-context-learning-and-induction-heads
created: 2026-05-10
updated: 2026-05-10
sources: [in-context-learning-and-induction-heads, a-mathematical-framework-for-transformer-circuits]
url: https://www.anthropic.com/research/in-context-learning-and-induction-heads
published: 2022-03-08
category: Interpretability
authors: Catherine Olsson, Nelson Elhage, Neel Nanda, Nicholas Joseph, Nova DasSarma, Tom Henighan, Ben Mann, Amanda Askell, Yuntao Bai, Anna Chen, Tom Conerly, Dawn Drain, Deep Ganguli, Zac Hatfield-Dodds, Danny Hernandez, Scott Johnston, Andy Jones, Jackson Kernion, Liane Lovitt, Kamal Ndousse, Dario Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish, Chris Olah
tags: [interpretability, induction-heads, in-context-learning, mechanistic-interpretability, attention-heads, phase-change]
---

# In-context Learning and Induction Heads

The Anthropic /research/ page at the URL above is a stub; the full source-of-record is the Transformer Circuits Thread paper at https://transformer-circuits.pub/2022/in-context-learning-and-induction-heads/index.html.

## TL;DR

Anthropic argues that a specific kind of attention circuit — the **induction head** — is likely responsible for the **majority of in-context learning** in transformer language models of all sizes ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)). The central evidence is a measurable **phase change** early in training: across models with ≥ 2 attention layers, in-context learning ability sharply improves at the same training step at which induction heads first appear, and **architectural perturbations** that shift when induction heads can form shift the in-context-learning improvement in lockstep. The paper offers **six complementary lines of evidence**, drawn from > 50,000 attention-head ablations across 34 transformers, and is explicit that the case is "circumstantial" and "preliminary" — strongest for small models, weaker for large ones.

## Key claims

- **Mechanism hypothesis.** Induction heads "might constitute the mechanism for the actual majority of all in-context learning in large transformer models" ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Operational definition of induction head.** An attention head exhibiting two properties on repeated random token sequences: **prefix matching** (attend to previous tokens followed by the current / recent tokens) and **copying** (the head's output increases the logit of the attended-to token). Equivalently: a head that empirically increases the likelihood of `[B]` given `[A][B] ... [A]` ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Two-head circuit (small models).** Implemented by a pair of attention heads — a **previous-token head** that copies information from the prior token into the residual stream, followed by an induction head that uses that copy to find tokens preceded by the present token and complete the pattern via `[A][B] ... [A] → [B]` ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Phase change.** A dramatic bump in training loss appears early in training across models ≥ 2 layers; during this window, induction heads form *and* in-context learning ability sharply improves, simultaneously ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Architectural co-perturbation.** Modifying the architecture to shift *when* induction heads can form shifts the in-context-learning improvement in a "precisely matching way" — Anthropic reads this as evidence of causal connection rather than coincidence ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Direct ablation.** Knocking out induction heads at test time in small models causes in-context learning to "greatly decrease" ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Behavior generality.** Induction heads do more than literal copying — they implement **literal sequence copying**, **translation** (pattern matching across language pairs), and **abstract pattern matching**. They "largely decouple A and B," abstracting local pattern statistics rather than memorizing fixed bigrams ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **Small-to-large continuity.** Many behaviors and metrics show smooth continuity from small to large models — Anthropic argues the simplest explanation is that the same mechanism is in play across scales ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- **In-context learning operationalized as decreasing loss at increasing token indices** (following Kaplan et al.) — measured as loss at the 500th token minus average loss at the 50th token, over dataset examples ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).

## Methods / setup

- **Scope.** 34 transformers analyzed across training; > 50,000 attention-head ablations.
- **Models.** Range from small (1–2-layer attention-only) to large state-of-the-art transformers.
- **Detection.** Attention pattern visualization on repeated-random-token sequences; **eigenvalue-based test** for whether a head's output-value (OV) circuit increases the logit of attended-to tokens.
- **Causal probes.** Test-time ablation of identified induction heads; architectural perturbations that shift when induction heads can form during training.
- **Measurement.** Per-token loss as a function of position; loss bumps tracked across training to define the phase change.

## Findings

- Induction heads form during the same narrow training window in which in-context learning ability sharply improves, across model scales (≥ 2 layers).
- Architectural perturbations that delay or shift induction-head formation shift the in-context-learning phase change correspondingly — the macroscopic co-perturbation argument.
- Ablating induction heads at test time in small models substantially drops in-context-learning performance.
- Induction heads implement more than literal copying — translation and abstract pattern completion are demonstrated as specific behaviors of the same heads.
- Behaviors and metrics are continuous from small to large models, consistent with the same mechanism operating at scale.

## Open questions / limitations

- Anthropic explicitly describes the evidence as **circumstantial** and **preliminary**: "a large number of subtle confounds or alternative hypotheses are possible." Claims are stronger for small models than for large ones ([in-context-learning-and-induction-heads](in-context-learning-and-induction-heads.md)).
- The paper contains a section of **unexplained curiosities** — findings that do not fit neatly into the framework.
- The mechanistic story (two-head circuit, prefix-matching + copying decomposition) is direct for small models; for large models, it is offered as the most parsimonious explanation of the continuity-with-small-models observations rather than as a directly verified circuit.

## Connections

- **Founding source for the [induction heads](../concepts/induction-heads.md) concept page** — the canonical Anthropic articulation of induction heads as a circuit and of the prefix-matching + copying operational definition. Every later in-wiki mention of induction heads (currently in [scaling-laws-and-interpretability-of-learning-from-repeated-data](scaling-laws-and-interpretability-of-learning-from-repeated-data.md), [interpretability-dreams](interpretability-dreams.md), [circuits-updates-may-2023](circuits-updates-may-2023.md), [influence-functions](influence-functions.md)) sits on top of this paper.
- **Mechanism predecessor of [Scaling Laws and Interpretability of Learning from Repeated Data](scaling-laws-and-interpretability-of-learning-from-repeated-data.md) (2022-05-21, ~74 days later).** That paper's mechanistic-inspection finding — that data repetition "disproportionately damages copying and internal structures associated with generalization, such as induction heads" ([scaling-laws-and-interpretability-of-learning-from-repeated-data](scaling-laws-and-interpretability-of-learning-from-repeated-data.md)) — uses the structure introduced here as its diagnostic locus. Authorship overlap is large (Hernandez, Olsson, Elhage, Henighan, Johnston, Joseph, DasSarma, Mann, Brown, McCandlish, Olah are on both bylines).
- **Microscopic-to-macroscopic bridging — the canonical example.** [Interpretability Dreams](interpretability-dreams.md) (Chris Olah, 2023-05-24) explicitly names induction heads as **the canonical worked example** of Dream 4 (microscopic mechanistic discoveries with significant macroscopic implications) — *"some microscopic, mechanistic discoveries have significant macroscopic implications"* ([interpretability-dreams](interpretability-dreams.md)). The argument structure of the manifesto's bridging-claim sits directly on top of this paper's six lines of evidence.
- **Head-level mechanistic-interpretability ancestor.** Predates the wiki's only other head-level interpretability anchor — the [successor heads](../concepts/successor-heads.md) replication in [Circuits Updates – September 2024](circuits-updates-sept-2024.md) (Ameisen / Batson, ed. Lindsey) — by ~31 months. Both papers use **OV-circuit structure** (here implicitly via the eigenvalue-based detection of copying; in the September 2024 successor-heads paper as a super-diagonal mapping) as the primary mechanistic substrate, and both report cross-sequence generality (induction heads across language and content; successor heads across numerals / letters / weekdays / months). The September 2024 paper cites Gould et al. (2023) directly, but its program — "find a head, characterize its OV circuit, validate by ablation and method-agreement" — descends from the methodology this paper establishes.
- **Phase-change framing.** The phase-change observation is also a precursor of the **abrupt-emergence safety framing** the paper itself flags: "capabilities ... are known to sometimes abruptly form or change as models train." Induction-head formation is positioned as a small, tractable model of the kind of sudden behavior change that informs later safety concerns about [sleeper-agents](../concepts/sleeper-agents.md), [agentic-misalignment](../concepts/agentic-misalignment.md), and the safety-training-leaves-behaviors-untouched line.
- **Foundation under Anthropic's transformer-circuits program.** Builds directly on the team's prior framework paper [A Mathematical Framework for Transformer Circuits](a-mathematical-framework-for-transformer-circuits.md) (Elhage et al., 2021-12-22, **~74 days earlier**) — the wiki's earliest ingested source overall. The **eigenvalue-based detection of copying**, the **two-head-circuit decomposition** (previous-token head + induction head), and the **residual-stream / QK / OV** bookkeeping all come from that framework, and induction heads themselves were first observed there in two-layer attention-only models. This paper is the **explicit large-model follow-up** the framework paper forward-refers to.
- **In-context-learning context.** The paper is the **mechanistic-interpretability complement** to the in-context-learning capability anchor [Many-shot jailbreaking](many-shot-jailbreaking.md) (2024-04-02), which observes that an in-context-learning attack scales as a power law in shot count — the same scaling family as benign in-context learning. Anthropic's argument that induction heads explain the **majority** of in-context learning makes them a candidate mechanism for the in-context-learning channel jailbreaks exploit; the wiki does not (as of ingest) have a source connecting the two threads directly.
