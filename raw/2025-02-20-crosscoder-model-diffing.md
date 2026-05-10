---
url: https://www.anthropic.com/research/crosscoder-model-diffing
title: Insights on Crosscoder Model Diffing
published: 2025-02-20
fetched: 2026-05-10
category: Interpretability
authors: Siddharth Mishra-Sharma, Trenton Bricken, Jack Lindsey, Adam Jermyn, Jonathan Marcus, Kelley Rivoire, Christopher Olah, Thomas Henighan
---

# Insights on Crosscoder Model Diffing

The Anthropic landing page is a stub linking to the full Transformer Circuits article at
`transformer-circuits.pub/2025/crosscoder-diffing-update/index.html`.

The page frames the work as "developing" — preliminary results to be treated
"like those of a colleague sharing some thoughts or preliminary experiments
for a few minutes at a lab meeting, rather than a mature paper."

## Author list (full)

Siddharth Mishra-Sharma, Trenton Bricken, Jack Lindsey, Adam Jermyn,
Jonathan Marcus, Kelley Rivoire, Christopher Olah, Thomas Henighan
(Anthropic Interpretability Team).

## Method recap

- **Crosscoder** = a sparse-autoencoder variant that simultaneously learns a
  common feature dictionary that decodes activations from **two models at the
  same time**. Distinct from a standard SAE in that the loss encodes and
  decodes activations from **both models concurrently**, so each learned
  latent has *one* encoder/decoder per model. This makes shared-vs-exclusive
  behavior directly visible at the latent level. The technique was
  introduced by **Lindsey et al.** (a co-author on this update); a
  complementary fine-tuning-diffing approach is referenced from
  **Bricken et al.**
- Two models compared in the experiments are referred to as **Model A** and
  **Model B**; the post does not (in the readable extract) commit to specific
  names, but the framing is base-vs-fine-tuned-style diffing.
- The update uses the **vanilla L1 sparsity variant for simplicity of
  exposition**, with a separate discussion of stronger sparsity variants
  (BatchTopK referenced in the same family).

## Latent classification

A trained crosscoder yields three populations of latents:

1. **Shared latents** — non-zero decoder norm in both models.
2. **Model-A-exclusive** — non-zero decoder norm in A only.
3. **Model-B-exclusive** — non-zero decoder norm in B only.

The naive read of the exclusive set is "things one model represents and the
other doesn't." The post's central finding undercuts that read.

## Central finding

> Features that are exclusive to one model tend to be more **polysemantic**
> and **dense** in their activations, making them difficult to interpret.

This is the opposite of what the most natural usage of the method assumes
(that exclusive latents will be the cleanest model-specific concepts).

### Proposed mechanism

> Exclusive features must encode more information to justify their
> allocation, resulting in increased polysemy and density.

The argument is one of **competition for limited feature capacity**: shared
features can amortize their cost across both models, so a feature that
"earns its keep" in only one model has to take on more meaning per slot to
beat the L1 penalty. The result is that "model-only" latents end up
absorbing residual variance that the dictionary couldn't fit cleanly into
shared concepts.

## Mitigation

The authors propose **introducing designated shared features with reduced
sparsity penalties** — i.e., explicitly carving out part of the dictionary
that pays a smaller L1 cost when used by both models. This relieves the
pressure that drives polysemy into the exclusive set.

Reported effect: when applied to real models, the mitigated crosscoder's
exclusive features become noticeably more **monosemantic** and **interpretable**,
"successfully isolating interpretable features capturing expected
behavioral differences."

## Status / framing

- "Developing work" — explicitly **preliminary**, lab-meeting-style, not a
  mature paper.
- The full quantitative analysis lives in the Transformer Circuits post,
  which the Anthropic landing page links out to.

## Related work referenced

- **Lindsey et al.** — original crosscoder method.
- **Bricken et al.** — complementary fine-tuning-diffing approach.
- Companion / sibling Anthropic posts at the same point on the timeline
  include earlier Anthropic SAE work and Transformer Circuits Updates.

## Notes on extraction

The Anthropic blog page itself contains only a stub and a link out. The
detailed extraction above is from the Transformer Circuits HTML and is
necessarily partial — the full post contains figures, equations, and
appendices not reproducible here. Specific dictionary sizes, exact layer
sites, model identities, and per-feature counts are referenced in the post
but not all of them survived in the readable text fragment.
