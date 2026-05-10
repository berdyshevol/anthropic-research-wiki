---
type: concept
title: Self-evaluation
slug: self-evaluation
created: 2026-05-10
updated: 2026-05-10
sources: [language-models-mostly-know-what-they-know]
tags: [alignment, honesty, calibration]
---

# Self-evaluation

A language model's ability to assess the validity of its own claims and predict which questions it can answer correctly. Operationalized in [Language Models (Mostly) Know What They Know](../sources/language-models-mostly-know-what-they-know.md) (2022-07-11) via two primitives:

- **P(True)** — the model's probability that a proposed answer is correct, evaluated after the answer has been generated.
- **P(IK)** — "probability that I know the answer" — the model's probability that it would be able to answer, predicted *without* reference to a specific candidate answer.

## What we know

- **Calibration scales with model size** on diverse multiple-choice and true/false questions, when questions are properly formatted ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).
- **P(True) shows encouraging performance and calibration** across multiple task types ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).
- **P(IK) generalizes only partially** across tasks — models can be trained to predict their own knowledge, but cross-task generalization is incomplete ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).
- **P(IK) is appropriately responsive to relevant context** — provision of source materials and hints raises P(IK) ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).
- **Multi-sample inspection improves self-evaluation** — reviewing several candidate completions before validating outperforms single-pass validation ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).
- Framed as **groundwork for training more honest models** and for investigating how honesty generalizes under training objectives other than imitation of human writing ([language-models-mostly-know-what-they-know](../sources/language-models-mostly-know-what-they-know.md)).

## Distinction from related concepts

- **Self-evaluation** asks whether the model knows the probability its own answer is correct. **[Chain-of-thought faithfulness](chain-of-thought-faithfulness.md)** asks whether the *stated reasoning* a model produces faithfully reflects its actual decision process. Both are facets of honest reporting of internal state, but they measure different surfaces — answer-confidence vs. reasoning-trace fidelity.
- **Self-evaluation** is the model's *predicted* probability of being correct on a task; **[introspection](introspection.md)** is the broader question of whether the model can accurately report on its own internal states.

## Sources

- [Language Models (Mostly) Know What They Know](../sources/language-models-mostly-know-what-they-know.md) (2022-07-11, Alignment) — founding source; introduces P(True), P(IK), and the multi-sample-inspection improvement.

## Related

- [Chain-of-thought faithfulness](chain-of-thought-faithfulness.md) — sibling honest-reporting-of-internal-state property, measured on the reasoning-trace side.
- [Introspection](introspection.md) — broader umbrella of honest internal-state reporting.
- [Alignment audits](alignment-audits.md) — uses self-report alongside other instruments.
