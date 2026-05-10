---
url: https://www.anthropic.com/research/studying-large-language-model-generalization-with-influence-functions
title: Studying Large Language Model Generalization with Influence Functions
published: 2023-08-08
fetched: 2026-05-10
category: Alignment
authors: not listed on the article page (companion arXiv preprint 2308.03296)
---

# Studying Large Language Model Generalization with Influence Functions

Anthropic, 2023-08-08. arXiv companion: https://arxiv.org/abs/2308.03296.
The research-page entry on anthropic.com/research is a short pointer to the
arXiv paper rather than a full blog post; the same date hosts a sibling blog
post "Tracing Model Outputs to the Training Data"
(https://www.anthropic.com/research/influence-functions) which presents the
findings narratively. This page is the technical/paper anchor.

## Core question

Which training examples most contribute to a given model behavior? The paper
addresses this by applying **influence functions** — a technique that
estimates "how would the model's parameters change if a given sequence were
added to the training set?" — to large language models. Prior work was
limited by the computational cost of influence-function estimation; the
paper's contribution is to overcome that scalability barrier and report
qualitative findings about generalization that the technique reveals.

## Method — scaling influence functions to LLMs

- **EK-FAC approximation.** The paper uses the **Eigenvalue-corrected
  Kronecker-Factored Approximate Curvature (EK-FAC)** approximation to scale
  influence functions to LLMs with **up to 52 billion parameters**.
- **IHVP speedup.** EK-FAC achieves accuracy comparable to traditional
  influence-function estimators while making the **inverse-Hessian-vector
  product (IHVP)** computation orders of magnitude faster — IHVP being one
  of the two prior dominant computational bottlenecks.
- **TF-IDF filtering.** A pre-filtering step that uses TF-IDF to reduce the
  candidate set of training sequences considered for full influence
  computation, cutting cost.
- **Query batching.** Batching of gradient computations across queries to
  amortize cost.

Together these allow the influence-function machinery to be applied to a
modern transformer LM rather than only to small models or convex
surrogates.

## Investigation areas / findings

The paper applies the scaled influence-function pipeline to study a number
of generalization patterns:

- **Sparsity of influence patterns.** Influence is neither concentrated in a
  handful of training examples nor uniform — it follows a heavy-tailed
  (power-law-like) distribution.
- **Increasing abstraction with scale.** As models get larger, influential
  training sequences shift from sharing surface-level token overlap with the
  query to sharing conceptual content. (The companion blog post's load-bearing
  example is a shutdown-refusal prompt: at 810M parameters, influential text
  is other "continue existing" surface text; at 52B, influential text is
  about AI survival instinct and AI emotions.)
- **Math and programming abilities.** Influence-function analysis surfaces
  the kinds of training sequences that shape mathematical and programmatic
  outputs, and the same surface→concept shift with scale appears.
- **Cross-lingual generalization.** Influence of English-language training
  sequences on translated queries (Korean, Turkish, etc.) strengthens
  substantially as model scale increases — i.e., larger models share more
  representational structure across languages.
- **Role-playing behavior.** Influence-function analysis is applied to
  role-playing outputs as one of the studied behavior categories.

## Surprising limitation

**Influences decay to near-zero when the order of key phrases is flipped.**
That is: a training example shapes a query if its key phrases appear in the
same order as in the query, but reversing the order of those phrases
sharply reduces measured influence. This is reported in the paper as a
surprising and arguably non-robust property of the generalization picture
the influence-function machinery reveals.

## Bottom line (paper's framing)

Influence functions, once made tractable on LLM-scale models via EK-FAC,
provide a powerful new tool for studying the **generalization properties**
of large language models — moving training-data attribution from a
theoretical primitive to an empirically usable instrument at frontier scale
(as of 2023).

## Companion / related

- Sibling blog post (same date, narrative companion):
  https://www.anthropic.com/research/influence-functions
  ("Tracing Model Outputs to the Training Data")
- arXiv preprint: https://arxiv.org/abs/2308.03296

## Authors

Not listed on the anthropic.com research page used as the ingestion source.
The arXiv preprint lists the canonical author set; the wiki source-page
records "not listed on the article page" per the companion-blog convention.
