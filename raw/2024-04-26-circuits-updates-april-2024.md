---
url: https://www.anthropic.com/research/circuits-updates-april-2024
title: Circuits Updates – April 2024
published: 2024-04-26
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah, Shan Carter, Adam Jermyn, Josh Batson, Tom Henighan (post leads); Jack Lindsey, Tom Conerly, Adly Templeton, Jonathan Marcus, Tom Henighan (Section 2 — Scaling Laws); other section authors not individually attributed in the rendered post
---

# Circuits Updates – April 2024

> The Anthropic landing page is a stub: "We report a number of developing ideas on the Anthropic interpretability team, which might be of interest to researchers working actively in this space. Some of these are emerging strands of research where we expect to publish more on in the coming months. Others are minor points we wish to share, since we're unlikely to ever write a paper about them." Treat as preliminary lab-meeting work, not a mature paper. Substantive content lives at https://transformer-circuits.pub/2024/april-update/index.html.

## Table of contents

1. **Open Roles in Mechanistic Interpretability** — Chris Olah, Shan Carter, Adam Jermyn, Josh Batson, Tom Henighan
2. **Scaling Laws for Dictionary Learning** — Jack Lindsey, Tom Conerly, Adly Templeton, Jonathan Marcus, Tom Henighan
3. **Update on how we train SAEs** — (no individual byline)
4. **How Strongly do Dictionary Learning Features Influence Model Behavior?** — (no individual byline)
5. **Interpretability Architectures Project** — (no individual byline)
6. **Caloric and the Utility of Incorrect Theories** — (no individual byline)
7. **Open Problem: Attribution Dictionary Learning** — (no individual byline)
8. **Isolating Circuits Paths of Different Lengths** — (no individual byline; only one short paragraph in the rendered post; appears under-developed/placeholder)
9. **Research By Other Groups** — (no individual byline)

## Section 1: Open Roles in Mechanistic Interpretability

- Field is small but growing fast: estimated **~50 full-time positions** focused on mechanistic interpretability worldwide.
- **Anthropic's interpretability team is 17 people** — "a significant fraction" of the field.
- **Hired 10 people in 2023.** Continued hiring in 2024; expect "substantial" growth in 2024 and 2025.
- Three roles flagged:
  - **Managers** — described as "the most important role" being hired for; growth bottlenecked on management capacity. Hard to fill: needs research/engineering experience plus people-and-project-management skills plus enthusiasm for the research agenda.
  - **Research Scientists** — "strong scientists, not necessarily experienced ML researchers." Most of the team comes from astrophysics, condensed matter, mathematics, neuroscience. Needs evidence of engagement with mechanistic interpretability and sufficient coding ability.
  - **Research Engineers** — "strong software engineers"; ML experience optional. Cites Nelson Elhage and Tristan Hume as examples of engineers who joined and "quickly grow to perform state of the art research."
- Internal note: "we don't really distinguish between research engineers and scientists" — all team members do both, with varying strengths.
- **New interpretability architectures project** flagged: applicants interested should mention it on their application (see Section 5).

## Section 2: Scaling Laws for Dictionary Learning

- **Goal.** Understand (1) how additional compute improves SAE dictionary learning and (2) how to allocate that compute between number of features and number of training steps.
- **Case study setup.** SAEs trained on the **residual stream following the third layer of a four-layer transformer**.
- **Loss-as-proxy quality measure.** They lack a "gold-standard" assessment for dictionary-learning quality. Proxy: training loss = weighted MSE + L1 penalty on feature activations. **Default loss: MSE + 5·L1.** Qualitatively similar results across other linear combinations of MSE and L1, or under MSE + L0 trade-offs. Note: losses with different L1 coefficients are not comparable; final L1 selected by which produces the most useful features for downstream interpretability.
- **Framework.** Treat dictionary learning as a standard ML problem; apply Kaplan et al. 2020 / Hoffman et al. 2022 scaling-laws methodology.
- **Compute.** Compute (FLOPS) scales with the **product of (number of features) × (number of training steps)** with input dimension and other hyperparameters held constant.
- **Sweep.** A "thorough sweep" over feature count and training steps, fixing learning rate, batch size, optimization protocol, etc.
- **No closed-form scaling-law exponents quoted in the rendered text** — the quantitative results live in figures (charts not transcribed). The section is methodological framing for the section that follows.

