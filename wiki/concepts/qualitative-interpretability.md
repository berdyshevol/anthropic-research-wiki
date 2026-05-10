---
type: concept
title: Qualitative interpretability (research taste)
slug: qualitative-interpretability
created: 2026-05-10
updated: 2026-05-10
sources: [transformer-circuits, interpretability-dreams, distributed-representations-composition-superposition]
tags: [interpretability, methodology, epistemics]
---

# Qualitative interpretability

The Anthropic Interpretability team's named stance — articulated by Chris Olah and Adam
Jermyn in *Reflections on Qualitative Research* ([transformer-circuits](../sources/transformer-circuits.md),
2024-03-08) — that **interpretability research should treat qualitative results as
first-class citizens** rather than as warm-up for quantitative work, given that
interpretability is an early-stage field without an established paradigm. The essay also
attempts to articulate **heuristics for "research taste"** in qualitative work — the
craft skill of judging which qualitative observations are load-bearing, which are
artifacts, and when summary statistics will mislead.

## What we know

- The stance is grounded in a developmental claim about science: "Early scientific fields
  are often quite qualitative and become more quantitative as they mature. For example,
  discovering cells is a qualitative result, which can then mature (over many decades)
  into quantitative tools like counting white blood cells in cancer research"
  ([transformer-circuits](../sources/transformer-circuits.md)).
- Interpretability is explicitly placed at the early end of that arc: "interpretability
  is not a mature field. It doesn't have an established paradigm. Even the most basic
  abstractions (does it make sense to think of a model in terms of 'features'?) are up
  for debate" ([transformer-circuits](../sources/transformer-circuits.md)).
- The headline danger named is **importing instincts from mature quantitative fields**:
  "There's a risk that our training from mature fields may give us the wrong instincts
  if we translate them into such an early, messy, unestablished science. In particular,
  we should expect to need to be guided a lot more by qualitative results"
  ([transformer-circuits](../sources/transformer-circuits.md)).
- The load-bearing heuristic move in the essay is the **summary-statistics warning**.
  Anscombe's Quartet — radically different datasets that share the same mean, standard
  deviation, and correlation — is invoked to argue that qualitative inspection cannot be
  replaced by summary statistics; this is the only directly confirmed section heading in
  the clip (*Summary Statistics and Their Dangers*) ([transformer-circuits](../sources/transformer-circuits.md)).
- The relationship to quantitative work is explicitly **synergistic, not adversarial**:
  "this isn't saying we should not do quantitative research when appropriate! And in
  fact, often these can be synergistic, with qualitative research helping us be confident
  we're using the right quantitative tools. (The line between them can also be blurry!)"
  ([transformer-circuits](../sources/transformer-circuits.md)).
- The closing recommendation is to use qualitative results "as a touchstone to avoid
  becoming lost or fooling ourselves" — i.e., as a check on whether the field's working
  abstractions are actually carving the model at its joints
  ([transformer-circuits](../sources/transformer-circuits.md)).

## Where this stance shows up downstream in the wiki

The essay is published 2024-03-08; every ingested interpretability source post-dates it.
It is not directly cited by the later sources in the wiki, but its methodological norms
are visible in their structure:

- **Case-study-heavy validation.** [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md)
  validates the *Scaling Monosemanticity* SAE on Claude 3 Sonnet by exhibiting and
  steering specific features (Golden Gate Bridge, sycophantic praise, scam email,
  biological weapons, secrecy, power-seeking) — qualitative case studies, not aggregate
  metrics, are the load-bearing evidence. [Tracing the thoughts of a large language model](../sources/tracing-thoughts-language-model.md)
  reports seven detailed case studies (multilingual shared space, planning ahead in
  poetry, parallel arithmetic pathways, unfaithful reasoning under hint pressure,
  hallucinations as misfiring inhibition, multi-step factual composition, jailbreak
  coherence-vs-safety conflict) as its primary evidence.
- **Steering as the validation primitive.** The named-direction line —
  [feature steering](feature-steering.md), [persona vectors](persona-vectors.md),
  [emotion vectors](emotion-vectors.md), the [Assistant Axis](assistant-axis.md), and
  [model diffing](model-diffing.md) — all use a qualitative steering-as-causal-probe move
  (suppress the direction, behavior should disappear; amplify it, behavior should
  exaggerate) rather than only summary statistics on benchmarks.
- **The "features" abstraction stays explicitly contested.** The essay's parenthetical
  scepticism about whether "it makes sense to think of a model in terms of 'features'"
  recurs as the **"dark matter"** upper-bound caveat in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md)
  (rare unresolvable features below the SAE resolution floor) and as the L0/MSE-tradeoff /
  shrinkage / sort-eval / contrastive-eval / self-explaining-features methodology stack in
  [Circuits Updates – June 2024](../sources/circuits-updates-june-2024.md) and
  [Circuits Updates – August 2024](../sources/circuits-updates-august-2024.md) — both
  authored or co-authored by the same team and treating features as an abstraction whose
  quality has to be measured rather than assumed.
