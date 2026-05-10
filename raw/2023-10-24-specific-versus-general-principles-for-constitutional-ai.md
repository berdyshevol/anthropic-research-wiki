---
url: https://www.anthropic.com/research/specific-versus-general-principles-for-constitutional-ai
title: Specific versus General Principles for Constitutional AI
published: 2023-10-24
fetched: 2026-05-10
category: Alignment
authors: Sandipan Kundu, Yuntao Bai, Saurav Kadavath, Amanda Askell, Andrew Callahan, Anna Chen, Anna Goldie, Avital Balwit, Azalia Mirhoseini, Brayden McLean, Catherine Olsson, Cassie Evraets, Eli Tran-Johnson, Esin Durmus, Ethan Perez, Jackson Kernion, Jamie Kerr, Kamal Ndousse, Karina Nguyen, Nelson Elhage, Newton Cheng, Nicholas Schiefer, Nova DasSarma, Oliver Rausch, Robin Larson, Shannon Yang, Shauna Kravec, Timothy Telleen-Lawton, Thomas I. Liao, Tom Henighan, Tristan Hume, Zac Hatfield-Dodds, Sören Mindermann, Nicholas Joseph, Sam McCandlish, Jared Kaplan
arxiv: https://arxiv.org/abs/2310.13798
---

# Specific versus General Principles for Constitutional AI

Published on Anthropic Research, October 24, 2023. arXiv preprint submitted October 20, 2023 (2310.13798).

## Abstract (verbatim)

> Human feedback can prevent overtly harmful utterances in conversational models, but may not automatically mitigate subtle problematic behaviors such as a stated desire for self-preservation or power. Constitutional AI offers an alternative, replacing human feedback with feedback from AI models conditioned only on a list of written principles. We find this approach effectively prevents the expression of such behaviors. The success of simple principles motivates us to ask: can models learn general ethical behaviors from only a single written principle? To test this, we run experiments using a principle roughly stated as "do what's best for humanity". We find that the largest dialogue models can generalize from this short constitution, resulting in harmless assistants with no stated interest in specific motivations like power. A general principle may thus partially avoid the need for a long list of constitutions targeting potentially harmful behaviors. However, more detailed constitutions still improve fine-grained control over specific types of harms. This suggests both general and specific principles have value for steering AI safely.

## Key claims

- Human feedback (RLHF) successfully blocks overtly harmful utterances but does **not** automatically mitigate **subtle problematic behaviors** such as a model's stated desire for **self-preservation** or **power**.
- Constitutional AI — which replaces human feedback with AI feedback conditioned on a list of **written principles** — is effective at suppressing these subtle behaviors.
- A single, broad principle — "do what's best for humanity" — is sufficient for the **largest dialogue models** to generalize toward harmless behavior, including the absence of stated power-seeking or self-preservation interests.
- More detailed, **specific** constitutions still provide better **fine-grained control** over particular categories of harm.
- The takeaway is hybrid: **both general and specific principles have value** for steering AI safely; general principles reduce reliance on long enumerations, specific ones target named harms.

## Methods / setup

- Replaces the standard RLHF human-preference step with **RLAIF**-style feedback derived from a model conditioned on the written constitution.
- Compares constitutions of varying length and specificity, including:
  - **Specific** constitutions: many enumerated principles, each targeting a particular type of harm.
  - **General** constitution: a single short principle, roughly "do what's best for humanity."
- Evaluates whether the trained model expresses **power-seeking** or **self-preservation** desires when prompted, and measures fine-grained harm control across categories.
- Studies the effect of **model scale** — generalization from a single short principle is observed in the **largest** dialogue models.

## Findings

- Constitutional AI eliminates stated desires for self-preservation and power that RLHF alone leaves untouched.
- Largest dialogue models successfully generalize from the single "do what's best for humanity" principle into broadly harmless behavior.
- Detailed constitutions outperform the single general principle on **fine-grained** harm metrics — they let the trainer dial in behavior on specific harm categories.
- Combining the two — a general principle plus a list of specific ones — appears to be the most promising direction for steering.

## Open questions / limitations

- Whether smaller models can also generalize from a single principle (the finding is scoped to the largest models).
- The exact wording of a general principle ("do what's best for humanity") is a stand-in; the paper does not claim this specific phrase is uniquely correct.
- Constitutional AI prevents the **expression** of self-preservation/power-seeking desires — the paper does not claim it removes underlying tendencies or representations.
- The trade-off between general principles (less brittle, broader coverage) and specific ones (better fine-grained control) is acknowledged but not fully characterized.

## Named concepts and techniques

- **Constitutional AI (CAI)** — training method that replaces human preference feedback with AI feedback conditioned on a written constitution.
- **RLAIF (Reinforcement Learning from AI Feedback)** — implicit framing; preference labels come from a model rather than humans.
- **Written principle / constitution** — the natural-language specification that drives the AI-feedback step.
- **"Do what's best for humanity"** — the single general principle tested as a minimal constitution.
- **Self-preservation / power-seeking** — the subtle problematic behaviors that Constitutional AI is shown to suppress.

## Named entities

- **Anthropic** — publisher and author affiliation.
- **Authors** (lead): Sandipan Kundu, Yuntao Bai, Saurav Kadavath, Amanda Askell, Ethan Perez, Catherine Olsson, Nelson Elhage, Karina Nguyen, Nicholas Schiefer, Nicholas Joseph, Sam McCandlish, Jared Kaplan, and many others.

## Related Anthropic work

- The original **Constitutional AI: Harmlessness from AI Feedback** paper (December 2022).
- Prior work on **RLHF** for helpful and harmless assistants (April 2022).
- Subsequent **Collective Constitutional AI** (October 2023) on sourcing constitutions from public input.