## Section 3: Update on how we train SAEs

This is the **load-bearing technical section** of the article and the **most cited downstream** (the June 2024 update points back to it explicitly for "unconstrained decoder norm" in the Gated SAE setup).

### Setup and notation

- `n` = input/output dimension; `m` = autoencoder hidden dim; `s` = dataset size.
- Encoder weights `W_e ∈ R^{m×n}`; decoder weights `W_d ∈ R^{n×m}`; biases `b_e ∈ R^m`, `b_d ∈ R^n`.
- Forward pass:

  ```
  f(x) = ReLU(W_e x + b_e)
  x̂   = W_d f(x) + b_d
  ```
- **Loss function:**

  ```
  L = (1/|X|) Σ_{x∈X} ||x - x̂||₂² + λ Σ_i |f_i(x)| · ||W_{d,i}||₂
  ```

  - **The columns of `W_d` have unconstrained L2 norm** (in *Towards Monosemanticity* they were constrained to norm 1).
  - **The sparsity penalty has been changed to include `||W_{d,i}||₂` (the L2 norm of decoder columns).**
  - **"We believe this was the most important change we made from Towards Monosemanticity."**

### Initialization

- `b_e`, `b_d` initialized to zero.
- `W_d` columns: random directions, **fixed L2 norm of 0.05 to 1** (set unprincipled-ly based on `n`, `m`; "0.1 is likely reasonable in most cases").
- `W_e` initialized to `W_d^T` (tied init).

### Data

- Dataset rows shuffled.
- Dataset scaled by a single constant such that **`E[||x||₂] = √n`** — so the same `λ` value means the same thing across datasets generated by different-sized transformers.

### Optimization

- **Adam** with `β1 = 0.9`, `β2 = 0.999`, **no weight decay**.
- Learning rate varies with scaling laws; **5e-5 is a reasonable default.** Decayed linearly to zero over the **last 20%** of training.
- Training steps vary with scaling laws; **200k is a reasonable default.**
- **Batch size 2048 or 4096** ("believed to be under the critical batch size").
- **Gradient clipping:** `clip_grad_norm` to **1**.
- **`λ` warmup:** initially 0, linearly increases to its final value over the **first 5% of training steps**. **Reasonable default `λ = 5`.**

### Resampling / ghost grads / fine-tuning

- **No resampling, no ghost grads, no fine-tuning** — "less than 1% of features are dead at end of training" (dead = no activation in 10M samples).

### Bookkeeping reformulation

- Conceptually a feature's activation is now `f_i · ||W_{d,i}||₂` instead of `f_i`.
- For analysis they construct an equivalent model with `||W_{d,i}||₂ = 1` columns via:
  - `W_e' = W_e · ||W_d||₂`
  - `b_e' = b_e · ||W_d||₂`
  - `W_d' = W_d / ||W_d||₂`
  - `b_d' = b_d`

### Self-flagged limitations

- **Initialization needs improvement.** As `m` grows, reconstruction loss at initialization grows. May cause problems for sufficiently large `m`. Better init might let them remove gradient clipping.
- **Resampling not seen to help loss**, but resampling "low value" features might.
- **Post-training (e.g. "Addressing Feature Suppression in SAEs")** may help.
- **Improving shrinkage** is an area for improvement.
- "There are likely other areas for improvement we don't know about."

### Empirical claims

- Given a fixed dataset, **as `m` increases, loss consistently decreases**. Increased `m` to **single-digit millions** without issues. Holds across transformer sizes and across MLP-activation vs residual-stream targets.
- Old setup (Towards Monosemanticity) "would frequently have higher loss, many dead features, or many nearly identical features" at large `m`.
- **`L0` is unstable for some configurations.** Example: training twice as long with half the number of features → <1% change in MSE/L1 but **30% decrease in L0**. Comparing `(L0, MSE)` or `(L0, % MLP loss recovered)` curves requires care.

### Reported results table (small models, 131,072 features, 200k train steps, batch size 4096)

