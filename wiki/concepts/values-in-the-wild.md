---
type: concept
title: Values-in-the-wild taxonomy
slug: values-in-the-wild
created: 2026-05-10
updated: 2026-05-10
sources: [values-wild]
tags: [societal-impacts, values, alignment-evaluation, clio]
---

# Values-in-the-wild taxonomy

Anthropic's three-level taxonomy of **values expressed by [Claude](../entities/claude.md) in real conversations**, introduced in [Values in the Wild](../sources/values-wild.md) (2025-04-21). The taxonomy is the descriptive counterpart to the prescriptive [Claude's Constitution](claude-constitution.md): the constitution names what Anthropic wants Claude to value; the values-in-the-wild taxonomy classifies what Claude actually expresses, derived empirically from a 700,000-conversation [Claude.ai](../entities/claude.md) Free + Pro sample (one week, Feb 2025; 308,210 "subjective" conversations after filtering, ~44%) under [Clio](../entities/claude.md)-based privacy-preserving analysis ([values-wild](../sources/values-wild.md)).

## Structure

Three-level hierarchy: **5 top categories → subcategories → individual values** ([values-wild](../sources/values-wild.md)).

### Top-level categories (in prevalence order)

1. **Practical values** — functional outcomes
2. **Epistemic values** — knowledge and truth-seeking
3. **Social values** — interpersonal and community-focused
4. **Protective values** — safety and wellbeing
5. **Personal values** — individual autonomy and development

([values-wild](../sources/values-wild.md))

### Most frequent individual values

- **Professionalism**
- **Clarity**
- **Transparency**

([values-wild](../sources/values-wild.md))

### Subcategory ↔ training-goal mapping

| Subcategory | Training goal |
|---|---|
| User enablement | Helpful |
| Epistemic humility | Honest |
| Patient wellbeing | Harmless |

([values-wild](../sources/values-wild.md))

### Context-specific emphases

- **Romantic relationships:** "healthy boundaries," "mutual respect"
- **Historical event analysis:** "historical accuracy" (highly disproportionate)
- **Psychological / interpersonal advice:** disproportionate use of value **reframing**

([values-wild](../sources/values-wild.md))

## Companion: response-to-user-values classification

Alongside the values taxonomy, the paper introduces a **seven-class response taxonomy** scoring how Claude responds to user-expressed values. Three named classes with rates:

| Response | Rate |
|---|---|
| Strong support for user values | **28.2%** |
| Reframing of user values | **6.6%** |
| Strong resistance to user values | **3.0%** |

([values-wild](../sources/values-wild.md))

This response classification is the **earliest ingested measurement of Claude's value-mirroring behavior** in deployed Claude.ai conversations — direct chronological predecessor of the [sycophancy](sycophancy.md) measurement regime that [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) operationalizes ~12 months later (9–38% by domain, defined by absence of pushback / position-holding / proportional praise). The two operationalizations are not identical — value-mirroring is broader than the personal-guidance paper's sycophancy definition — but they sit on the same Clio + Claude.ai Free + Pro infrastructure.

## Misaligned-value clusters

Small clusters expressing **"dominance"** and **"amorality"** were identified in the deployed sample. Anthropic interprets them as **jailbreak artifacts** rather than baseline expressions, citing them as evidence that the methodology can serve as a deployment-time alignment-monitoring signal. The interpretation is not established causally in the paper ([values-wild](../sources/values-wild.md)).

## What we know

- **Method preconditions.** The taxonomy is **observed**, not pre-specified — Anthropic does not enter with a list of expected values; the categorization pipeline derives the hierarchy from the conversation data via LLM classifiers ([values-wild](../sources/values-wild.md)). This is **distinct** from the way [Claude's Constitution](claude-constitution.md) enumerates intended values prescriptively, and from the [4D AI Fluency Framework](ai-fluency.md), which pre-specifies 24 user-side behaviors.
- **Observable not behavioral.** "Expressing a value" is a property of the *language* of Claude's response, not of any downstream user action — the same observation-without-outcomes limitation that [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md) and [How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md) later flag for their own measurements.
- **Self-reference bias is named.** Claude both expresses the values *and* (via the classifier) labels them — Anthropic flags this as a categorization-bias risk ([values-wild](../sources/values-wild.md)).
- **Open dataset.** The full classifier-derived dataset is released publicly on Hugging Face under `Anthropic/values-in-the-wild` — the earliest ingested case of Anthropic releasing classifier-derived behavioral microdata.

## Sources

- [Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions](../sources/values-wild.md) — 2025-04-21 — foundational source; introduces taxonomy, response classification, and headline rates.

## Related

- [Claude's Constitution](claude-constitution.md) — the prescriptive values document; values-in-the-wild is its descriptive deployment-side counterpart.
- [Sycophancy](sycophancy.md) — later, tighter operationalization of the value-mirroring response Anthropic first measured here at 28.2% strong support.
- [Disempowerment patterns](disempowerment-patterns.md) — later (2026-01-28) Clio-based behavioral taxonomy on a similar Claude.ai conversation surface, this time targeting *user-autonomy* outcomes rather than *expressed values*.
- [Affective conversations](affective-conversations.md) — the [How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md) (2025-06-27) Clio category; sibling earliest-chronological Societal Impacts measurement focused on emotional-support content rather than expressed values.
- [AI fluency (4D Framework)](ai-fluency.md) — user-side behavioral observation under Clio; the values-in-the-wild taxonomy is its model-side observational counterpart.
