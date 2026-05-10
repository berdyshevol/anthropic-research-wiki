---
url: https://www.anthropic.com/research/transformer-circuits
title: Reflections on Qualitative Research
published: 2024-03-08
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah, Adam Jermyn
---

# Reflections on Qualitative Research

**Note:** The Anthropic /research/ page is a stub that points at the full essay on
Transformer Circuits Thread (https://transformer-circuits.pub/2024/qualitative-essay/index.html).
Content below is extracted from both pages via WebFetch on 2026-05-10. Direct quotes are
preserved verbatim; paraphrased themes are explicitly marked.

## Authors

- Chris Olah
- Adam Jermyn

## Stated purpose (verbatim)

> "This note offers some opinionated thoughts on why interpretability research may have
> qualitative aspects be more central than we're used to in other fields. It also aims to
> describe some heuristics for research taste in qualitative work."

## Direct quotes from the essay

On scientific maturity and the qualitative-to-quantitative arc:

> "Early scientific fields are often quite qualitative and become more quantitative as they
> mature. For example, discovering cells is a qualitative result, which can then mature
> (over many decades) into quantitative tools like counting white blood cells in cancer
> research."

On interpretability's current state:

> "But interpretability is not a mature field. It doesn't have an established paradigm.
> Even the most basic abstractions (does it make sense to think of a model in terms of
> 'features'?) are up for debate."

On the risk of importing instincts from mature fields:

> "There's a risk that our training from mature fields may give us the wrong instincts if
> we translate them into such an early, messy, unestablished science. In particular, we
> should expect to need to be guided a lot more by qualitative results."

On the status of qualitative results:

> "qualitative results should genuinely be seen as first class citizens, and something we
> want to keep returning to as a touchstone to avoid becoming lost or fooling ourselves."

On the relationship to quantitative work:

> "To be clear, this isn't saying we should not do quantitative research when appropriate!
> And in fact, often these can be synergistic, with qualitative research helping us be
> confident we're using the right quantitative tools. (The line between them can also be
> blurry!)"

## Confirmed section header

- "Summary Statistics and Their Dangers" — uses Anscombe's Quartet to illustrate that
  several radically different datasets can share the same mean, standard deviation, and
  correlation, which is why qualitative examination cannot be replaced by summary
  statistics.

## Themes (paraphrased — not direct quotes)

- The cells/microscopy analogy: qualitative discoveries (e.g. seeing cells) precede
  quantitative tooling (e.g. cell counts) by decades, and this is the normal arc.
- "Research taste" in qualitative work is presented as something the essay tries to
  articulate heuristics for, rather than treating it as ineffable.
- Qualitative and quantitative work are framed as synergistic, not opposed; qualitative
  inspection helps confirm that the right quantitative tools are being used.

## Named concepts and entities mentioned

- **Concepts:** research taste; qualitative research; "features" (as a contested
  abstraction for thinking about models); summary statistics; Anscombe's Quartet.
- **Entities:** Chris Olah; Adam Jermyn; Transformer Circuits Thread (publication venue).

## Limitations / not in this clip

The full essay text was not fully retrievable via WebFetch — only the introduction,
the Anscombe's Quartet section, and the closing framing came back as direct quotes.
Section headers beyond "Summary Statistics and Their Dangers" and specific examples
(Darwin, Mendel, Bohr, etc.) reported by one fetch pass could not be confirmed against
the source and are NOT included as claims in this clip.

## Connections (for the agent to wire up)

- Anchors a methodological stance for the broader Anthropic interpretability program
  (circuits work, SAE/features research, mechanistic interpretability).
- "Features as a contested abstraction" connects to the Mapping the Mind / Toward
  Monosemanticity / circuits-updates lineage where features are the central unit.
- Sets the epistemic norms invoked implicitly by later qualitative-heavy interpretability
  artifacts in the wiki (Circuits Updates April/June/July/Aug/Sept 2024, Mapping the Mind
  of a Large Language Model).