| Type of run | λ | L0(f) | L1(f) | Normalized MSE | Frac CE-loss recovered |
|---|---|---|---|---|---|
| 1L MLP | 2 | 99.62 | 17.23 | 0.0305 | 0.9831 |
| 1L MLP | 5 | 38.69 | 11.60 | 0.0661 | 0.9640 |
| 1L MLP | 10 | 20.07 | 7.12 | 0.1312 | 0.9143 |
| 4L MLP (layer 2) | 2 | 264.03 | 95.03 | 0.0682 | 0.9682 |
| 4L MLP (layer 2) | 5 | 69.93 | 56.92 | 0.1255 | 0.9290 |
| 4L MLP (layer 2) | 10 | 26.48 | 39.43 | 0.1849 | 0.8844 |
| 4L Residual stream (layer 2) | 2 | 81.59 | 30.37 | 0.0954 | 0.9572 |
| 4L Residual stream (layer 2) | 5 | 33.23 | 19.12 | 0.1630 | 0.9044 |
| 4L Residual stream (layer 2) | 10 | 8.71 | 12.54 | 0.2546 | 0.8388 |

### "We make changes" — the team's bar

- Excited by changes that consistently decrease loss by ≥1%, or roughly equivalent loss with simpler training.

## Section 4: How Strongly do Dictionary Learning Features Influence Model Behavior?

### Question

- SAE features are optimized for sparse reconstruction. Concern: even though they look semantically meaningful, do they capture the abstractions the model actually uses for computation, or are they human-friendly post-hoc decompositions? Test: do **feature ablations / amplifications produce outsized impact** vs control perturbations of similar magnitude?

### Method

- SAE trained on the residual stream after layer 3 of a 4-layer transformer.
- For each feature, take a representative sample of datapoints where it is non-zero.
- **Feature ablation:** scale activation by 0.
- **Feature doubling:** scale activation by 2.
- Propagate the modified residual stream forward (same procedure as in *Towards Monosemanticity*).
- Compare to controls, **all magnitude-matched** to the feature-rescaling perturbation:
  - **Random perturbation in model activations** (residual stream) — weak baseline (variance not isotropic).
  - **Random perturbation in feature activations** — stronger baseline; the random vector is in feature space, propagated through `W_d`.
  - **"Dampen feature activations":** perturbation antiparallel to SAE reconstruction (≈ "spreading out" a feature ablation across all features in proportion to their activity).
  - **"Dampen model activations":** perturbation antiparallel to model activity. Note: model activations include the SAE bias term and the SAE error vector `(x - SAE(x))`, neither of which is affected by feature dampening.
  - **"Perturb along residual":** perturbation along `-(x - SAE(x))` (the SAE reconstruction-error direction).
- Outcome metric: average increase in model loss after the perturbation.

### Findings

- **Feature ablation has substantially greater impact on model performance than either random-perturbation control.**
- **Asymmetry:** **ablating** a feature has a larger effect than **doubling** it by the same amount → suggests feature influence on outputs **(partially) saturates at high activation**.
- **"Dampen feature activations" produces effects similar to single-feature ablations** at the same magnitude.
- **"Dampen model activations" has less impact than "dampen feature activations."** In later layers the dampen-model-activations effect almost vanishes. Therefore the dampening effect is not just about reducing activation norm; the SAE-relevant directions are special.
- **"Perturb along residual" is substantially more impactful than random perturbations, but less than feature ablations.** Consistent with Gurnee's finding (described in Section 9) that SAE reconstruction errors are "pathological"; suggests SAE reconstruction errors lie primarily along feature directions.
- **The outsized impact of ablating features is more pronounced for residual-stream features than MLP-layer features** — residual and MLP features may play different functional roles.

## Section 5: Interpretability Architectures Project

- Observation: certain architectural decisions make interpretability harder — **layernorm** complicates circuit analysis and attribution; **SoLU** was an attempt at making models more interpretable that "wasn't the right approach."
- **Launch announcement:** "experimental working group to explore more interpretable architectures." Investigates architectural decisions that might make interpretability easier; collaborates with the **Pretraining team** to support implementation.
- Smaller than the main interpretability teams (dictionary learning, attention, circuits). Members embedded in **both Interpretability and Pretraining**, sometimes contributing to projects on both broader teams.
- **Hiring channel:** apply to research scientist or research engineer role; mention interest in interpretable architectures.

## Section 6: Caloric and the Utility of Incorrect Theories

