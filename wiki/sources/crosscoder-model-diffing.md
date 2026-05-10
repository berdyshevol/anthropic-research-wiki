---
type: source
title: Insights on Crosscoder Model Diffing
slug: crosscoder-model-diffing
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/crosscoder-model-diffing
published: 2025-02-20
category: Interpretability
authors: Siddharth Mishra-Sharma, Trenton Bricken, Jack Lindsey, Adam Jermyn, Jonathan Marcus, Kelley Rivoire, Christopher Olah, Thomas Henighan
sources: [crosscoder-model-diffing]
tags: [interpretability, model-diffing, crosscoder, sparse-autoencoder]
---

# Insights on Crosscoder Model Diffing

## TL;DR

The Anthropic Interpretability Team's earliest ingested **crosscoder-based [model diffing](../concepts/model-diffing.md)** writeup — a Transformer Circuits Update framed explicitly as preliminary, lab-meeting-style work, not a mature paper. The central finding is **negative**: when a crosscoder is trained to jointly reconstruct two models' activations, the latents that look most like clean cross-model differences — those with non-zero decoder norm in only one model — are systematically **more polysemantic and denser** than the shared latents. The post argues the cause is **competition for limited dictionary capacity** under the L1 sparsity penalty, and proposes a mitigation: **designate a portion of the dictionary as "shared," with a reduced sparsity penalty**, so genuinely shared concepts stop being squeezed out and the exclusive set stops absorbing their residue. Mitigated runs on real models reportedly produce more monosemantic, more interpretable model-exclusive features. ([crosscoder-model-diffing](crosscoder-model-diffing.md))

## Key claims

- **Crosscoders are SAEs trained on two models simultaneously.** A crosscoder learns one shared feature dictionary that decodes activations from **two models concurrently**, with one encoder/decoder per model per latent — making "this concept lives in model A only / model B only / both" a structural property of every learned latent. The technique was introduced by **Lindsey et al.** (a coauthor here); a complementary fine-tuning-diffing approach is referenced from **Bricken et al.** ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Latents partition into shared / model-A-exclusive / model-B-exclusive** by which decoder norms are non-zero. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Model-exclusive latents are harder to interpret than the shared latents** — they are more polysemantic and fire more densely. This is the opposite of the most natural usage assumption (that exclusive latents would be the cleanest model-specific concepts). ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **The cause is competition for capacity.** Under L1, every latent has to "earn its keep." Shared latents amortize their cost across both models, so a single-model latent has to take on more meaning per slot to survive — driving residual variance the dictionary couldn't fit cleanly into shared concepts into the exclusive set. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **The mitigation is to designate part of the dictionary as shared, with reduced sparsity penalty.** Carving out cheaper-to-use shared slots relieves the pressure that drives polysemy into the exclusive set. Applied to real models, this "successfully isolates interpretable features capturing expected behavioral differences" in the exclusive set. ([crosscoder-model-diffing](crosscoder-model-diffing.md))

## Methods / setup

- **Architecture.** A crosscoder is a [sparse-autoencoder](../topics/interpretability.md) variant that jointly encodes and decodes activations from two models — call them Model A and Model B — through one shared dictionary of latents. Each latent has a per-model encoder and decoder, and **per-model decoder norm** is what makes "shared vs exclusive" a directly readable property of every latent. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Sparsity.** The post uses the **vanilla L1 variant for simplicity of exposition**, with stronger sparsity variants (BatchTopK family) discussed alongside. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Latent classification.** After training, latents are partitioned into:
  1. **Shared** — non-zero decoder norm in both models.
  2. **Model-A-exclusive** — non-zero decoder norm in A only.
  3. **Model-B-exclusive** — non-zero decoder norm in B only.
- **Mitigation.** A fraction of the dictionary is **designated shared**: those latents pay a reduced L1 cost when used by both models, reducing the incentive to push their work onto the exclusive sections of the dictionary. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Status.** The post is explicitly framed as developing work — to be treated "like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper." ([crosscoder-model-diffing](crosscoder-model-diffing.md))

