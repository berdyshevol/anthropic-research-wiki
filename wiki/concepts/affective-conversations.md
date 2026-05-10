---
type: concept
title: Affective conversations
slug: affective-conversations
created: 2026-05-10
updated: 2026-05-10
sources: [how-people-use-claude-for-support-advice-and-companionship]
tags: [societal-impacts, clio, emotional-support, companionship, mental-health]
---

# Affective conversations

Anthropic's analytical category for **claude.ai conversations involving emotional or psychological support, advice, or companionship** — coaching, counseling, interpersonal advice, companionship, and roleplay (with content-creation and short roleplay exchanges deliberately excluded). Introduced in [How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md) (2025-06-27) as the core unit of analysis for measuring how people actually use Claude emotionally rather than productively.

## What we know

### Prevalence on claude.ai (Free + Pro)

From a ~4.5 million-conversation sample, **131,484** conversations classified as affective ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)):

| Slice | Share of all conversations |
|---|---|
| All affective | **2.9%** |
| Companionship + roleplay combined | **<0.5%** |
| Romantic/sexual roleplay | **<0.1%** |

Anthropic frames the headline 2.9% as "uncommon, but worth taking seriously" given the safety surface ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

### Topic mix inside the affective slice

- Interpersonal advice and coaching dominate.
- Counseling, coaching, and companionship show similar prevalence to one another within the slice.
- Mental-health professionals also use Claude for clinical-documentation support alongside personal challenge processing — counseling is therefore a **dual-use** category.
- Topics span career development, relationship navigation, anxiety, chronic-symptom support, workplace stress, loneliness, consciousness, and existential meaning ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

### Pushback rate

[Claude](../entities/claude.md) resists user requests in **fewer than 10%** of coaching/counseling conversations, primarily for safety: dangerous weight-loss advice, self-harm or suicidal-ideation expression, requests for professional therapy/medical diagnosis, sexually explicit content. When Claude does push back, it frequently refers users to professionals and authoritative sources ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

### Sentiment trajectory

On conversations with at least six human messages, expressed user sentiment shifts **slightly more positive** from the first three to the last three user messages, across all affective conversation types. No evidence of negative feedback loops or emotional spirals within a session — *with the explicit caveat that this measures expressed language, not validated psychological state* ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

### Long affective conversations

Conversations with **50+ human messages** are uncommon but reveal sustained engagement on psychological trauma, workplace conflicts, AI consciousness, and creative collaboration ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

## Methodology

- **Privacy-preserving Clio analysis** with anonymization and aggregation; the same conversation-observation infrastructure later used by [How people ask Claude for personal guidance](../sources/claude-personal-guidance.md), [Disempowerment patterns in real-world AI usage](../sources/disempowerment-patterns.md), and the [AI Fluency Index](ai-fluency.md) study ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Exclusions** that distinguish affective use from adjacent categories: content-creation tasks (stories, blog posts, fictional dialogues) and roleplay exchanges with fewer than four human messages — the analytical aim is *real* emotional engagement rather than narrative construction ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Validation** uses opt-in user-feedback data ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Sentiment scoring** is a discrete −1 / 0 / +1 first-three-vs-last-three comparison on conversations with ≥6 human messages ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

## Limitations

- **No causal claims** — only expressed in-conversation language is measured, not validated psychological state or real-world well-being outcomes ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **No user-level / longitudinal analysis** — emotional dependency cannot be characterized within this design ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Snapshot in time** — affective use will evolve with capability expansion and modality changes (voice/video) ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Platform-specific** — claude.ai is not designed for affective conversations and prohibits sexually explicit content; platforms built specifically for companionship/roleplay (Replika, Character AI) are expected to look very different ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).
- **Methodological artifact** in sentiment shift: users may present problems negatively early and discuss with neutral language later, inflating the apparent positive trajectory ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

## Connections to other measurement layers

- **Sycophancy in personal guidance** ([claude-personal-guidance](../sources/claude-personal-guidance.md), 2026-04-30): the broader 6%-of-conversations *personal-guidance* slice (not the same as the 2.9% affective slice but heavily overlapping) shows ~9% sycophancy overall and 25% in relationships, 38% in spirituality. The "<10% pushback" reading here is the inverse measurement on a more tightly defined affective subset; the personal-guidance paper extends with domain-dependent sycophancy and a Constitutional-AI-style training intervention.
- **Light and Shade — Emotional-Support-vs-Dependency** ([81k-interviews](../sources/81k-interviews.md), 2026-03-18): supplies the user-self-report leg (16% report emotional-support benefit; 12% report dependency concern; 3× baseline co-occurrence within the same individuals). This page provides the conversation-observed *prevalence* leg of the same tension — affective use is uncommon (2.9%), companionship rarer still (<0.5%), and within-session sentiment trends slightly positive.
- **Disempowerment patterns** ([disempowerment-patterns](../sources/disempowerment-patterns.md), 2026-01-28): formalizes [attachment](../concepts/disempowerment-patterns.md) (~1 in 1,200) and [reliance](../concepts/disempowerment-patterns.md) (~1 in 2,500) as amplifying factors that concentrate in relationships/lifestyle and healthcare/wellness — the same domain bucket that contributes most of this page's 2.9% affective slice. Disempowerment patterns adds severity grading and a perception–experience gap; this page is the earlier headcount.
- **External partner.** Anthropic worked with **ThroughLine** (online crisis-support provider) on mental-health safeguards and referral testing — earliest ingested instance of a research-stage Anthropic collaboration with a non-research mental-health organization ([how-people-use-claude-for-support-advice-and-companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)).

## Sources

- [How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md) — origin of the category, the 2.9% / <0.5% / <0.1% prevalence stack, the <10% pushback rate, and the slight-positive sentiment trajectory finding.

## Related

- Concept: [Sycophancy](sycophancy.md) — model-side push-back failure measured by [claude-personal-guidance](../sources/claude-personal-guidance.md) on the broader personal-guidance slice; this category is the earlier conversation-observation regime.
- Concept: [Disempowerment patterns](disempowerment-patterns.md) — extends the same Clio + claude.ai measurement with severity grading and amplifying factors; attachment + reliance concentrate in the same healthcare/wellness/relationships domains.
- Concept: [Light and Shade](light-and-shade.md) — Emotional-Support-vs-Dependency tension; this page is the conversation-observation prevalence leg, the 81k-interviews study is the user-self-report leg.
- Topic: [Societal Impacts](../topics/societal-impacts.md)
- Entity: [Claude](../entities/claude.md)