- **Analogy.** "Caloric theory" — 17th century theory of heat as a self-repelling massless substance — was wrong, but explained many phenomena: hot object contains caloric, in contact with cold object the caloric flows out, both temperatures equalize.
- "Although it was wrong, it yielded insights which we still hold true today." Cited example (via Wikipedia): **Sadi Carnot** developed the **Carnot cycle** "purely on the basis of caloric theory," which "still forms the basis of heat engine theory" and led 30 years later to the recognition of the **second law of thermodynamics**. Caloric theory also produced a correction to Newton's calculation of the speed of sound in air that held for nearly a century.

### Implications for interpretability (subsection)

- "Our initial theories will probably be wrong, and we should be willing to change our theories in the face of experimental evidence."
- "Designing experiments which demonstrate that those theories are wrong will be a central challenge for us."
- **Wrong theories can still provide real utility.** "Even if we think the **superposition hypothesis** will be disproven in the future, which it may very well be, using it is not a fool's errand. There is still hope that it will be 'correct enough' to illuminate practical safety wins and even scientific understanding which outlive the superposition hypothesis itself."

## Section 7: Open Problem: Attribution Dictionary Learning

### Motivation

- "Ordinary dictionary learning only considers activations. It ignores gradients and weights. It seems like we should be able to make it much more efficient if we didn't do this."
- Features have a dual nature:
  - **Looking backwards toward input → "representations"**
  - **Looking forwards toward output → "actions"**
  - Both should be sparse — features should sparsely represent the input activations and sparsely affect the output gradients. **Conjunction of two kinds of sparsity.**

### Concrete proposal

- Standard dictionary learning: `x ≈ x' = D y`, with `x` dense activations, `y` sparse feature activations, `D` dictionary.
- Standard SAE loss: `L_SAE = ||x - x'||² + λ ||y||₁` (reconstruction + activation sparsity).
- **Linear attribution vector:** `A_x = x ⊙ ∇_x L_LLM`. Approximation of how each element of `x` affects LLM loss. Analogous: `A_y = y ⊙ ∇_y L_LLM`. Note: `∇_y L_LLM = D^T ∇_x L_LLM` if dictionary is fixed — easy to compute once `∇_x L_LLM` is saved.
- **Proposed augmented loss:**

  ```
  L_SAE = ||x - x'||² + λ||y||₁ + α||A_y||₁ + β |(x - x') · ∇_x L_LLM|
  ```

  - First two terms: reconstruction error + activation sparsity.
  - Third term: **attribution sparsity penalty** (sparse `y ⊙ ∇_y L_LLM`).
  - Fourth term: **unexplained-attribution penalty** — penalize SAE error projected onto loss gradient.

### Connections

- Directly optimizes the sparsity of the **attribution vector** they used to study feature circuits in the *Using Features For Easy Circuit Identification* line. Related: Marks et al. (circuits of features), Kramár et al. (attribution patching), Olah et al. (attribution to neurons in vision models).

### Empirical note

- "Briefly investigated" features produced by this loss in a **one-layer transformer**. "At first glance, they seemed about equally good to our normal features in that context." Not dispositive; plan to revisit "at some point in the future, but it may not be for a few months, and could be an interesting subject for someone else to investigate in the interim."

## Section 8: Isolating Circuits Paths of Different Lengths

- Refers back to *A Mathematical Framework for Transformer Circuits*, in which they "briefly described an algorithm for studying paths of length at most k": "On the next iteration, we use the paths of length 1, and save the paths of length 2. And so on."
- The rendered post does not develop the section beyond that brief reference. Functions as a placeholder/very-short note.

## Section 9: Research By Other Groups

The team highlights four external papers of interest. (Section explicitly framed as "a selection of potential interest" rather than comprehensive.)

### 9.1 "Sparse Feature Circuits: Discovering and Editing Interpretable Causal Graphs in Language Models" — Marks, Rager, Michaud, Belinkov, Bau, Mueller

- Scalable methods for identifying model **circuits** across language tasks on a **6L 70M-parameter Pythia model**.
- Contributions:
  - **Dictionary learning with reconstruction error routed back into the model** for attribution analysis.
  - **Zero-ablation faithfulness metric** + procedure for **unsupervised circuit discovery**.
  - **Circuit editing for model debiasing.**
  - Notes on scalable causal effect estimation.
