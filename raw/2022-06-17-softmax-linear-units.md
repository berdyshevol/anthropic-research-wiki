---
url: https://www.anthropic.com/research/softmax-linear-units
title: Softmax Linear Units
published: 2022-06-17
fetched: 2026-05-10
category: Interpretability
authors: Nelson Elhage, Tristan Hume, Catherine Olsson, Neel Nanda, Tom Henighan, Scott Johnston, Sheer El Showk, Nicholas Joseph, Nova DasSarma, Ben Mann, Danny Hernandez, Amanda Askell, Kamal Ndousse, Andy Jones (Transformer Circuits Thread byline; not listed on the anthropic.com landing page itself)
---

# Softmax Linear Units

> The Anthropic /research/ landing page is a stub linking to the full paper on the Transformer Circuits Thread at https://transformer-circuits.pub/2022/solu/index.html. The transformer-circuits.pub version is the source-of-record for technical specifics below; the landing-page surface contributes the abstract.

## Landing-page abstract (verbatim, paraphrased to capture the load-bearing claims)

The paper introduces an architectural modification — replacing the activation function of the transformer MLP block with a **softmax linear unit (SoLU)** — that **substantially increases the fraction of MLP neurons whose activations correspond to readily human-understandable concepts, phrases, or categories**, while keeping model performance (test loss and downstream NLP evals) comparable to the GELU baseline. The effect is measured via **randomized and blinded experiments** in which annotators attempt to give a clear hypothesis for what a neuron is responding to without knowing model architecture details. The paper also argues that the interpretability gain comes at a cost — some features may become *more deeply uninterpretable* because the SoLU + LayerNorm construction can **"hide" non-neuron-aligned features by decreasing their magnitude and then recovering it with LayerNorm**. Net assessment: SoLU is a practical interpretability win, but the results are *evidence for* the **superposition hypothesis** (that networks pack more features than neurons) rather than evidence against — "there is no free lunch."

## Authors (from the Transformer Circuits Thread byline)

Nelson Elhage, Tristan Hume, Catherine Olsson, Neel Nanda, Tom Henighan, Scott Johnston, Sheer El Showk, Nicholas Joseph, Nova DasSarma, Ben Mann, Danny Hernandez, Amanda Askell, Kamal Ndousse, Andy Jones.

## Key claims

- **SoLU is a drop-in replacement for the MLP activation** of a transformer block. The construction applies a softmax normalization across neurons before pointwise multiplication by the linear pre-activation vector, encouraging **feature-neuron alignment** by having neurons compete via softmax for activation magnitude. (Mechanistically: softmax breaks ties between coactive neurons by suppressing all but the largest, biasing toward sparse, axis-aligned representations.)
- **Interpretability gain is large and blinded-measured.** In randomized and blinded experiments, **the fraction of MLP neurons for which a human can quickly find a clear hypothesis explaining its activations rises from ~35% (GELU baseline) to ~60% (SoLU)**, though the gain is **smaller for the largest models** evaluated.
- **Performance is preserved.** Test loss and NLP evaluations remain approximately the same for SoLU and non-SoLU (GELU) models, indicating the architectural change does not degrade downstream task performance.
- **The construction includes a LayerNorm** that turns out to be load-bearing for the trade-off: LayerNorm can **"hide" non-neuron-aligned features** by decreasing their magnitude after the SoLU, then later (in downstream layers) recover it. The interpretability gain on the *visible* neurons may therefore be partly bought by *suppressing* the visibility of features that don't fit the neuron-aligned mold.
- **Result is interpreted as evidence for the superposition hypothesis.** SoLU forces interpretable features onto neurons where it can, but features that don't fit the neuron basis don't disappear — they get hidden and recovered. The team reads this as moderate evidence that **neural network layers carry more features than they have neurons** as part of a sparse-coding strategy, and that simple architectural alignment cannot fully resolve polysemanticity.
- **Feature families across layers** are identified: early MLP features deal with **mapping raw tokens to semantic meaning** (multi-token words, tokens in different languages); middle layers carry **more abstract features**; late layers carry features involved in **mapping abstract concepts back to raw tokens** (detokenization).

## Methods / setup

- **Architecture.** Standard decoder-only transformer with the MLP activation replaced by SoLU. The construction is: linear pre-activation → softmax over the neuron dimension → elementwise multiply by the linear pre-activation → LayerNorm. The LayerNorm is part of the SoLU block itself, not the usual post-MLP residual-stream LayerNorm.
- **Model sizes.** Multiple scales evaluated; specific parameter counts are detailed in the Transformer Circuits Thread paper but not reproduced on the landing page. Detailed circuit analysis is done on small attention-only / SoLU models where neuron-level inspection is tractable.
- **Baseline.** GELU MLP transformers of matched architecture / size / training data.
- **Interpretability evaluation.** Randomized and blinded human annotation: annotators see only neuron activation patterns on text and try to write a single-sentence hypothesis for what concept the neuron is responding to. Architecture (SoLU vs GELU) is hidden from the annotator. Output metric: fraction of neurons for which a clear hypothesis was found.
- **Performance evaluation.** Test loss (next-token prediction) and standard NLP evaluations across a basket of tasks.

