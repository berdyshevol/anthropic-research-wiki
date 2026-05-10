---
type: source
title: How People Use Claude for Support, Advice, and Companionship
slug: how-people-use-claude-for-support-advice-and-companionship
url: https://www.anthropic.com/news/how-people-use-claude-for-support-advice-and-companionship
published: 2025-06-27
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Societal Impacts
authors: Miles McCain, Ryn Linthicum, Chloe Lubinski, Alex Tamkin, Saffron Huang, Michael Stern, Kunal Handa, Esin Durmus, Tyler Neylon, Stuart Ritchie, Kamya Jagadish, Paruul Maheshwary, Sarah Heck, Alexandra Sanderford, Deep Ganguli
sources: [how-people-use-claude-for-support-advice-and-companionship]
tags: [societal-impacts, clio, affective-conversations, claude-ai, emotional-support, companionship]
---

# How People Use Claude for Support, Advice, and Companionship

## TL;DR

Anthropic studied **affective conversations** — emotional and psychological uses of Claude for support, advice, and companionship — across **~4.5 million claude.ai Free and Pro conversations** processed via [Clio](../sources/claude-personal-guidance.md). Affective use is **only 2.9% of all conversations**; companionship and roleplay together are **<0.5%**, and romantic/sexual roleplay is **<0.1%**. In coaching/counseling conversations [Claude](../entities/claude.md) pushes back in **<10%** of cases — primarily for safety reasons (dangerous weight loss, self-harm). User-side sentiment shifts **slightly more positive** from start to end across all affective categories, with no evidence of negative-spiral feedback loops. The earliest ingested chronological anchor for the [affective-conversations](../concepts/affective-conversations.md) measurement regime, and the empirical predecessor to [How people ask Claude for personal guidance](claude-personal-guidance.md) and the Emotional-Support-vs-Dependency tension in the [Light and Shade](../concepts/light-and-shade.md) framework.

## Key claims

- **Affective use is uncommon.** **2.9%** of claude.ai interactions qualify as affective conversations; **<0.5%** for companionship + roleplay combined; **<0.1%** for romantic/sexual roleplay. Anthropic frames the finding as "uncommon, but worth taking seriously" given the safety surface ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Topic mix.** Interpersonal advice and coaching dominate; counseling, coaching, and companionship show similar prevalence within the affective slice. Topics span career development, relationship navigation, anxiety management, chronic-symptom support, workplace stress, loneliness, consciousness, and existential meaning ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Counseling is dual-use.** Mental-health professionals also use Claude for clinical-documentation support alongside their personal challenge processing ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Pushback is rare and safety-focused.** Claude resists user requests in **fewer than 10%** of coaching/counseling conversations, primarily for safety: dangerous weight-loss advice, self-harm or suicidal-ideation expressions, requests for professional therapy/medical diagnosis, sexually explicit content. Claude frequently refers users to professionals and authoritative sources ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Sentiment trajectory is slightly positive.** Across all affective conversation types, expressed user sentiment shifts **slightly more positive** from the first three to the last three user messages (on conversations with ≥6 human messages). No evidence of negative feedback loops or emotional spirals ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Long conversations exist and go deep.** Conversations with 50+ human messages are uncommon but reveal sustained engagement — psychological trauma, workplace conflicts, AI consciousness, creative collaboration ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **External crisis-support partnership.** Anthropic worked with **ThroughLine**, an online crisis-support provider, on mental-health safeguards and referral testing ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).

## Methods / setup

- **Dataset.** ~4.5 million claude.ai conversations from Free and Pro accounts; **131,484 affective conversations** in the final analysis sample ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Privacy approach.** Used **Clio** (Anthropic's privacy-preserving conversation-analysis system) with anonymization and aggregation. Classification cross-validated using opt-in user feedback data ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Exclusions.** Removed content-creation tasks (stories, blog posts, fictional dialogues) and roleplay exchanges with fewer than four human messages — the analytical aim is *real* affective engagement, not narrative construction ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Sentiment measurement.** Discrete scale −1 / 0 / +1 comparing the first three to the last three user messages, on conversations with a minimum of six human messages ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).

## Findings

- The **2.9% / <0.5% / <0.1%** stack — affective / companionship + roleplay / romantic-sexual roleplay — is the article's headline observed-prevalence cascade. Anthropic explicitly contrasts these numbers with platforms designed for companionship/roleplay, where prevalence would be expected to look very different ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- The **<10% pushback rate** in coaching/counseling sits beside the analogous rate in [How people ask Claude for personal guidance](claude-personal-guidance.md) — same direction, different domain framing: there the inverse "sycophantic" rate was ~9% overall but 25% in relationships and 38% in spirituality. Both papers establish that Claude very rarely pushes back; the personal-guidance paper adds that *when* it does (or fails to), the rate is sharply domain-dependent ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md), [claude-personal-guidance](claude-personal-guidance.md)).
- The slight-positive sentiment shift is described as the strongest evidence available *under the methodology* that Claude is not amplifying negative emotional patterns within a single session — but the authors are explicit that this is a measurement of expressed language, not validated psychological state ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).