- Train SAEs separately on residual streams, MLP outputs, attention outputs. Treat feature activations as nodes; also include **residual nodes** for SAE error (complete decomposition, but high-dimensional/uninterpretable). Attribution analysis identifies important nodes for a given output. Importance-thresholded nodes + edges → candidate circuit.
- **Quality metrics:**
  - **Interpretability**: human raters find sparse features more interpretable than neurons.
  - **Faithfulness**: proportion of model performance explained by circuit relative to mean-ablated model.
  - **Completeness**: removing a small number of nodes can eliminate task performance.
- **SHIFT (Spurious Human-interpretable Feature Trimming):** reduce spurious bias by manually editing the feature circuit; preserves downstream performance.
- Caveats: faithfulness numbers leave room for additional pathways; large node count to recover good performance may indicate current SAEs aren't the sparsest representation of computation.

### 9.2 "SAE reconstruction errors are (empirically) pathological" — Gurnee

- Tests whether SAE reconstructions faithfully preserve next-token predictions on **GPT2-small**.
- Compares substituting `x` with `SAE(x)` versus matched-norm random perturbations (norm of perturbation matched to `||x - SAE(x)||`; angle of perturbed vector matched too).
- Finding: **across all layers**, substituting `SAE(x)` increases KL divergence between original and substituted next-token probabilities **significantly more than the random perturbations** — even controlling for norm differences. **SAE reconstructions introduce systematic, not random, errors.**
- Three candidate explanations:
  1. SAE has not learned all features needed for faithful reconstruction.
  2. SAE has learned the features but the encoder fails to infer correct activations.
  3. Some component of model activity is **not well-described by sparsely active linearly encoded features** but is still important.
- The team's Section 4 results sit alongside Gurnee's: their "perturb along residual" finding is consistent with reconstruction errors lying primarily along feature directions.

### 9.3 "A Mechanistic Understanding of Alignment Algorithms: A Case Study on DPO and Toxicity" — Lee et al.

- Studies how **DPO fine-tuning** changes a pretrained model (**GPT-2 Medium**).
- Train probe for toxicity on final-layer residual stream from a curated toxic/non-toxic dataset. Identify MLP neurons whose output vectors have high cosine similarity with the probe ("**toxic neurons**"); inspect via logit lens — they output profane/scatological/insulting tokens.
- Steering reduces toxic completions: with the probe vector, with the most-toxic-neuron output vector, or with the top PC of toxic neurons.
- DPO finetuning optimizes a two-part loss (favors non-toxic completions; preserves output distribution in KL sense).
- **Striking finding:** DPO reduces toxic completions more than steering, while **every parameter vector in the finetuned model has cosine similarity ≥ 0.99 with the original.** "Though its parameters have barely moved... their collective movement is enough to avoid toxic outputs."
- **Mechanism:** many MLP neuron output vectors **in layers preceding** the toxic neurons have small changes that **decrease the pre-activation of toxic neurons**. Because GPT2 uses GeLU (slightly negative when inactive), the weights actually shift positively aligned with the in-weights of toxic neurons. The cumulative shift across many neurons in many layers is enough to reduce toxic outputs.
- **Implication:** toxic neurons are still there. Behavior resumes if they are reactivated. Authors show **upscaling the in-weights to toxic neurons reactivates toxic behavior**. Connects to the broader literature on **jailbreaks** of HHH models — jailbreaks exist because finetuning reduces incidence but doesn't remove mechanism.

### 9.4 "How do Language Models Bind Entities in Context?" — Jiahai Feng & Jacob Steinhardt (late 2023)

- Setup: simple retrieval problems like "Context: Alice lives in the capital city of France. Bob lives in the capital city of Thailand. Question: Which city does Bob live in?" — entities and attributes are single tokens.
- **Information needed for entity/attribute retrieval is stored entirely in the residual stream of the entity token** (e.g., "France", "Thailand"). Swapping the residual streams of `X` and `Y` between two examples "A is X, B is Y" makes the model believe "A is Y."
- Hypothesize binding represented as a sum of an **entity vector** + an **abstract binding vector**.
- Subtract activations of the same entity in two retrieval contexts to isolate the binding vector. Find a **continuous subspace of valid binding vectors**, with **at least two dimensions**. Correct retrieval depends on the two binding vectors being sufficiently different.
- **Cross-task transfer:** binding subspace is **abstract entity-tracker direction**, not entity-specific. Activations transfer across totally different categories/tasks ("the first named entity"). Ability to transfer **grows with model size up to LLaMA 30B**.
- Consistent with Anthropic's unpublished finding of neurons that fire on "the first named entity in a piece of text, regardless of the name" (original work by Catherine Olsson).

