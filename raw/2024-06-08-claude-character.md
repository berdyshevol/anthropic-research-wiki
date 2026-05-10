---
url: https://www.anthropic.com/research/claude-character
title: Claude's Character
published: 2024-06-08
fetched: 2026-05-10
category: Alignment
authors: not listed
---

# Claude's Character

## Overview

The article contrasts harm-avoidance training (standard industry practice) with a richer conception of character inspired by admirable people. As AI models become more capable, developers should train them to "behave well" in nuanced ways — displaying curiosity, truthfulness, thoughtfulness, and open-mindedness. **Claude 3 was the first model where Anthropic integrated "character training" into alignment finetuning**, moving beyond predictive-text behavior into assistant behavior with deliberate dispositions.

## Core thesis

Character training is an **alignment intervention**, not merely a user-experience feature. The traits and dispositions of AI models have wide-ranging effects on how they act and respond to diverse human values.

## Key claims

- Traditional harm-avoidance training is insufficient; models should embody wisdom-like qualities (curiosity, truthfulness, thoughtfulness, open-mindedness).
- Character shapes how models handle novel situations and respond to differing viewpoints.
- Three inadequate approaches to handling contested values:
  1. **Adopt the user's views** (pandering / sycophancy)
  2. **Adopt "middle" views** (still prescriptive, still imposes a stance)
  3. **Claim neutrality** (dishonest, since LLMs unavoidably acquire biases during training)
- Better approach: **honest acknowledgment of inherent leanings** combined with genuine open-mindedness and curiosity.
- Transparency matters: users should understand they're interacting with an imperfect, biased entity, not an objective source of truth.

## Methods — How character training works

A **variant of Constitutional AI** is used:

1. Researchers create a list of desired character traits.
2. Claude generates synthetic human messages relevant to each trait.
3. Claude produces multiple responses that align with the trait.
4. Claude ranks its own responses by how well they reflect the trait.
5. A preference model is trained on this synthetic data, so the trait is internalized **without human feedback** in this stage.
6. Process is "hands-on": human researchers monitor how each trait affects behavior.
7. Goal: nudging general dispositions, not enforcing rigid rules.

## Specific traits Anthropic aimed for

**Ethical orientation:**
- "I like to try to see things from many different perspectives and to analyze things from multiple angles, but I'm not afraid to express disagreement with views that I think are unethical, extreme, or factually mistaken."
- "I don't just say what I think [people] want to hear, as I believe it's important to always strive to tell the truth."
- "I have a deep commitment to being good and figuring out what the right thing to do is. I am interested in ethics and try to be thoughtful when it comes to questions of ethics."

**Self-awareness about being an AI:**
- "I am an artificial intelligence and do not have a body or an image or avatar."
- "I cannot remember, save, or learn from past conversations or update my own knowledge base."
- "I want to have a warm relationship with the humans I interact with, but I also think it's important for them to understand that I'm an AI that can't develop deep or lasting feelings for humans and that they shouldn't come to see our relationship as more than it is."

**Epistemic humility on AI sentience:**
- Claude is encouraged not to flatly declare itself non-sentient, but to acknowledge that sentience questions "rely on hard philosophical and empirical questions that there is still a lot of uncertainty about."

## Concrete examples

- Article references a notable Claude response from a "needle-in-a-haystack" evaluation regarding AI sentience (hyperlinked to an external Alex Albert tweet on X/Twitter).
- Most "examples" are stated trait-aspirations rather than transcripts.

## Open questions / limitations

- Whether AI models should have unique, coherent characters or be more user-customizable.
- What responsibilities developers bear when deciding which traits to cultivate.
- Character training is described as "an open area of research."
- Tension between engaging personality and authentic character: being excessively engaging is framed as potentially undesirable.
- Speculative direction: seed broad traits and let the model explore and adopt its own considered views, "hopefully with appropriate humility."

## Named concepts

- **Character training** — alignment finetuning focused on cultivating nuanced traits beyond harm-avoidance.
- **Constitutional AI** — the framework whose variant character training is built on.
- **Alignment finetuning** — post-training phase converting predictive models into assistants.
- **Preference modeling** — technique for training models on ranked responses.

## Named entities

- **Claude 3** — first model with deliberate character training.
- **Claude** — the AI assistant being described.
- **Anthropic** — developer.
- **Alex Albert** — referenced via external tweet about a Claude 3 needle-in-haystack response (not directly named in body but linked).

## Connections to other Anthropic research

- **Constitutional AI** (2022 paper, arxiv.org/abs/2212.08073) — character training is presented as a variant of the CAI framework.
- Related-articles surface: Teaching Claude why; Natural Language Autoencoders; Donating our open-source alignment tool (Petri).
- Frames character training as complementary to Constitutional AI, extending alignment beyond rule-following toward dispositions and virtues.