> Background (not from sources): the specific model identities, layer site, dictionary size, and quantitative per-feature counts referenced in the original Transformer Circuits HTML did not survive extraction cleanly and are not reproduced here.

## Findings

- **The naive readout fails.** "Features that are exclusive to one model tend to be more polysemantic and dense in their activations, making them difficult to interpret." This is the central counter-intuitive result — the latents the practitioner most wants to look at (exclusive ones) are exactly the ones the loss makes hardest to read. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Mechanism — capacity competition.** "Exclusive features must encode more information to justify their allocation, resulting in increased polysemy and density." Shared latents are cheaper at the loss because they pay off in both models; exclusive latents have to pack more into each slot to clear the L1 bar, so residual variance the dictionary can't cleanly carve into shared concepts ends up dumped into the exclusive set. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **The mitigation works.** Introducing a designated shared bank with a reduced sparsity penalty restores monosemanticity of the exclusive set — when applied to real models, it "successfully isolat[es] interpretable features capturing expected behavioral differences." ([crosscoder-model-diffing](crosscoder-model-diffing.md))

## Open questions / limitations

- **Preliminary, by the authors' own framing.** "Developing work" — lab-meeting-style preliminary results, not a mature paper. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **The crosscoder loss can manufacture artifacts.** The headline finding is essentially that **the architecture itself shapes what counts as a "model-only" feature**, independent of any genuine difference between the two models. This is the live limitation any downstream model-diffing work has to design around.
- **Even the mitigated method only "successfully isolates" features capturing *expected* behavioral differences in the demonstrations — open whether it surfaces unexpected differences as cleanly. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Specific quantitative results, model identities, and exact layer sites** live in the Transformer Circuits HTML; the extract above is partial.

## Connections

- **Foundational predecessor of [A "diff" tool for AI](diff-tool.md) (2026-03-13)** — by ~13 months. The [diff-tool](diff-tool.md) post's framing of crosscoders ("Existing crosscoders force matches across models even when one model has no analogue, smearing over genuinely novel features") is the *consequence* of the capacity-competition mechanism this Feb 2025 update identifies; the **Dedicated Feature Crosscoder (DFC)** described in the diff-tool post is the productionized successor of the *"designate part of the dictionary as shared with reduced sparsity penalty"* mitigation proposed here. The diff-tool work makes the architectural commitment harder by giving each model its own *"language-exclusive section,"* but the failure mode it patches is the one diagnosed here. ([crosscoder-model-diffing](crosscoder-model-diffing.md), [diff-tool](diff-tool.md))
- **Earliest ingested ancestor of the broader named-direction line** (now spanning [Emotion vectors](../concepts/emotion-vectors.md), [Persona vectors](../concepts/persona-vectors.md), the [Assistant Axis](../concepts/assistant-axis.md), and [model diffing](../concepts/model-diffing.md)) — these later artifacts all assume that activation-space directions can be cleanly named and causally exercised; this update is the first ingested instance of Anthropic's interpretability team **publicly flagging that the dictionary-learning loss can itself produce uninterpretable directions** if not carefully shaped. ([crosscoder-model-diffing](crosscoder-model-diffing.md))
- **Methodologically distinct from circuit-shaped interpretability** ([circuit-tracing](../concepts/circuit-tracing.md), [tracing-thoughts-language-model](tracing-thoughts-language-model.md), [open-source-circuit-tracing](open-source-circuit-tracing.md)). Crosscoders sit in the *named-direction* family that compares activation spaces; circuit tracing produces *graphs* of features and their causal links inside one model. The two lines are complementary at the topic level but use different primitives.
- **Preliminary, lab-meeting framing** is itself notable as a publishing pattern — Anthropic Interpretability deliberately ships in-progress findings to Transformer Circuits when the negative result (the loss-shape-as-artifact diagnosis) is more useful to the field than the unfinished follow-up.
