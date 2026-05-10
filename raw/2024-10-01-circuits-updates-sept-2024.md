---
url: https://www.anthropic.com/research/circuits-updates-sept-2024
title: Circuits Updates – September 2024
published: 2024-10-01
fetched: 2026-05-10
category: Interpretability
authors: Emmanuel Ameisen, Joshua Batson (Investigating Successor Heads); Jack Lindsey (editor); SAE oversampling authors not listed
---

# Circuits Updates – September 2024

Hosted on the Anthropic interpretability team's external venue, the Transformer Circuits Thread (https://transformer-circuits.pub/2024/september-update/index.html). The Anthropic.com page is a pointer to this update.

## Framing

The authors explicitly disclaim research maturity. Readers should treat these findings "like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper." The update collects "emerging strands of research where we expect to publish more on in the coming months" and "minor points we wish to share, since we're unlikely to ever write a paper about them."

## New Posts

### 1. Investigating Successor Heads

**Authors:** Emmanuel Ameisen, Joshua Batson; edited by Jack Lindsey.

**Related work.** The authors replicate findings from Gould et al. (2023): language models contain "a small number of successor heads which implement succession in many ordinal sequences (numbers, days, months, etc.): mapping 2 to 3, Wednesday to Thursday, and G to H."

**Contribution.** The team employed four complementary methods to identify and analyze successor heads in an 18-layer model, "including a novel method based on ICA" (Independent Component Analysis).

**Methodology — weight inspection approach:**

- Created a dataset of ordinal sequences (numerals, alphabetic letters, weekday and month names — all tokenized as single tokens).
- Captured residual stream representations after the first MLP layer.
- Analyzed the Output-Value (OV) circuit of each head by materializing n_ordinal_token × n_ordinal_token matrices.
- Scored heads by the fraction of ordinal tokens mapped to their correct successors.

**Findings:**

- The top-scoring head correctly mapped approximately **80%** of ordinal tokens to their successors.
- The OV matrix displayed "a strong super-diagonal component" (visualized with red indicating higher values).
- Secondary patterns:
  - **Block structure** mapping equivalent tokens across lists (e.g., "1" mapped to both "2" and "two").
  - **Systematic suppression** of earlier tokens in sequences (lower diagonals typically blue), interpretable as a "don't go backwards" effect on ordinal succession.

### 2. Oversampling a Topic in the SAE Training Set Results in More Detailed Features Related to that Topic

**Key insight.** When specific topics are oversampled during Sparse Autoencoder (SAE) training, the resulting SAE develops more granular and detailed feature representations for those topics. This suggests that SAE feature granularity is sensitive to the data distribution at training time, and that targeted oversampling is a lever for surfacing more specific features in a topic of interest.

## Concepts and entities mentioned

- **Sparse Autoencoders (SAEs)** — primary interpretability tool discussed.
- **Successor heads** — attention heads implementing ordinal succession.
- **Induction heads** and **previous-token tracking** — referenced as related mechanistic phenomena.
- **Copy suppression** — referenced as a previously characterized attention mechanism.
- **Output-Value (OV) circuit** — the component analyzed by weight inspection.
- **ICA (Independent Component Analysis)** — novel identification method employed.
- **Transcoders** and **attribution graphs** — interpretability techniques referenced contextually.

## Open questions and limitations

The document does not contain formal limitations or open-questions sections. The framing itself signals work-in-progress status: results are preliminary and may not generalize beyond the 18-layer model studied. No claim is made about whether successor heads exist or behave identically in larger models, and the SAE oversampling note does not quantify the trade-off (e.g., loss of breadth elsewhere) implied by changing the training mixture.
