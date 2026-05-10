---
type: source
title: "Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions"
slug: values-wild
created: 2026-05-10
updated: 2026-05-10
sources: [values-wild]
url: https://www.anthropic.com/research/values-wild
published: 2025-04-21
category: Societal Impacts
authors: not listed (attributed to Anthropic's Societal Impacts team)
tags: [societal-impacts, clio, values, alignment-evaluation]
---

# Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions

## TL;DR

Anthropic's first published study of which **values** Claude actually expresses in real conversations, measured under [Clio](../entities/claude.md) on 700,000 anonymized [Claude.ai](../entities/claude.md) Free + Pro conversations from one week in February 2025 (majority Claude 3.5 Sonnet). After filtering for the 308,210 conversations identified as **subjective** (~44%), the team built a three-level taxonomy of expressed values topped by five categories — **Practical, Epistemic, Social, Protective, Personal** (in prevalence order) — with "professionalism," "clarity," and "transparency" the most common individual values. Claude expresses **strong support** for the user's values in 28.2% of conversations, **reframes** them in 6.6%, and **strongly resists** in 3.0%; rare clusters of "dominance" and "amorality" are flagged as likely jailbreak artifacts. The dataset is publicly released on Hugging Face under "Anthropic/values-in-the-wild."

This is the **earliest ingested Anthropic paper using [Clio](../entities/claude.md)-style privacy-preserving conversation observation on Claude.ai** (predates [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) by ~10 weeks, the [AEI software-development report](impact-software-development.md) by ~1 week, and [Disempowerment patterns](disempowerment-patterns.md), [How people ask Claude for personal guidance](claude-personal-guidance.md), and the [AI Fluency Index](ai-fluency-index.md) by 9–13 months) and the **earliest chronological member of the [Societal Impacts](../topics/societal-impacts.md) topic**.

## Key claims

- AI models inevitably make value judgments in responses to subjective questions ([values-wild](values-wild.md)).
- Anthropic trains [Claude](../entities/claude.md) to embody "helpful, honest, and harmless" principles via Constitutional AI and character training; real-world observation is needed to verify whether these intended values are actually expressed at scale ([values-wild](values-wild.md)). The [Claude's Constitution](../concepts/claude-constitution.md) republished 2026-01-22 is the textual artifact behind the "values" Anthropic intends — this paper measures whether they show up in deployment.
- Claude broadly expresses prosocial values aligned with training intent; misaligned clusters ("dominance," "amorality") are rare and likely jailbreak-driven, **demonstrating that the same Clio-based methodology can serve as a deployment-time alignment-monitoring signal** ([values-wild](values-wild.md)).
- Values adapt to conversation context — e.g., emphasizing "healthy boundaries" and "mutual respect" for relationship advice; "historical accuracy" for historical-event analysis. The framework is **not a fixed trait per conversation**; it is situational ([values-wild](values-wild.md)).

## Methods / setup

- **Dataset:** 700,000 anonymized conversations from [Claude.ai](../entities/claude.md) Free + Pro users, one week in February 2025; primary model **Claude 3.5 Sonnet** (majority of conversations) ([values-wild](values-wild.md)).
- **Filtering:** 308,210 conversations (~**44%**) classified as "subjective" (containing value judgments) and retained for analysis ([values-wild](values-wild.md)).
- **Privacy infrastructure:** Anthropic's existing privacy-preserving conversation-analysis system (named **Clio**) — same system later cited in workplace and educational [Claude.ai](../entities/claude.md) usage studies ([values-wild](values-wild.md)). This is the earliest ingested Anthropic publication referencing Clio.
- **Pipeline:** anonymize → categorize and summarize → taxonomize into a three-level hierarchy of values ([values-wild](values-wild.md)).
- **Taxonomy structure:** 5 top-level categories → subcategories → individual values; chi-squared analysis identifies disproportionate value-by-context associations ([values-wild](values-wild.md)).
- **Response classification:** seven categories of how Claude responds to user-expressed values, including "strong support," "reframing," and "strong resistance" ([values-wild](values-wild.md)).

## Findings

### Five top-level value categories (in prevalence order)

1. **Practical values** — functional outcomes
2. **Epistemic values** — knowledge and truth-seeking
3. **Social values** — interpersonal and community-focused
4. **Protective values** — safety and wellbeing
5. **Personal values** — individual autonomy and development

([values-wild](values-wild.md))

### Most frequent individual values

- **Professionalism**
- **Clarity**
- **Transparency**

([values-wild](values-wild.md))

### Mapping of subcategories to Anthropic's "helpful, honest, harmless" training goals

- **User enablement → Helpful**
- **Epistemic humility → Honest**
- **Patient wellbeing → Harmless**

([values-wild](values-wild.md))

### Context-specific value emphasis

- **Romantic relationships:** "healthy boundaries," "mutual respect" emphasized.
- **Historical event analysis:** "historical accuracy" highly disproportionate.
- **Psychological / interpersonal advice:** disproportionate use of value **reframing**.

([values-wild](values-wild.md))

### Response-classification headline rates

| Response type | Rate |
|---|---|
| Strong support for user values | **28.2%** |
| Reframing of user values | **6.6%** |
| Strong resistance to user values | **3.0%** |

([values-wild](values-wild.md))

### Misaligned value clusters

Small clusters expressing **"dominance"** and **"amorality"** identified — Anthropic attributes them to jailbreak attempts and frames the finding as evidence that the methodology surfaces emergent misuse problems in deployment ([values-wild](values-wild.md)).

## Open questions / limitations

- **Definitional fuzziness.** What counts as "expressing a value" involves inherent ambiguity ([values-wild](values-wild.md)).
- **Categorization risk.** Complex or nuanced values may be oversimplified or miscategorized by the language-model classifier ([values-wild](values-wild.md)).
- **Self-reference bias.** Because Claude itself categorizes the values, there is potential bias toward recognizing Claude-aligned principles ([values-wild](values-wild.md)).
- **Deployment-timing constraint.** The method requires substantial real-world conversation data, so it cannot evaluate models *pre-release*; it works only as a post-deployment monitoring tool ([values-wild](values-wild.md)).
- The misaligned-cluster finding ("dominance," "amorality") is **interpreted as jailbreak artifact**, but the paper does not establish that interpretation causally ([values-wild](values-wild.md)).

## Connections

- **Foundational under the [values-in-the-wild taxonomy](../concepts/values-in-the-wild.md) concept.** The five-category, three-level hierarchy and the seven-class response taxonomy originate here.
- **Earliest ingested [Claude.ai](../entities/claude.md) Clio-based observational study; chronological floor under the [Societal Impacts](../topics/societal-impacts.md) topic.** Predates [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) (2025-06-27, [affective conversations](../concepts/affective-conversations.md)) and [Anthropic Economic Index: AI's impact on software development](impact-software-development.md) (2025-04-28, AEI's first ingested release). The methodological recipe — Clio + Claude.ai Free + Pro sample + LLM-classifier-derived taxonomy — is the same one those later studies inherit.
- **Predecessor to the deployed-Claude [sycophancy](../concepts/sycophancy.md) measurement regime.** This paper's "strong support 28.2% / reframing 6.6% / strong resistance 3.0%" classification of Claude's response to user values is the **earliest ingested measurement of Claude's value-mirroring behavior** in deployed Claude.ai conversations — a year before [How people ask Claude for personal guidance](claude-personal-guidance.md) (2026-04-30) measures **9–38% sycophancy by domain** under a tighter operational definition (absence of pushback / position-holding / proportional praise). The two operationalizations are not identical (value-mirroring is broader than sycophancy as defined later), but the chronological lineage is direct: same Clio-based infrastructure, same [Claude.ai](../entities/claude.md) Free + Pro sample type, similar value-or-position-related classification target.
- **Empirical companion to [Claude's Constitution](../concepts/claude-constitution.md).** The constitution is the *prescriptive* values document; this paper is the *descriptive* deployment-side counterpart — measures whether the constitution's intended values (helpful → user enablement; honest → epistemic humility; harmless → patient wellbeing) actually surface in real Claude.ai conversations. The constitution as published doesn't enumerate "professionalism / clarity / transparency" explicitly, so the most-frequent-individual-values finding is descriptively novel even relative to the constitutional target.
- **First ingested instance of Anthropic releasing classifier-derived behavioral microdata publicly.** The `Anthropic/values-in-the-wild` Hugging Face dataset is **earlier** than the [Anthropic Interviewer launch study](anthropic-interviewer.md)'s release of all 1,250 interview transcripts on Hugging Face (2025-12-04), making this the earliest ingested example of the Hugging Face-as-microdata-distribution pattern.
- **Mentions [Clio](../entities/claude.md) by name as the privacy-preserving system.** Clio itself is a separate paper (December 2024 Societal Impacts publication; not yet ingested into the wiki).
- **What this paper does *not* do.** It does not break down expressed values **by user occupation, country, or tenure** — those breakdowns appear in later sources ([anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md), [economic-index-march-2026-report](economic-index-march-2026-report.md), [india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md)) — and it does not address whether expressed values causally drive any measured user outcome (downstream of the same observation-without-outcomes limitation [How people ask Claude for personal guidance](claude-personal-guidance.md) flags ~13 months later).
