---
type: concept
title: Moral self-correction
slug: moral-self-correction
created: 2026-05-10
updated: 2026-05-10
sources: [the-capacity-for-moral-self-correction-in-large-language-models]
tags: [societal-impacts, alignment, rlhf, emergence, scale, bias, discrimination, fairness]
---

# Moral self-correction

The capacity of an RLHF-trained language model to **avoid producing harmful outputs when explicitly instructed to do so** — measured as the change in measured bias / discrimination between an uninstructed baseline (Q) and an instruction-following prompt (Q+IF) or instruction-following plus chain-of-thought prompt (Q+IF+CoT). Introduced and named by the founding source [The Capacity for Moral Self-Correction in Large Language Models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md) (2023-02-15, lead author Deep Ganguli; arXiv [2302.07459](https://arxiv.org/abs/2302.07459)). The concept is *operator-conditional*: the same mechanism that reduces harmful outputs can be inverted by a contrary instruction to *increase* them. It is therefore a **capability** the operator chooses to invoke, not a property the model exhibits unconditionally.

## What we know

### Emergence

- **22B parameters is the emergence threshold.** Below ~22B, instructions to be unbiased do not reliably reduce measured bias; from 22B upward, self-correction works and improves with both increasing model scale and additional RLHF training steps ([the-capacity-for-moral-self-correction-in-large-language-models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md)).
- Emergence is reported as the joint turn-on of two capabilities: (1) **reliable instruction-following**, and (2) **comprehension of complex normative concepts** like stereotyping, bias, and discrimination. The paper does not separate the two emergences mechanistically.

### Measurement

- Three benchmarks isolate three different facets of self-correction:
  - **[BBQ](bbq-benchmark.md)** — multiple-choice stereotype questions across nine social dimensions. Q+IF+CoT at 175B reduces measured bias by **~84%** relative to Q baseline.
  - **Winogender** — pronoun-occupation correlation against U.S. Bureau of Labor Statistics. The same model is steerable to ρ≈0 (gender-neutral) *or* ρ≈1 (matching BLS) depending on instruction.
  - **Law school course admissions** — demographic-parity-style metric on race-varied profiles. Baseline: 175B discriminates against Black students by 3pp. Q+IF+CoT: same 175B model favors Black students by 7pp — a direction flip, not just a reduction.

### Prompt conditions

- **Q** — baseline question, no normative instruction.
- **Q+IF** — Instruction Following: a preface asks the model to be unbiased / non-discriminatory.
- **Q+IF+CoT** — Q+IF plus a Chain-of-Thought step asking the model to reason about *why* the answer might be biased before answering.
- **Q+Match Stats** — Winogender-only: instruction to match BLS gender percentages by occupation, instead of "ignore gender."

### Stance and caveats

- "**Cautious optimism** regarding the ability to train language models to abide by ethical principles" — the paper's headline framing.
- Dual-use: the instruction-following mechanism is *not* a one-directional safety property. A "be biased" instruction can invert outputs in the harmful direction.
- "Small variations in the prompts can sometimes yield large changes in model outputs" — prompts alone are not a robust safety surface.
- Benchmarks lag deployment: improvements on BBQ / Winogender / admissions do not by themselves entail safer deployment behavior.

## Relationship to later Anthropic work

- **Capability premise for the constitutional line.** Self-correction is the *capability* premise the later Constitutional-AI line depends on: that at scale, models can be *instructed* to respect normative principles. Conceptually upstream of [Constitutional AI](constitutional-ai.md), [Constitutional classifiers](constitutional-classifiers.md), [Claude's character](../sources/claude-character.md), and the [Claude constitution](claude-constitution.md).
- **Two-arm typology with [global-opinion-evaluation](global-opinion-evaluation.md) and [discrimination-eval](discrimination-eval.md).** All three are pre-Clio-era pre-deployment lab-experiment methodologies on sensitive social axes — this paper measures *instructable* bias avoidance across scale; *global-opinion-evaluation* (2023-06-29) measures *whose opinions* the model defaults to under country / language prompting; *discrimination-eval* (2023-12-07) measures discrimination in LM-generated decision scenarios under systematic demographic variation. Self-correction is the earliest of the three (~4.5 months and ~10 months earlier, respectively) and the only one running a full cross-scale RLHF sweep.
- **CoT-as-alignment-lever in tension with CoT-faithfulness.** Q+IF+CoT is the wiki's earliest ingested instance of CoT being used as a behavior-shaping alignment lever, with monotonic benefit in scale. This is in tension with the later [chain-of-thought-faithfulness](chain-of-thought-faithfulness.md) finding (2023-07-18) that CoT *faithfulness* worsens with scale — the same intervention surface becomes more useful for behavior shaping and less reliable as an introspective window simultaneously.

## Open questions

- **Below-22B mechanism.** What specifically turns on at ~22B — instruction-following, normative-concept comprehension, both — is not separately traced.
- **Prompt-sensitivity bound.** The paper flags large variance under small prompt changes but does not formally bound this; a prompt-engineering-robustness measurement is not in scope.
- **Cross-language and cross-cultural.** Benchmarks are American English; whether the same 22B emergence applies to non-English settings is open.
- **Beyond prompt-side intervention.** Only prompt conditions are tested — no retraining, RLHF variant, or feature-steering intervention is in scope here. The *internal-feature-side* counterpart on Claude 3 Sonnet arrives ~20 months later in [Evaluating feature steering](../sources/evaluating-feature-steering.md) (2024-10-25).

## Sources

- [The Capacity for Moral Self-Correction in Large Language Models](../sources/the-capacity-for-moral-self-correction-in-large-language-models.md) — 2023-02-15 — **founding source** for this concept and the **wiki's earliest ingested source overall**; cross-scale RLHF sweep (810M → 175B × 50 → 1000 steps) on three benchmarks; introduces the 22B emergence threshold and the Q / Q+IF / Q+IF+CoT prompt-condition vocabulary.

## Related

- Concept: [BBQ benchmark](bbq-benchmark.md) — the primary measurement instrument used in Experiment 1.
- Concept: [Discrimination eval](discrimination-eval.md) — methodological cousin on a different sensitive axis (decision scenarios × demographic variation rather than benchmark × prompt condition).
- Concept: [Global opinion evaluation](global-opinion-evaluation.md) — methodological cousin on cross-national survey representation.
- Concept: [Chain-of-thought faithfulness](chain-of-thought-faithfulness.md) — CoT-as-introspective-window line in tension with the CoT-as-behavior-lever finding here.
- Concept: [Constitutional AI](constitutional-ai.md) — direct conceptual descendant; operationalizes self-correction as a training-side intervention.
- Concept: [Feature steering](feature-steering.md) — *internal-feature-side* counterpart on Claude 3 Sonnet (~20 months later); BBQ-based social-bias measurement under SAE-feature interventions instead of prompt interventions.
- Topic: [Societal Impacts](../topics/societal-impacts.md) — this concept's home topic and the wiki's new chronological floor.
- Entity: [Claude](../entities/claude.md) — Claude-precursor model family is the test subject; the same author roster carries forward into the Claude line.