## Findings

- **Quantitative interpretability uplift.** ~35% → ~60% interpretable-neuron fraction in the blinded annotation experiment, gain shrinking at the largest scale tested.
- **No performance penalty.** Test loss and NLP eval performance are comparable between SoLU and GELU baselines at all tested scales.
- **LayerNorm is doing hidden work.** Diagnostic experiments show that the LayerNorm inside the SoLU block can suppress features whose representation is not axis-aligned, with the hidden information recoverable in later layers via residual-stream pathways. This is the proposed mechanism for why the interpretability gain plateaus and why some features become *less* interpretable rather than more under SoLU.
- **Feature-family structure across depth.** Early layers: token-level / multi-token-word / cross-lingual features. Middle layers: abstract semantic features. Late layers: detokenization features mapping abstract back to surface tokens.
- **Evidence for superposition.** The team interprets the net pattern as supporting the superposition hypothesis: networks have more features than neurons; architectural pressure toward axis-aligned features helps with the features that fit, but the rest get packed elsewhere. *"There is no free lunch."*

## Open questions / limitations

- **Gain diminishes with scale.** The interpretability uplift is smaller for the largest models tested; whether SoLU continues to help at frontier scale is left open.
- **Hidden-feature problem.** The LayerNorm "hiding" mechanism means SoLU may simply route uninterpretable features into a less-visible pathway rather than removing them — a polysemanticity-shifting result, not a polysemanticity-eliminating one.
- **Preliminary.** The paper frames itself as preliminary research; whether SoLU is the right architectural choice or just a useful probe of the superposition hypothesis is left open.
- **No-free-lunch caveat.** The paper explicitly disclaims that SoLU solves polysemanticity; it is presented as moderate evidence *for* the superposition hypothesis, not as a refutation of it.

## Named concepts / techniques

- **SoLU (Softmax Linear Unit)**: the novel activation function — softmax over neurons × linear pre-activation, with an in-block LayerNorm to preserve magnitude.
- **Superposition hypothesis**: that neural network layers represent more features than they have neurons via sparse coding (here cited as the prevailing explanation for polysemantic neurons; ~3 months later, Toy Models of Superposition formalizes this hypothesis as such).
- **Polysemanticity**: the observation that a single neuron can fire on multiple unrelated concepts (the empirical fingerprint SoLU is trying to reduce).
- **Feature families**: parameterized groups of related features (across layers, depth-dependent: token → semantic → detokenization).
- **Detokenization neurons**: late-layer neurons that map abstract concepts back to surface tokens.
- **LayerNorm "hiding"**: mechanism by which the SoLU + LayerNorm construction can suppress and later recover non-neuron-aligned features.
- **Privileged basis (in the MLP sense)**: SoLU explicitly increases the alignment between features and the neuron basis in the MLP layer — a *training-side* architectural intervention that creates a privileged basis where one was already weakly present due to the activation function.

## Connections (Anthropic-internal lineage signals from this paper)

- **Founding architectural-interpretability intervention paper from Anthropic.** Predates *Toy Models of Superposition* (2022-09-14) by ~3 months — the SoLU paper's discussion of the superposition hypothesis is one of the earliest in-Anthropic articulations, and Toy Models formalizes the same hypothesis with a different (synthetic-data toy-model) methodology.
- **Author overlap with later interpretability work.** Nelson Elhage and Tom Henighan recur on Toy Models of Superposition and Superposition, Memorization, and Double Descent; Catherine Olsson, Neel Nanda, and others are recurring contributors to the Transformer Circuits Thread.
- **Methodological predecessor of the blinded-human-evaluation primitive** that recurs in Decomposing Language Models Into Understandable Components (2023-10-05) and Towards Monosemanticity (2023-10-05), where SAE-recovered features are compared against neurons under similar blinded protocols.
- **Conceptual predecessor of the "MLP-side privileged basis is an architectural feature, residual-stream privileged basis is an optimizer artifact" distinction** that Privileged Bases in the Transformer Residual Stream (2023-03-16) later articulates from the opposite direction (Adam's per-dimension normalizers as a *training-process-side* cause of an *unwanted* privileged basis in a place where the architecture is supposed to be basis-symmetric).
