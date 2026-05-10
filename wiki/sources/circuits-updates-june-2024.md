---
type: source
title: "Circuits Updates – June 2024"
slug: circuits-updates-june-2024
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/circuits-updates-june-2024
published: 2024-06-28
fetched: 2026-05-10
category: Interpretability
authors: Hoagy Cunningham, Tom Conerly (Section 1 — the only substantive section)
sources: [circuits-updates-june-2024, circuits-updates-april-2024]
tags: [interpretability, sparse-autoencoders, sae-variants, transformer-circuits-thread]
---

# Circuits Updates – June 2024

> The Anthropic landing page is a stub pointing to the Transformer Circuits Thread post at https://transformer-circuits.pub/2024/june-update/index.html, where the substantive content lives. Standard Transformer Circuits Update framing: "treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper."

A short Anthropic interpretability team update with one substantive section. The table of contents lists "**Comparing TopK and Gated SAEs to standard SAEs**" (Hoagy Cunningham, Tom Conerly) and a "**Research By Other Groups**" header that is empty in the rendered article — likely a placeholder the team did not fill in.

This update is no longer the wiki's earliest ingested source overall — that is now [Circuits Updates – April 2024](circuits-updates-april-2024.md) (2024-04-26), 63 days earlier — but remains the **direct successor** to the April update's post-*Towards Monosemanticity* SAE training recipe. **This update cites the April 2024 update by name** for the **"unconstrained decoder norm"** methodology in the Gated SAE setup, and the **shrinkage issue** this June comparison is built around is named in the April update as a residual problem in the post-*Towards Monosemanticity* recipe. The two are tightly linked methodologically: April defines the substrate, June compares variants on it. The June and August updates are tightly linked too: this June post is the **direct precursor** to the August six-variant case study (Vanilla / TopK / TopK_fixed / Gated / Tanh / Jump_relu) — same authors (Cunningham / Conerly / Templeton), same SAE-variant subject matter, same Anthropic interpretability team. June establishes the L0/MSE-tradeoff replication; August closes the **interpretability-comparison gap** this update flags as the planned next step. June still predates [Circuits Updates – July 2024](circuits-updates-july-2024.md) (2024-07-31) by 33 days and the August comparison by 70 days, and it sits in the wiki's quarterly-update run between the April recipe specification and the July "dark matter" / sensitivity-vs-specificity caveats.

## TL;DR

The team replicates recent claims that **Gated SAEs** (Rajamanoharan et al., Google DeepMind) and **TopK SAEs** (Gao et al., OpenAI) significantly improve the **L0 / Mean-Squared-Error tradeoff** over standard L1-penalized SAEs by addressing the **shrinkage issue** (the L1 penalty causes feature activations to be suboptimally low, hurting reconstruction at any given sparsity target). Gated and TopK perform comparably on the L0/MSE axis. **Interpretability comparison is not yet reported** — the team flags it (especially for TopK, which prior work did not compare on interpretability against standard or Gated SAEs) as the planned next step. Closes the wiki's earliest ingested loop on the SAE-variant question that the August update then closes ~10 weeks later.

## Key claims