## Open questions / limitations explicitly flagged

- **No gold-standard quality measure for dictionary learning.** Loss is a proxy; final L1 selection is interpretability-driven, not loss-driven.
- **L0 instability** when comparing setups: training-time/feature-count tradeoff can change L0 by 30% with <1% change in MSE.
- **SAE init.** Reconstruction loss at initialization grows with `m`; better init might allow removing gradient clipping.
- **Shrinkage** is a residual problem (the L1 penalty still suboptimally reduces feature activations even with the unconstrained-decoder-norm change). Closed in part by the Gated/TopK-variant work in the **June 2024 update**, which cites this April update for the "unconstrained decoder norm" methodology and further explores variants.
- **Attribution dictionary learning is preliminary** — "about equally good" features in a one-layer transformer; the team plans to revisit but invites others to investigate.
- **"Isolating Circuits Paths of Different Lengths" section is essentially empty** — only one sentence referencing *A Mathematical Framework*.
- **Wrong theories** (caloric, perhaps superposition) caveat: be willing to change theory in face of experimental evidence; design disconfirming experiments.

## Named concepts / techniques / artifacts

- **Sparse autoencoders (SAEs).** The training-recipe update is the wiki's earliest ingested specification of Anthropic's post-*Towards Monosemanticity* training setup.
- **Towards Monosemanticity.** Predecessor paper; this update's main change is the unconstrained-decoder-norm + decoder-L2-weighted-L1-penalty modification.
- **Scaling laws** (Kaplan 2020; Hoffman 2022).
- **Dictionary learning** as ML hyperparameter optimization.
- **Linear attribution** (`A_x = x ⊙ ∇_x L_LLM`).
- **Attribution dictionary learning** (open problem proposed here).
- **Mathematical Framework for Transformer Circuits** (referenced — paths-of-length-`k` algorithm).
- **Caloric theory** (epistemological analogy).
- **Superposition hypothesis** (named explicitly as a possibly-incorrect-but-still-useful theory).
- **Feature ablation / feature doubling** as causal validation primitives.
- **Residual stream / MLP layer features** distinction (residual features show outsized ablation effect compared to MLP).
- **Layernorm** as an interpretability obstacle; **SoLU** as a failed past attempt at architectural interpretability.
- **Interpretability Architectures Project** — new working group launching in collaboration with Pretraining.
- **SHIFT (Spurious Human-interpretable Feature Trimming)** — Marks et al.'s circuit-edit-based debiasing primitive.
- **DPO** + **toxic neurons** + **upscaling input weights** as unalignment-via-reactivation primitive (Lee et al.).
- **Entity binding vectors** and **abstract entity trackers** (Feng & Steinhardt) — first ingested mention of cross-task-transferable abstract entity-marker directions.
- **"SAE reconstruction errors are pathological"** (Gurnee) — earliest ingested external diagnosis of systematic SAE error structure; resonates with Section 4's "perturb along residual" finding.

## References to prior or follow-up Anthropic work

- **Predecessor:** *Towards Monosemanticity* (Bricken et al.) — the SAE training recipe this update revises.
- **Direct successor:** [Circuits Updates – June 2024](https://www.anthropic.com/research/circuits-updates-june-2024) — replicates Gated SAEs (Rajamanoharan et al., DeepMind) and TopK SAEs (Gao et al., OpenAI); cites this April update by name for "unconstrained decoder norm" methodology in the Gated SAE setup.
- **Mapping the Mind / Scaling Monosemanticity** (May 2024, ~25 days later) — applies dictionary learning at scale to Claude 3 Sonnet.
- **Engineering Challenges of Scaling Interpretability** (June 2024, ~48 days later) — engineering-side reflection on the same scaling.
- **Circuits Updates – July / August / September / etc. 2024** — sibling Transformer Circuits Updates.
- **Using Features For Easy Circuit Identification** (referenced as the source of the linear-attribution machinery the attribution-dictionary-learning proposal generalizes).
