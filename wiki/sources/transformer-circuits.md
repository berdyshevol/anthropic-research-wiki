---
type: source
title: Reflections on Qualitative Research
slug: transformer-circuits
created: 2026-05-10
updated: 2026-05-10
sources: [transformer-circuits]
url: https://www.anthropic.com/research/transformer-circuits
published: 2024-03-08
category: Interpretability
authors: Chris Olah, Adam Jermyn
tags: [interpretability, methodology, epistemics]
---

# Reflections on Qualitative Research

The Anthropic /research/ landing page is a stub that points at the full essay on
the Transformer Circuits Thread (`transformer-circuits.pub/2024/qualitative-essay/index.html`).
It is the **wiki's new earliest ingested source overall** — 2024-03-08, ~25 days before the
next-earliest [Many-shot jailbreaking](many-shot-jailbreaking.md) (2024-04-02) and ~49 days
before the previous interpretability-topic floor [Circuits Updates – April 2024](circuits-updates-april-2024.md)
(2024-04-26). It is also the **only ingested *methodological-essay* source in the
[Interpretability](../topics/interpretability.md) topic** — every other ingested
interpretability source is a methods/results paper or a circuit-update; this one is one
level above and lays out the *epistemic stance* the rest of the topic operates inside.

## TL;DR

Two senior Anthropic interpretability researchers — Chris Olah and Adam Jermyn — argue
that interpretability research should treat **qualitative results as first-class citizens**
rather than as warm-up for quantitative work. The argument is not that quantitative methods
are wrong but that interpretability is an **early, paradigm-unestablished field** and is
therefore in a regime where instincts imported from mature quantitative sciences can mislead.
The essay also tries to articulate **heuristics for "research taste"** in qualitative work
([qualitative interpretability](../concepts/qualitative-interpretability.md)).

## Key claims

- **Qualitative results should be first-class citizens.** "qualitative results should
  genuinely be seen as first class citizens, and something we want to keep returning to as
  a touchstone to avoid becoming lost or fooling ourselves" ([transformer-circuits](transformer-circuits.md)).
- **Interpretability is not a mature field.** "interpretability is not a mature field. It
  doesn't have an established paradigm. Even the most basic abstractions (does it make
  sense to think of a model in terms of 'features'?) are up for debate" — explicitly flags
  the [sparse autoencoder](../concepts/sparse-autoencoders.md) "features" abstraction as
  contested, not settled ([transformer-circuits](transformer-circuits.md)).
- **The cells-to-cell-counting arc is the normal pattern.** "Early scientific fields are
  often quite qualitative and become more quantitative as they mature. For example,
  discovering cells is a qualitative result, which can then mature (over many decades) into
  quantitative tools like counting white blood cells in cancer research"
  ([transformer-circuits](transformer-circuits.md)).
- **Importing mature-field instincts is dangerous.** "There's a risk that our training
  from mature fields may give us the wrong instincts if we translate them into such an
  early, messy, unestablished science. In particular, we should expect to need to be guided
  a lot more by qualitative results" ([transformer-circuits](transformer-circuits.md)).
- **Quantitative and qualitative work are synergistic, not opposed.** "this isn't saying
  we should not do quantitative research when appropriate! And in fact, often these can be
  synergistic, with qualitative research helping us be confident we're using the right
  quantitative tools" ([transformer-circuits](transformer-circuits.md)).
- **Anscombe's Quartet as the load-bearing illustration.** The essay's named section
  *Summary Statistics and Their Dangers* uses Anscombe's Quartet — radically different
  datasets that share the same mean, standard deviation, and correlation — to argue that
  qualitative inspection cannot be replaced by summary statistics
  ([transformer-circuits](transformer-circuits.md)).

## Methods / setup

This is an opinion essay, not an empirical paper. There is no model, dataset, or
experimental protocol — the artifact is the argument plus heuristics about research taste.

## Findings

There are no findings in the empirical sense; the essay's contribution is the **epistemic
stance** itself plus the named heuristic that summary statistics are *not* a sufficient
replacement for direct qualitative examination of model internals.

## Open questions / limitations

The essay flags its own status: it is *opinionated* and is intended to articulate
heuristics rather than establish them empirically. The contested status of "features as
an abstraction" is itself surfaced as an open question rather than resolved. The line
between qualitative and quantitative work "can also be blurry"
([transformer-circuits](transformer-circuits.md)).

A logistical limitation of this clip: only the introduction, the *Summary Statistics and
Their Dangers* section, and the closing framing came back as direct quotes via WebFetch.
Section headers and specific examples beyond Anscombe's Quartet that one extraction pass
suggested (e.g., Mendel, Darwin, Bohr) could not be confirmed against the source and are
**not asserted** here. See the raw clip ([raw](../../raw/2024-03-08-transformer-circuits.md))
for the explicit confirmed-vs-unconfirmed split.

## Connections

- **Methodological foundation under the entire [Interpretability](../topics/interpretability.md)
  topic.** Every ingested interpretability source in the wiki — the [Circuits Updates –
  April 2024](circuits-updates-april-2024.md) SAE-recipe note (~7 weeks later), [Mapping
  the Mind of a Large Language Model](mapping-mind-language-model.md) (~2.5 months later),
  [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md)
  (~12.5 months later) and the seven case studies on Claude, the persona-vector / emotion-
  vector / Assistant-axis / model-diffing line, and [auditing language models for hidden
  objectives](auditing-hidden-objectives.md) — sits methodologically downstream of the
  stance articulated here. Each leans on detailed case-study work with steering or
  contrastive interventions as the validation move; this essay is the wiki's earliest
  ingested explicit defense of why that case-study-heavy mode is appropriate for
  interpretability rather than a stage to grow out of.
- **The "features as a contested abstraction" framing.** The essay's parenthetical "does
  it make sense to think of a model in terms of 'features'?" is the wiki's earliest
  ingested skeptical handling of the [sparse autoencoder](../concepts/sparse-autoencoders.md)
  feature abstraction — predating the *Towards Monosemanticity* recipe-tightening in
  [Circuits Updates – April 2024](circuits-updates-april-2024.md), the *Scaling
  Monosemanticity* deployment in [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md),
  the multi-feature evaluation methodology in [Circuits Updates – August 2024](circuits-updates-august-2024.md),
  and the "dark matter" upper-bound caveat in [Circuits Updates – July 2024](circuits-updates-july-2024.md).
- **The named-direction line implicitly inherits this stance.** [Feature steering](../concepts/feature-steering.md),
  [persona vectors](../concepts/persona-vectors.md), [emotion vectors](../concepts/emotion-vectors.md),
  the [Assistant Axis](../concepts/assistant-axis.md), and [model diffing](../concepts/model-diffing.md)
  all rely on detailed case-study validation (steer the direction, examine outputs) rather
  than on summary statistics — the methodological move this essay defends.
- **Authorship continuity.** Both authors are recurring contributors across the wiki's
  ingested interpretability line — Olah on Sections 1–3 of [Circuits Updates – July 2024](circuits-updates-july-2024.md);
  Jermyn as editor on the same update, contributor to [Circuits Updates – April 2024](circuits-updates-april-2024.md),
  the "Attention Pivot Tables" and "feature sensitivity" sections of [Circuits Updates – July
  2024](circuits-updates-july-2024.md), and on [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md).
  This essay is the earliest in-wiki articulation by either author and frames the
  methodological norms invoked across that later work.

For the dedicated concept page describing the stance and its heuristics, see
[qualitative interpretability](../concepts/qualitative-interpretability.md).