- **Both Gated and TopK SAEs significantly improve the L0/MSE tradeoff over standard L1-penalized SAEs.** Replicates the central efficiency claim from Rajamanoharan et al. (Google DeepMind, Gated SAEs) and Gao et al. (OpenAI, TopK SAEs) on the team's own setup ([circuits-updates-june-2024](circuits-updates-june-2024.md)).
- **The two alternatives perform comparably to each other on the L0/MSE axis.** No clear winner between Gated and TopK on the efficiency dimension in this replication ([circuits-updates-june-2024](circuits-updates-june-2024.md)).
- **The shrinkage issue is the primary mechanism the alternative variants address.** L1-penalized SAEs cause feature activations to be suboptimally low; Gated SAEs add a gating mechanism that decouples the *whether-active* and *how-active* decisions, while TopK replaces L1 with a TopK constraint so L0 equals K by construction ([circuits-updates-june-2024](circuits-updates-june-2024.md)).
- **Implementation details that mattered for getting the result.** Tied weight initialization between encoder and decoder; **unconstrained decoder norm** for the Gated SAE (per the team's April 2024 update — see [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3, the post-*Towards Monosemanticity* recipe baseline this update cites by name); **modified `L_aux` loss** so the decoder is **not frozen during training** — with a frozen decoder the team observed decoder-norm shrinkage and r_mag inflation ([circuits-updates-june-2024](circuits-updates-june-2024.md), [circuits-updates-april-2024](circuits-updates-april-2024.md)).
- **No interpretability comparison is reported in this update.** Especially for TopK — Gao et al. did not compare TopK interpretability against standard or Gated SAEs in prior work — interpretability evaluation is the natural next step ([circuits-updates-june-2024](circuits-updates-june-2024.md)).

## Methods / setup

- **Document type.** Preliminary Transformer Circuits Update; explicit "lab-meeting" framing.
- **Variants compared.** Standard L1-penalized SAE (baseline); Gated SAE (Rajamanoharan et al.); TopK SAE (Gao et al.). Tanh-penalty SAEs (Jermyn et al., February 2024 update) are referenced as prior team work — improving L0/MSE but reducing interpretability — but not directly benchmarked here.
- **Implementation details (the part of this update that is load-bearing for replicators).**
  - Tied weight initialization between encoder and decoder.
  - Gated SAE: **unconstrained decoder norm** (per the team's April 2024 update methodology — [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3, "Update on how we train SAEs").
  - **Modified `L_aux` loss:** the decoder is **not frozen** during training. With a frozen decoder the team saw decoder-norm shrinkage and `r_mag` inflation.
  - TopK: L0 = K by construction.
- **Evaluation axis.** L0 / MSE tradeoff only — explicit quantitative metrics for the L0/MSE improvements are not reproduced in the digest.
- **Interpretability evaluation.** Not in this update.

## Findings

- **Headline result.** Both Gated and TopK SAEs achieve **substantial L0/MSE improvements** over the L1-penalized baseline; the two perform comparably to each other.
- **Method fragility.** Getting the Gated SAE to behave well required (a) tied initialization, (b) unconstrained decoder norm, and (c) the modified `L_aux` (un-frozen decoder). The frozen-decoder failure mode (decoder-norm shrinkage + `r_mag` inflation) is the team's own debugging-table contribution beyond the original Rajamanoharan et al. setup.
- **What this update *does not* establish.** Whether the alternative variants preserve interpretability — Rajamanoharan et al. found Gated does; Gao et al. did not test TopK on this axis. The team explicitly defers to a planned follow-up.

## Open questions / limitations

- **Interpretability comparison incomplete.** Especially for TopK. Closed by the [Circuits Updates – August 2024](circuits-updates-august-2024.md) six-variant **[SAE evaluation methods (quantified autointerpretability)](../concepts/sae-evals.md)** case study at ~260K features × ~400M tokens on a medium non-frontier model with Claude 3 Haiku as evaluator — sort eval on random pairs survives as the single-number quality measure; JumpReLU could not be reproduced (suspected setup-specific).
- **Quantitative metrics not reproduced in the digest.** The L0/MSE-improvement claims are qualitative in this update.
- **Generalization across scales / architectures.** Not characterized in this update.
- **The "Research By Other Groups" section is empty** — likely a placeholder the team did not fill in. Not a substantive limitation but worth flagging.

## Connections

- **Direct predecessor of [Circuits Updates – August 2024](circuits-updates-august-2024.md)** (Lindsey / Cunningham / Conerly / Templeton / Persic, 2024-09-06). The August update closes the **interpretability-comparison gap** this June update flags, comparing **six** SAE variants (Vanilla / TopK / TopK_fixed / Gated / Tanh / Jump_relu) on the same eval substrate, and identifies **sort eval on randomly selected pairs** as the recommended single-number quality measure correlated with SAE eval loss. JumpReLU could not be reproduced (suspected setup-specific). Author overlap is direct (Cunningham, Conerly).
- **Sibling update to [Circuits Updates – July 2024](circuits-updates-july-2024.md)** (2024-07-31, ~33 days later). The July update articulates the **"dark matter"** upper-bound caveat (even a 13M-feature SAE only resolves the "brightest stars") and the **specificity ↔ sensitivity** distinction in [SAE evaluation methods](../concepts/sae-evals.md) that every later in-wiki SAE deployment sits under.
- **Variant work later inherited downstream.** The [Circuits Updates – September 2024](circuits-updates-sept-2024.md) **SAE-oversampling** methodology and the [Using dictionary learning features as classifiers](features-as-classifiers.md) (2024-10-16) classifier-substrate work both run on a standard SAE setup; the Vanilla/TopK/Gated tradeoff frontier this June update establishes is the menu they are choosing within. The [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) 34M-parameter Claude 3 Sonnet SAE is the wiki's earliest ingested **in-Claude** SAE deployment that descends from the same SAE-variant conversation.
- **The shrinkage issue framing.** This update is the wiki's earliest articulation of shrinkage as the motivating problem the SAE-variant line addresses, but it is no longer the wiki's earliest ingested *mention* of shrinkage as an open problem — that is now [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3, where shrinkage is explicitly named as "an area for improvement" in the post-*Towards Monosemanticity* recipe 63 days earlier. This update is the operational closure of that flagged residual: Gated and TopK both address shrinkage; both significantly improve L0/MSE on the same recipe.

- **Direct predecessor: [Circuits Updates – April 2024](circuits-updates-april-2024.md)** (2024-04-26, 63 days earlier). The post-*Towards Monosemanticity* SAE training recipe Section 3 of that update specifies — unconstrained decoder norm, decoder-L2-weighted L1 penalty, tied init, dataset-norm rescaling to `√n`, λ warmup over 5%, etc. — is the methodology baseline this update's Gated SAE setup explicitly inherits. The April update **flags shrinkage** as a residual problem; this June update **operationalizes the shrinkage fix** with the Gated and TopK variants. April also previews the **research-by-other-groups** survey format (with a four-paper Section 9: Marks et al. on sparse feature circuits, Gurnee on pathological reconstruction errors, Lee et al. on DPO toxic neurons, Feng & Steinhardt on entity binding); this June update's "Research By Other Groups" placeholder is empty by contrast — the survey discipline did not stick across consecutive months.

## Sources

- This page (the source itself).

## Related

- Concept: [Sparse autoencoders](../concepts/sparse-autoencoders.md) — the substrate the variants in this update vary.
- Concept: [SAE evaluation methods (quantified autointerpretability)](../concepts/sae-evals.md) — the August follow-up that closes the interpretability-comparison gap this update flags.
- Source: [Circuits Updates – July 2024](circuits-updates-july-2024.md) — sibling update, 33 days later.
- Source: [Circuits Updates – August 2024](circuits-updates-august-2024.md) — direct successor, 70 days later, closes the interpretability-comparison gap.
- Source: [Circuits Updates – September 2024](circuits-updates-sept-2024.md) — third sibling Transformer Circuits update of the wiki's 2024 quarterly run.
- Topic: [Interpretability](../topics/interpretability.md)