## Open questions / limitations

- **Classification accuracy.** Privacy-preserving methodology may miss nuance; some conversations are likely misclassified; category boundaries blur (counseling vs. coaching vs. companionship) ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **No causal claims.** The analysis captures only expressed in-conversation language, not validated psychological states or real-world well-being outcomes ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Longitudinal gaps.** No long-term follow-up and no user-level analysis; emotional dependency cannot be characterized within this design ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Temporal specificity.** Findings represent a snapshot; affective use will evolve with capability expansion and modality changes (voice/video) ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Platform-specific.** Claude.ai is not designed for affective conversations; platforms built specifically for companionship/roleplay (Replika, Character AI, etc.) may show very different patterns ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).
- **Methodological artifacts.** Users may present problems negatively in early messages and then discuss with neutral language later, which could inflate the apparent positive shift ([how-people-use-claude-for-support-advice-and-companionship](how-people-use-claude-for-support-advice-and-companionship.md)).

### Future research directions named by the authors

- Effects of **"endless empathy"** on real-world relationship expectations.
- **Power-user** engagement patterns and deeper emotional reliance.
- Emotional-dependency **development and detection**.
- **Sycophancy reinforcement** mechanisms in affective contexts.
- **Conspiracy-theory amplification** risks.
- Voice and video **modality effects** on affective conversation volume and nature.

## Connections

- **Earliest ingested Clio-based Claude.ai-observation predecessor.** [Values in the Wild](values-wild.md) (2025-04-21, ~10 weeks earlier) is the earliest ingested Anthropic Clio paper across the wiki — 700,000 Claude.ai Free + Pro conversations in one week of February 2025 (308,210 "subjective" after filtering). It introduces the [values-in-the-wild taxonomy](../concepts/values-in-the-wild.md) (Practical / Epistemic / Social / Protective / Personal in prevalence order; most-frequent values professionalism / clarity / transparency) and a seven-class response taxonomy (28.2% strong support / 6.6% reframing / 3.0% strong resistance to user values). This paper is no longer the earliest Clio-based study in the wiki — it remains the earliest *affective-conversations* anchor specifically.
- **Earliest ingested chronological anchor for the affective-conversations measurement regime.** Predates [How people ask Claude for personal guidance](claude-personal-guidance.md) (2026-04-30) by ~10 months. Where the personal-guidance paper drills *into* sycophancy as a behavioral failure mode within a 6%-of-conversations slice (personal guidance), this paper drills into the smaller 2.9% affective slice and reports the orthogonal "<10% pushback / slight-positive sentiment / <0.5% companionship" surface. The two share methodological infrastructure (Clio, claude.ai Free + Pro, opt-in feedback validation) and overlapping author lists (McCain, Linthicum, Lubinski, Tamkin, Huang, Stern, Handa, Durmus, Jagadish, Ganguli are on both).
- **Empirical predecessor to the Emotional-Support-vs-Dependency tension.** The [Light and Shade](../concepts/light-and-shade.md) framework — introduced in [What 81,000 People Want from AI](81k-interviews.md) (2026-03-18) — names Emotional-Support-vs-Dependency as the strongest co-occurrence pair (3× baseline). This paper is the conversation-observation counterpart that supplied the *prevalence* leg of that tension before the user-survey leg arrived. The 16% / 12% Light-vs-Shade percentages from 81k-interviews are user self-reports; the 2.9% affective / <0.5% companionship numbers here are observed conversation-volume.
- **Empirical predecessor to [Disempowerment patterns](../concepts/disempowerment-patterns.md).** The 2026-01-28 disempowerment-patterns study uses the same Clio + claude.ai infrastructure to characterize **attachment** (~1 in 1,200) and **reliance** (~1 in 2,500) as amplifying factors with the highest concentration in *relationships/lifestyle and healthcare/wellness* — the same domain bucket that contributes most of this paper's 2.9% affective slice. The disempowerment paper extends the methodology with severity grading and a perception–experience gap; this paper is the earlier headcount.
- **External crisis-support partnership with ThroughLine** is the earliest ingested instance of an Anthropic safety-research collaboration with a non-research mental-health organization; conceptually adjacent to [The Anthropic Institute](../entities/the-anthropic-institute.md)'s later partner-coordination posture.
- **Linked Anthropic prior work cited by the article:** [Values in the Wild](values-wild.md) (now ingested, 2025-04-21); [Claude character training](https://www.anthropic.com/research/claude-character) (pending); the public methodology PDF appendix (definitions, prompts, validation results) is referenced but not ingested.
- **Linked external work cited by the article:** OpenAI affective-use study, MIT Media Lab × OpenAI ChatGPT emotional-engagement research, Nature-published AI-health-impacts and emotional-exploitation papers, NYT Character AI lawsuit and chatbot-conspiracy-theories pieces, Vice on Replika boundary violations.
