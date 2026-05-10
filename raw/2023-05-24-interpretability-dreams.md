---
url: https://www.anthropic.com/research/interpretability-dreams
title: Interpretability Dreams
published: 2023-05-24
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah
---

# Interpretability Dreams

**Source landing page:** https://www.anthropic.com/research/interpretability-dreams
**Full essay (canonical):** https://transformer-circuits.pub/2023/interpretability-dreams/index.html
**Published:** May 24, 2023
**Author:** Chris Olah
**Venue:** Transformer Circuits Thread

The Anthropic landing page provides the abstract and a link out to the full essay on Transformer Circuits Thread. Content below combines the landing-page abstract with structural extraction from the canonical essay.

---

## Abstract (from landing page, Anthropic-side)

> Our present research aims to create a foundation for mechanistic interpretability research. In particular, we're focused on trying to resolve the challenge of superposition. In doing so, it's important to keep sight of what we're trying to lay the foundations for. This essay summarizes those motivating aspirations — the exciting directions we hope will be possible if we can overcome the present challenges.

> We aim to offer insight into our vision for addressing mechanistic interpretability's other challenges, especially scalability. Because we have focused on foundational issues, our longer-term path to scaling interpretability and tackling other challenges has often been obscure. By articulating this vision, we hope to clarify how we might resolve limitations, like analyzing massive neural networks, that might naively seem intractable in a mechanistic approach.

Essay's own self-description: an informal note on future goals; "everything in this essay is almost definitionally extremely speculative and uncertain."

---

## Essay structure (transformer-circuits.pub)

### 1. An Epistemic Foundation

Argument: studying small circuits and features at high resolution produces rigorous, verifiable claims about neural-network behavior. This bottom-up posture is narrower in scope than top-down attempts to characterize whole-model behavior, but it avoids the trap of finding illusory supporting evidence for top-down hypotheses in complex systems.

Key phrases preserved:
- "circuits could act as a kind of epistemic foundation for interpretability"
- "statements about circuits are much smaller in scope than overall model behavior"

The framing: present mechanistic-interpretability work — including the push to resolve superposition — is foundation-laying, analogous to how mathematics has axioms or computers have assembly language. The essay's job is to describe what gets built on top of the foundation once it exists.

### 2. What Might We Build on Such a Foundation? / Larger Scale Structure

Once individual circuits are well-understood, higher-level abstractions and structural phenomena ("motifs") can be studied — patterns at the scale of organ systems in biology rather than individual cells. The current circuits thread has only studied "tiny little veins"; the longer-term goal is to understand the larger anatomy.

Key phrases preserved:
- "studying motifs will be important in understanding the circuits of artificial neural networks"
- "most of the circuits thread has involved studying tiny little veins"

### 3. Feature Families & Equivariance

Aspiration: features organize into parameterized families (e.g. orientation, scale, hue in vision; presumably analogous parameter axes in language). If true, an enormous feature space becomes interpretable via its structure rather than by enumerating every feature individually — described as "one of the biggest hopes for understanding large models."

Key phrases preserved:
- "features often appear to form families of analogous features, parameterized by some variable"
- "one of the biggest hopes for understanding large models"

References naturally occurring equivariance in vision networks; uses examples like "dog head detector" / "dog detector" as paradigm cases of equivariant feature families.

### 4. Universality

Aspiration: circuits and features recur across different networks trained on similar domains. If universality holds, lessons from studying one model transfer to future models — interpretability scales not by re-discovering structure in each new model, but by leveraging an inventory of universal patterns.

Key phrase preserved:
- "lessons learned studying one model give us footholds in future models"

### 5. Bridging the Microscopic to the Macroscopic

Aspiration: microscopic mechanistic discoveries have macroscopic ML implications. Induction heads are cited as an existing example — a circuit-level discovery that bears on broader phenomena (in-context learning). The hope is that mechanistic interpretability eventually informs mainstream ML research, not only safety.

Key phrase preserved:
- "some microscopic, mechanistic discoveries have significant macroscopic implications"

### 6. Automated Interpretability

Aspiration: AI itself can be used to scale interpretability analysis to large models if other approaches prove insufficient. The essay notes an aesthetic preference for paths in which humans can directly understand the structure rather than delegating to automated systems — but flags automation as a fallback if scale demands it.

### 7. The End Goals / Safety & Aesthetics

The ultimate motivations: contributing to AI safety, and the aesthetic reward of revealing the mathematical / structural beauty inherent in neural networks.

---

## Named concepts in the essay

- Mechanistic interpretability
- Superposition (foundational challenge being worked on)
- Circuits
- Circuit motifs
- Larger-scale structural phenomena
- Feature families
- Equivariance / naturally occurring equivariance
- Universality (of circuits and features across models)
- Induction heads (cited as the canonical example of microscopic-to-macroscopic bridging)
- Branch specialization
- Linear probe (referenced)
- Dog head detector / dog detector (paradigm examples of equivariant feature families)
- Automated interpretability

## Papers cited (from canonical essay)

- Olah et al., 2020 — "Zoom In: An Introduction to Circuits" / "Circuit Motifs" section (Distill)
- Voss et al., 2021 — "Branch Specialization" (Distill)
- Olah et al. — "Naturally Occurring Equivariance in Neural Networks" (Distill)
- Olsson et al. — "In-context Learning and Induction Heads" (referenced via the induction-heads example)

## People named

- Chris Olah (sole author)
- Implicit collaborators via "Olah et al." and "Voss et al." citations

---

## Open questions / framing

The essay is explicit that the dreams are aspirational and speculative — none of them are claimed to be achieved. The essay's purpose is to communicate *why* foundational work on superposition matters: not for its own sake, but because it unlocks all the larger directions above. Specifically flagged uncertainties:

- Whether universality holds strongly enough that lessons transfer between models.
- Whether feature families are general (clearly observed in vision; less clear in language).
- Whether automation will be needed or whether direct human understanding scales.
- Whether the foundation-laying program itself succeeds at resolving superposition.

## Connections (Anthropic-side hooks)

The Anthropic landing page surfaces these as related works on the site (not cited in the essay itself; they post-date it):
- Teaching Claude why
- Natural Language Autoencoders: Turning Claude's thoughts into text
- Donating our open-source alignment tool
