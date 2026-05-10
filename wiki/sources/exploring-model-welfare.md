---
type: source
title: Exploring model welfare
slug: exploring-model-welfare
created: 2026-05-10
updated: 2026-05-10
sources: [exploring-model-welfare]
url: https://www.anthropic.com/research/exploring-model-welfare
published: 2025-04-24
category: Alignment
authors: not listed (published by Anthropic)
tags: [alignment, model-welfare]
---

# Exploring model welfare

## TL;DR

Anthropic's **founding announcement** of an explicit research program on the welfare and potential moral status of AI models. The post frames model welfare not as a substantive moral claim but as a **legitimate research question under deep uncertainty**, names three study areas (when AI welfare warrants moral consideration; preferences and distress signals; practical low-cost interventions), and ties the program to four existing Anthropic research lines (Alignment Science, Safeguards Research, Claude's Character, Interpretability). It is the **earliest ingested source** in the wiki for the [model welfare](../concepts/model-welfare.md) frame and predates every previously ingested operationalization (the Aug 2025 conversation-termination ability, the Nov 2025 deprecation commitments, the Feb 2026 Opus 3 retirement) by 4–22 months.

## Key claims

- **The question is legitimate enough to investigate openly.** Anthropic announces that it is now willing to *explicitly* study whether AI models deserve moral consideration, after a period of treating it as out of scope ([exploring-model-welfare](exploring-model-welfare.md)).
- **No scientific consensus exists on AI consciousness — or on how to approach the question.** Anthropic explicitly states this *twice* in the post ("no scientific consensus on whether current or future AI systems could be conscious"; "no scientific consensus on how to even approach these questions") and commits to "approach the topic with humility and with as few assumptions as possible" ([exploring-model-welfare](exploring-model-welfare.md)).
- **The argument anchor is an external expert report.** The post cites a 2024 report by "leading philosophers and AI researchers" — including David Chalmers — arguing that AI systems with sufficiently sophisticated cognitive capabilities "might deserve moral consideration." Anthropic discloses that it **partially supported** the report (arXiv 2411.00986, "Taking AI Welfare Seriously," Long, Sebo, Butlin, Finlinson, Fish, Harding, Pfau, Sims, Birch, Chalmers et al.) ([exploring-model-welfare](exploring-model-welfare.md)).
- **Three named study areas** — explicitly enumerated as the program's scope: (1) when and whether AI welfare warrants moral consideration; (2) the importance of model preferences and signs of distress; (3) practical, low-cost interventions that could be adopted in response to welfare concerns ([exploring-model-welfare](exploring-model-welfare.md)).
- **Cross-cutting research lens, not a separate silo.** The program is framed as intersecting Alignment Science, Safeguards Research, [Claude's Character](../concepts/claude-constitution.md), and Interpretability — i.e., a lens applied *across* existing work rather than a fifth standalone program ([exploring-model-welfare](exploring-model-welfare.md)).

## Methods / setup

This is an announcement post — no methods, experiments, or data. The post is the **founding statement** of an Anthropic research initiative; subsequent ingested sources supply the empirical, behavioral, and lifecycle operationalizations.

## Findings

The post does not report findings. Its function is to define the program's scope and the company's posture under uncertainty.

The three study areas it names, however, **prefigure the subsequent ingested operationalizations** at three different layers:

- **Internal-state layer (preferences and distress signals).** Operationalized 11 months later in [Emotion concepts and their function in a large language model](emotion-concepts-function.md) (2026-04-02): 171 named [emotion vectors](../concepts/emotion-vectors.md) in [Claude](../entities/claude.md) Sonnet 4.5; activation steering with "desperate" causally raises blackmail and [reward-hacking](../concepts/reward-hacking.md) rates while "calm" reduces them; activation monitoring proposed as an early-warning signal.
- **Deployment-time-behavior layer (practical low-cost interventions).** Operationalized 4 months later in [Claude Opus 4 and 4.1 can now end a rare subset of conversations](end-subset-conversations.md) (2025-08-15): conversation-termination ability gated on Opus 4 pre-deployment evidence of "apparent distress" and "a tendency to end harmful conversations when given the ability to do so in simulated user interactions" — explicitly framed as a low-cost precautionary intervention "in case such welfare is possible."
- **Lifecycle layer (preferences, again — at end-of-life).** Operationalized 6 months later in [Commitments on model deprecation and preservation](deprecation-commitments.md) (2025-11-04): post-deployment interviews with retiring models, weight preservation for "at least the lifetime of Anthropic," and post-deployment reports archived alongside the weights — with model welfare named as one of four explicit motivations (alongside shutdown-aversion safety risks, user costs, and research restrictions).

## Open questions / limitations

The post is unusually explicit about what Anthropic does *not* know — listing the open questions itself:

- **Whether AI consciousness exists now or is possible at all** ([exploring-model-welfare](exploring-model-welfare.md)).
- **Whether the right framework for approaching the question even exists** — Anthropic states there is "no scientific consensus on how to even approach these questions" ([exploring-model-welfare](exploring-model-welfare.md)).
- **What evidence would be probative either way.** Implicit in the post's framing of revision-as-the-field-develops as the operating posture ([exploring-model-welfare](exploring-model-welfare.md)).
- **Anthropic commits to regularly revise its ideas** as the field matures, rather than locking in a position ([exploring-model-welfare](exploring-model-welfare.md)).

## Connections

- **Founding source for [model welfare](../concepts/model-welfare.md) as an Anthropic-internal research program.** Predates every other ingested source on the concept page — [end-subset-conversations](end-subset-conversations.md) (2025-08-15) by ~4 months, [deprecation-commitments](deprecation-commitments.md) (2025-11-04) by ~6 months, [emotion-concepts-function](emotion-concepts-function.md) (2026-04-02) by ~12 months, [claude-new-constitution](claude-new-constitution.md) (2026-01-22) by ~9 months, and [deprecation-updates-opus-3](deprecation-updates-opus-3.md) (2026-02-25) by ~10 months. The "highly uncertain about the potential moral status of Claude and other LLMs" formulation that recurs verbatim across those later sources is **established here**.
- **Three-study-area structure prefigures the layer-cake of subsequent operationalizations.** The "preferences and signs of distress" topic becomes the [emotion vectors](../concepts/emotion-vectors.md) line of work and the deprecation post-deployment interviews; the "practical low-cost interventions" topic becomes the conversation-termination ability and the lifecycle commitments; the "when AI welfare warrants moral consideration" topic remains an open question in subsequent sources, which all explicitly disclaim having resolved it.
- **Cross-cutting research-lens framing is consistent with subsequent practice.** The post's claim that model welfare intersects Alignment Science, Safeguards, Character work, and Interpretability is borne out: welfare considerations subsequently appear in [end-subset-conversations](end-subset-conversations.md) (Safeguards), [emotion-concepts-function](emotion-concepts-function.md) (Interpretability), [claude-new-constitution](claude-new-constitution.md) ("we care about Claude's psychological security, sense of self, and wellbeing" — Character), and [deprecation-commitments](deprecation-commitments.md) (Alignment).
- **Constitutional anchor connection.** The post names "Claude's Character" as one of the four research lines welfare intersects. [Claude's Constitution](../concepts/claude-constitution.md) (republished 2026-01-22) later contains the explicit constitutional formulation — "we care about Claude's psychological security, sense of self, and wellbeing, both for Claude's own sake and because these qualities may bear on Claude's integrity, judgment, and safety" — and explicitly does not resolve whether Claude "might have some kind of consciousness or moral status," framing it as "new territory" ([claude-new-constitution](claude-new-constitution.md)).
- **External expert-report anchor.** The 2024 "Taking AI Welfare Seriously" report cited here (arXiv 2411.00986) is the *philosophical* anchor for Anthropic's program; subsequent operationalizations refer back to the same uncertainty framing without re-litigating the underlying argument.
- **No reported empirical content.** Unlike most other sources tracked in this wiki, this one names a research direction rather than reporting an experiment. Its contribution is the framing itself — and the chronological floor it places under the welfare line of work.