- **Capacity-competition diagnosis as a qualitative-result-driven design move.**
  [Insights on Crosscoder Model Diffing](../sources/crosscoder-model-diffing.md) (Jermyn
  is a listed contributor) diagnoses that the basic L1 crosscoder loss makes
  model-exclusive latents *more* polysemantic than shared latents — a qualitative result
  about the structure of what the loss surfaces, used to motivate a designated-shared-
  features mitigation. The diagnosis is exactly the kind of "are we using the right
  quantitative tools?" check the essay defends as the synergistic role of qualitative
  work.
- **Auditing-as-case-study.** [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md)
  (the wiki's foundational [alignment audits](alignment-audits.md) source) is structured
  as a small-N qualitative blue-team game (4 teams, 90-minute headline) rather than as a
  large-N quantitative benchmark — the same case-study-first stance the essay defends.

## Caveat on extraction completeness

The full essay text was not fully retrievable via WebFetch when this page was created.
Only the introduction, the *Summary Statistics and Their Dangers* section, and the closing
framing came back as direct quotes; further section headers and specific historical
examples (e.g., Mendel, Darwin, Bohr) reported by one extraction pass could not be
confirmed against the source and are NOT asserted here. See the raw clip
([raw](../../raw/2024-03-08-transformer-circuits.md)) for the explicit
confirmed-vs-unconfirmed split.

## Earlier articulation by the same author (manifesto-side predecessor)

The Olah-authored perspective-essay line predating the qualitative-research stance now has **two pieces** in the wiki, both by Chris Olah (sole author), forming a **two-piece perspective-essay sequence** at the topic's chronological floor:

- [Distributed Representations: Composition & Superposition](../sources/distributed-representations-composition-superposition.md) (Chris Olah, sole author, 2023-05-04, ~10 months earlier) — the **concept-side predecessor** that articulates *what kind of structure inside networks the qualitative-research stance is trying to recover*: features factored compositionally (recoverable by a linear readout) vs. features in superposition (recoverable only by a sparse decomposition). The note's framing — that "distributed representations" is itself two distinct concepts confused into one term — is exactly the kind of "are we using the right abstraction?" move the qualitative-research essay defends as the synergistic role of qualitative work. The note also explicitly invites prior-art references and disclaims certainty about whether the distinction is novel — the same humility-about-the-abstraction stance the qualitative-research essay later operationalizes at the methods-posture level.
- [Interpretability Dreams](../sources/interpretability-dreams.md) (Chris Olah, sole author, 2023-05-24, ~9.5 months earlier, 20 days after the informal note) — the **manifesto-side predecessor** of the qualitative-research stance: same author, paired methodological commitments. The earlier essay's Section 1 argues that **microscopic bottom-up circuit work provides an epistemic foundation** that whole-model top-down characterization cannot — "circuits could act as a kind of epistemic foundation for interpretability"; "statements about circuits are much smaller in scope than overall model behavior" — explicitly because top-down hypothesis testing in complex systems is vulnerable to finding illusory supporting evidence ([interpretability-dreams](../sources/interpretability-dreams.md)). The 2024 essay then re-articulates the same posture at the methods/posture level — **treat qualitative results as first-class in an early-stage field** — making the qualitative-research stance the methods-posture-side restatement of the earlier epistemic-foundation stance. Same author, same commitment to bottom-up rigor over top-down claim-fitting; the [Reflections on Qualitative Research](../sources/transformer-circuits.md) essay is the operating principle, [Interpretability Dreams](../sources/interpretability-dreams.md) the manifesto.

## Sources

- [Distributed Representations: Composition & Superposition](../sources/distributed-representations-composition-superposition.md) (2023-05-04, Chris Olah) — **concept-side predecessor**; the **earliest Olah-authored perspective-essay** in the wiki (Chris Olah, sole author). Articulates the composition vs. superposition distinction inside "distributed representations" — a paradigmatic "are we using the right abstraction?" move that the qualitative-research essay later defends at the methods-posture level. Explicitly invites prior-art references and disclaims certainty about novelty, the same humility-about-the-abstraction stance the qualitative-research essay operationalizes ~10 months later. Same author.
- [Interpretability Dreams](../sources/interpretability-dreams.md) (2023-05-24, Chris Olah) — manifesto-side predecessor; Section 1 ("An Epistemic Foundation") articulates the bottom-up-rigor-over-top-down-claim-fitting stance the qualitative-research essay re-articulates at the methods/posture level ~9.5 months later. Same author.
- [Reflections on Qualitative Research](../sources/transformer-circuits.md) (2024-03-08,
  Olah & Jermyn) — founding source.

## Related

- [Sparse autoencoders](sparse-autoencoders.md) — the "features" abstraction the essay
  flags as contested.
- [SAE evaluation methods](sae-evals.md) — the operationalization of *measure the quality
  of the abstraction rather than assume it*.
- [Linear Representation Hypothesis](linear-representation-hypothesis.md) — a
  qualitatively grounded conjecture refined under the same stance.
- [Circuit tracing / Attribution graphs](circuit-tracing.md) — a methodology built almost
  entirely from qualitative case studies on Claude.
- [Alignment audits](alignment-audits.md) — small-N qualitative-team auditing protocol
  consistent with the stance.
- [Interpretability](../topics/interpretability.md) — the topic this concept anchors.
