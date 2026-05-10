---
url: https://www.anthropic.com/research/in-context-learning-and-induction-heads
title: In-context Learning and Induction Heads
published: 2022-03-08
fetched: 2026-05-10
category: Interpretability
authors: Catherine Olsson, Nelson Elhage, Neel Nanda, Nicholas Joseph, Nova DasSarma, Tom Henighan, Ben Mann, Amanda Askell, Yuntao Bai, Anna Chen, Tom Conerly, Dawn Drain, Deep Ganguli, Zac Hatfield-Dodds, Danny Hernandez, Scott Johnston, Andy Jones, Jackson Kernion, Liane Lovitt, Kamal Ndousse, Dario Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish, Chris Olah
---

# In-context Learning and Induction Heads

The article on anthropic.com is a stub pointing at the paper at transformer-circuits.pub. The extraction below is from the full paper.

## Core thesis

The authors argue that **induction heads might constitute the mechanism for the actual majority of all in-context learning in large transformer models**, implementing "fuzzy" or "nearest neighbor" pattern completion where similar tokens to previously seen patterns trigger similar completions.

## Abstract / framing

"Preliminary and indirect evidence" linking induction heads — specialized attention mechanisms previously discovered in smaller models — to general in-context learning across transformer models of all sizes. The work centers on a measurable **phase change** early in training where both induction-head formation and a sharp improvement in in-context learning happen simultaneously, suggesting a causal connection.

## Key definitions

**In-context learning.** Following Kaplan et al.: "decreasing loss at increasing token indices." Operationalized as the loss of the 500th token in the context minus the average loss of the 50th token, averaged over dataset examples.

**Induction head.** An attention head exhibiting two properties on repeated random token sequences:
1. **Prefix matching:** The head attends back to previous tokens that were followed by the current and/or recent tokens.
2. **Copying:** The head's output increases the logit corresponding to the attended-to token.

Equivalently: heads that empirically increase the likelihood of `[B]` given `[A][B] ... [A]` for random token sequences.

## Key mechanism

**Two-head circuit (in small models):** Induction heads operate via a pair of attention heads:
- First head: a **previous-token head** copies information from the prior token into the residual stream.
- Second head: uses that copied information to find tokens that were preceded by the present token, enabling pattern completion via the rule `[A][B] ... [A] → [B]`.

The authors note induction heads "largely decouple A and B." They don't memorize fixed bigram statistics — they can work out of distribution by abstracting local pattern statistics.

## Six lines of evidence

1. **Macroscopic co-occurrence (the phase change).** A dramatic bump in the training loss appears early in training across models of all sizes (≥ 2 layers). During this transition, induction heads form and in-context-learning ability improves sharply, simultaneously.

2. **Macroscopic co-perturbation.** When the transformer architecture is modified to shift when induction heads can form, the improvement in in-context learning moves in "precisely matching way" with the phase change — strong evidence of causal connection.

3. **Direct ablation.** Knocking out induction heads at test time in small models causes in-context learning to "greatly decrease."

4. **Generality of induction-head behaviors.** Three behaviors demonstrate induction heads implement sophisticated tasks beyond literal copying:
   - Literal sequence copying (`[A][B]...[A] → [B]`).
   - Translation (pattern-matching across language pairs).
   - Abstract pattern matching (more general behavioral patterns).

5. **Mechanistic plausibility.** For small models, the two-head circuit naturally implements pattern completion; the authors argue this mechanism plausibly generalizes to more abstract in-context learning at scale.

6. **Continuity from small to large models.** Many behaviors and metrics show smooth continuity from small to large models, making the simplest explanation that mechanisms remain consistent across scales.

## Methods / setup

- **Scope:** Analysis of 34 transformers across training, with more than 50,000 attention-head ablations.
- **Models studied:** Range from small (1–2-layer attention-only) to large state-of-the-art transformers.
- **Key measurements:** per-token loss at different sequence positions; eigenvalue-based detection of induction heads; attention pattern visualization and ablation; tracking the phase change across training.
- **Phase change** is operationalized as a bump in training loss during which the majority of in-context-learning ability is acquired.

## Findings

- Induction heads form during the same narrow window in training as the in-context-learning phase change, across model scales.
- Architectural perturbations that delay or shift induction-head formation shift the phase change correspondingly.
- Ablating induction heads at test time in small models drops in-context-learning performance significantly.
- Induction heads implement more than literal copying — they support translation and abstract pattern completion.
- Behaviors and metrics are continuous from small to large models, suggesting the same mechanism.

## Open questions / limitations

- The authors call their case **circumstantial** and explicitly note that "a large number of subtle confounds or alternative hypotheses are possible."
- The evidence is "only the beginnings of evidence." Claims are stronger for small models than large ones.
- The paper includes a section of unexplained curiosities — findings that don't fit neatly into the framework.

## Named concepts, mechanisms, models

- **Induction heads** — core discovered mechanism.
- **Previous-token head** — the first head in the two-head induction circuit.
- **Phase change** — abrupt early-training transition where in-context learning emerges.
- **In-context learning** — the phenomenon being explained.
- **Per-token loss analysis** — primary measurement methodology.
- **Eigenvalue-based test** — detection method for induction heads (from prior Anthropic interpretability work).
- **Mechanistic interpretability** — the overarching research approach: reverse-engineering the detailed computations of the model.
- **Attention-only models** — simplified transformers used for detailed circuit analysis.
- **Few-shot learning** — related downstream phenomenon in the in-context learning literature.
- **Mesa-optimization, inner alignment** — mentioned as related safety concerns: capabilities can form abruptly during training, and induction-head formation is a small model of such emergence.

## Broader context

The paper frames itself within mechanistic interpretability — reverse-engineering circuits in a neural net rather than only correlating behavior with internals. It connects to safety: "capabilities ... are known to sometimes abruptly form or change as models train," and induction-head formation is offered as a tractable model for understanding sudden emergent behaviors.

## Related prior work (Anthropic)

References the previous mathematical-decomposition framework for transformers ("A Mathematical Framework for Transformer Circuits") as the foundation for this more extensive investigation.
