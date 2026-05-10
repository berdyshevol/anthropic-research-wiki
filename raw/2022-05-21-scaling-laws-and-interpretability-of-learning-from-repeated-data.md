---
url: https://www.anthropic.com/research/scaling-laws-and-interpretability-of-learning-from-repeated-data
title: Scaling Laws and Interpretability of Learning from Repeated Data
published: 2022-05-21
fetched: 2026-05-10
category: Interpretability
authors: Danny Hernandez, Tom Brown, Tom Conerly, Nova DasSarma, Dawn Drain, Sheer El-Showk, Nelson Elhage, Zac Hatfield-Dodds, Tom Henighan, Tristan Hume, Scott Johnston, Ben Mann, Chris Olah, Catherine Olsson, Dario Amodei, Nicholas Joseph, Jared Kaplan, Sam McCandlish
---

# Scaling Laws and Interpretability of Learning from Repeated Data

**Paper link (arXiv):** https://arxiv.org/abs/2205.10487

## Abstract

Anthropic researchers examine how repeated training data affects large language models. They trained model families where most data was unique but small, controlled fractions were repeated multiple times at varying frequencies. They discovered a "strong double descent phenomenon" in which repeated data causes test loss to increase during training before potentially recovering — and where, surprisingly, repeating *a small fraction* of the dataset many times is far more damaging than expected.

## Key claims / findings

- **Striking magnitude of harm:** Repeating just 0.1% of training data 100 times was enough to degrade the performance of an 800M-parameter model down to roughly that of a 400M-parameter model, despite the other 90% of tokens remaining unique.
- **Predictable danger zone:** There is a predictable range of repetition frequency that causes severe performance degradation — the harm is not monotone in repetition rate but has a worst-case middle regime.
- **Double descent:** The team observe a "strong double descent phenomenon" — test loss increases before potentially recovering as training proceeds, with repeated data driving the effect.
- **Memorization vs. generalization tradeoff:** The proposed mechanism is that "data can be memorized and doing so consumes a large fraction of the model's capacity," reducing capacity left for generalization. Repetition shifts the balance from generalization toward memorization.
- **Mechanistic interpretability evidence:** Repetition "disproportionately damages copying and internal structures associated with generalization, such as induction heads." This connects the scaling-law-level observation to a circuit-level story about which model components degrade.

## Methods / setup

- Trained families of language models in which the majority of the training data was unique while a controlled fraction was repeated at chosen frequencies.
- Studied performance as a joint function of model size, fraction-repeated, and repetition count.
- Used mechanistic interpretability techniques to inspect *which internal structures* in the model degrade under repetition — specifically, copying-related mechanisms and induction heads.

## Open questions / limitations

- The paper hypothesizes (but does not prove decisively) that capacity consumption by memorization is the proximate cause of the scaling degradation.
- The exact width and location of the "danger zone" of repetition frequency is shown empirically for these model families; how it shifts at much larger scales is left open.
- It is unclear from this work how dataset deduplication strategies at frontier-model scale should be tuned given the result, beyond the qualitative directive that even small amounts of repeated data can be costly.

## Named concepts, entities, and components

- **Double descent** (in the context of repeated training data).
- **Induction heads** — attention-head circuits associated with in-context copying and generalization.
- **Copying mechanisms** in transformers.
- **Memorization vs. generalization** tradeoff in language models.
- **Scaling laws** for language model loss.
- **Mechanistic interpretability** as a tool for diagnosing why scaling laws bend.

## Authors

Danny Hernandez, Tom Brown, Tom Conerly, Nova DasSarma, Dawn Drain, Sheer El-Showk, Nelson Elhage, Zac Hatfield-Dodds, Tom Henighan, Tristan Hume, Scott Johnston, Ben Mann, Chris Olah, Catherine Olsson, Dario Amodei, Nicholas Joseph, Jared Kaplan, Sam McCandlish.
