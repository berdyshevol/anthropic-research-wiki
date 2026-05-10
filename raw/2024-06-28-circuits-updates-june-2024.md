---
url: https://www.anthropic.com/research/circuits-updates-june-2024
title: Circuits Updates – June 2024
published: 2024-06-28
fetched: 2026-05-10
category: Interpretability
authors: Hoagy Cunningham, Tom Conerly (Section 1 - Comparing TopK and Gated SAEs)
---

# Circuits Updates – June 2024

> Cross-posted from the [Transformer Circuits Thread](https://transformer-circuits.pub/2024/june-update/index.html). The Anthropic landing page is a stub; the substantive content lives on transformer-circuits.pub.

## Framing

Standard Transformer Circuits Update preamble: "treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper." Two sections in the table of contents:

1. Comparing TopK and Gated SAEs to standard SAEs
2. Research By Other Groups

Section 2 is a header with no substantive content in the source HTML — it appears as a placeholder pointer.

---

## 1. Comparing TopK and Gated SAEs to standard SAEs

**Authors:** Hoagy Cunningham, Tom Conerly

### Background

Recent papers proposed alternative approaches to training Sparse Autoencoders (SAEs) that improve the **L0 / Mean-Squared-Error tradeoff** primarily by addressing the **shrinkage issue** — the L1 penalty in standard SAEs causes feature activations to be suboptimally low, hurting reconstruction at any given sparsity target.

Three distinct alternatives discussed:

1. **Gated Sparse Autoencoders** — Rajamanoharan et al. (Google DeepMind). Add a gating mechanism that decouples the decision of *whether* a feature is active from *how much* it is active.
2. **TopK SAEs** — Gao et al. (OpenAI). Replace the L1 penalty with a TopK constraint: only the top K activations are kept, so L0 is exactly K by construction.
3. **Post-training finetuning** — Wright and Sharkey (MATS / Apollo). Finetune SAE parameters after the main training run to address shrinkage.

The team's earlier work (Jermyn et al., February 2024 update) had explored **tanh penalties** — also improving the L0/MSE tradeoff but at the cost of feature interpretability.

**Research gap before this update.** Rajamanoharan et al. found Gated SAEs preserve interpretability vs. standard SAEs. Gao et al. did not compare TopK interpretability against standard or gated. So whether TopK preserves interpretability while improving efficiency is open.

### Methods

Cunningham and Conerly **replicated the L0/MSE-tradeoff claims** from the recent papers, comparing on the same setup:

- Standard L1-penalized SAE (baseline)
- Gated SAE
- TopK SAE

Implementation details that mattered for getting the result:

- **Tied weight initialization** between encoder and decoder.
- **Unconstrained decoder norm** for the Gated SAE (per the team's April 2024 update).
- **Modified `L_aux` loss:** the decoder is **not frozen** during training. With a frozen decoder the team observed decoder-norm shrinkage and `r_mag` inflation.
- **TopK:** L0 equals K by construction.

### Results

- Both **Gated** and **TopK** SAEs significantly improve the L0/MSE tradeoff over standard L1-penalized SAEs — replicating the source papers' headline claims.
- **Gated and TopK perform comparably** to each other on the L0/MSE axis.
- **No interpretability comparison is reported in this update.** The authors flag that interpretability evaluation, especially for TopK, is the natural next step.

### Open questions / limitations

- **Interpretability comparison incomplete.** Especially for TopK, which had not been compared on interpretability against standard or Gated SAEs in prior work; the team flags this as the planned next step.
- The update gives qualitative comparisons; explicit quantitative metrics for L0/MSE improvements are not reproduced in the digest.
- Generalization across model scales and architectures is not characterized in this update.

---

## 2. Research By Other Groups

Header in the table of contents with no substantive content in the rendered article. Likely a placeholder for citations the team did not fill in.

---

## Named entities & concepts

**People (Anthropic):** Hoagy Cunningham, Tom Conerly. (The April 2024 update cited for unconstrained-decoder-norm methodology, and the February 2024 update cited for tanh penalties (Jermyn et al.), are referenced but not authored here.)

**Concepts introduced or sharpened in the wiki:**
- **Shrinkage issue** in L1-penalized SAEs (the wiki's earliest articulation).
- **Gated SAE** (Rajamanoharan et al., Google DeepMind) — variant; first wiki appearance as a named SAE family.
- **TopK SAE** (Gao et al., OpenAI) — variant; first wiki appearance.
- **Post-training finetuning** of SAE parameters (Wright and Sharkey, MATS / Apollo).
- **L0 / MSE tradeoff** as the primary axis along which SAE-variant work is being compared.
- **Tanh penalty** SAEs (Jermyn et al., Feb 2024 update) — referenced as prior team work that improved L0/MSE but reduced interpretability.

**Cited researchers / works:**
- Rajamanoharan et al., *Gated Sparse Autoencoders* (Google DeepMind).
- Gao et al., *TopK Sparse Autoencoders* (OpenAI).
- Wright and Sharkey (MATS / Apollo) — post-training finetuning of SAEs.
- Jermyn et al., February 2024 Circuits Update — tanh penalties.
- April 2024 Circuits Update — unconstrained decoder norm methodology for Gated SAEs.

## Connections to wiki

- Direct precursor to [Circuits Updates – August 2024](https://www.anthropic.com/research/circuits-updates-august-2024) (Lindsey / Cunningham / Conerly / Templeton / Persic), which compares **six** SAE variants (Vanilla / TopK / TopK_fixed / Gated / Tanh / Jump_relu) on the same eval substrate at ~260K features × ~400M tokens — closing the interpretability-comparison gap this June update flags. The August update also names **sort eval on randomly selected pairs** as the headline single-number SAE quality measure.
- Sibling Transformer Circuits update to [Circuits Updates – July 2024](https://www.anthropic.com/research/circuits-updates-july-2024) (Olah / Jermyn / Turner / Pearce / Bricken / Batson), 33 days later, which articulates the "dark matter" / sensitivity-vs-specificity caveats every SAE deployment sits under.

## Referenced links

- *Gated Sparse Autoencoders* (Rajamanoharan et al., DeepMind) — https://arxiv.org/abs/2404.16014
- *TopK SAEs* (Gao et al., OpenAI) — https://arxiv.org/abs/2406.04093
- Wright and Sharkey (MATS / Apollo) post-training finetuning note — https://www.alignmentforum.org/posts/3JuSjTZyMzaSeTxKk/addressing-feature-suppression-in-saes
- February 2024 Circuits Update (tanh penalties) — https://transformer-circuits.pub/2024/feb-update/index.html
- April 2024 Circuits Update — https://transformer-circuits.pub/2024/april-update/index.html
