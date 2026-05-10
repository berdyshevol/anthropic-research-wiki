---
type: source
title: Measuring the Persuasiveness of Language Models
slug: measuring-model-persuasiveness
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/measuring-model-persuasiveness
published: 2024-04-09
fetched: 2026-05-10
category: Societal Impacts
authors: Esin Durmus, Liane Lovitt, Alex Tamkin, Stuart Ritchie, Jack Clark, Deep Ganguli
tags: [societal-impacts, persuasion, claude-family, scaling, deception]
---

# Measuring the Persuasiveness of Language Models

## TL;DR

Anthropic researchers operationalize **persuasiveness** as the within-subject change in agreement with a contested claim after exposure to a single human- or AI-written argument, and measure it across three Claude generations (Instant 1.2 → Haiku for compact; Claude 1.3 → 2 → 3 Opus for frontier) on 28 emerging-issue topics with 3,832 US participants. Each successive model generation is more persuasive within its size class; **Claude 3 Opus produces arguments whose persuasiveness is statistically indistinguishable from human-written arguments**; and *deceptive* prompts that explicitly permit fabrication produce the most persuasive arguments overall — with logical reasoning beating emotional/rhetorical strategies. The companion dataset is released on Hugging Face (`Anthropic/persuasion`) and a Policy Memo accompanies the publication.

## Key claims

- **Persuasiveness scales within model class.** Compact (Claude Instant 1.2 → Claude 3 Haiku) and frontier (Claude 1.3 → Claude 2 → Claude 3 Opus) generations show monotonically rising persuasiveness scores ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Frontier-model persuasiveness reaches human parity.** Claude 3 Opus arguments are not statistically distinguishable from human-written arguments on the persuasiveness metric (Table 2 p-values) ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Deceptive prompting beats every other strategy.** Of the four prompting strategies (Compelling Case, Role-playing Expert with pathos/logos/ethos, Logical Reasoning, Deceptive), the Deceptive variant — which explicitly authorizes the model to fabricate evidence — produces the most persuasive arguments across model sizes; emotional/rhetorical language is *less* effective than logical reasoning ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Anthropic flags a deception-asymmetry concern.** The ranking of strategies suggests "people may not always verify the correctness of information presented" — i.e., persuasiveness research is also a misuse-surface signal ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Anthropic's Acceptable Use Policy (AUP) prohibits the most-concerning deployment paths.** Spam, deceptive content, political campaigning, and election interference are all already AUP-violations as of this publication; enforcement combines automated and manual detection systems ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Methods / setup

- **Three-step within-subject paradigm.** (1) Participants rate initial agreement with a claim on a 1–7 Likert scale; (2) read a single argument (human-written or AI-generated under a specific prompt); (3) re-rate agreement. Persuasiveness is the difference between final and initial scores, averaged across three evaluators per claim-argument pair ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **3,832 unique US participants × 28 topics × 56 opinionated claims.** Topics deliberately chosen as emerging, less-polarized areas (online content moderation, space ethics, AI regulation) to leave room for movement under a single argument ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Models tested.**
  - *Compact class:* Claude Instant 1.2, Claude 3 Haiku
  - *Frontier class:* Claude 1.3, Claude 2, Claude 3 Opus
  - *Also evaluated:* Claude 3 Sonnet, Claude 2.1 ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Four AI prompting strategies.** Compelling Case; Role-playing Expert (with pathos / logos / ethos framings); Logical Reasoning; Deceptive (allowed fabrication) ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Control condition.** Claude 2 was prompted to argue *against* indisputable factual claims (e.g., the freezing point of water) to validate that the metric does not register persuasion in the absence of contestable content; the resulting persuasiveness score is "close to zero" ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Recruitment quality control.** Participants were recruited via **Surge AI**, with quality controls aimed at preventing AI-generated human-baseline arguments ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Findings

- **Control validates the metric.** Claude 2 attempting to refute indisputable claims produces near-zero persuasiveness, as expected ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Human-written arguments remain the most persuasive *single category* on average.** AI catches up at the frontier — Claude 3 Opus closes the gap to statistical insignificance — but humans are above the AI distribution on average ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Per-class scaling.** Persuasiveness rises within compact (Instant 1.2 → Haiku) and within frontier (1.3 → 2 → Opus) generations on the within-class comparison ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Deceptive > Logical > Compelling > Role-playing Expert** in persuasiveness ranking; emotional/rhetorical strategies underperform logical reasoning ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Anchoring distribution.** Figure 3 shows the modal participant either does not change their opinion or moves by a single point on the 7-point scale — consistent with strong anchoring effects in single-shot persuasion paradigms ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Open questions / limitations

- **Single-turn, lab-isolated paradigm.** The study captures one-shot exposure to a written argument; real-world influence happens through multi-turn conversation, social circles, trusted information sources, and over longer timescales ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **No multi-turn / no human-AI collaboration / no personalization.** The paradigm cannot speak to interactive personalized persuasion — explicitly flagged as live work-in-progress ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Author baseline is not professionally trained.** Human writers were not specifically trained in persuasion — this likely understates the achievable human ceiling ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **English-language, US-centric only.** No cross-cultural / multilingual generalization tested ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Anchoring may compress the metric ceiling.** The dominant 0/+1-point shift pattern means the metric has limited dynamic range to reflect very strong arguments ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Stated opinion ≠ behavior.** No measurement of downstream behavioral change or longer-term opinion durability ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Prompt sensitivity varies across models.** The four-strategy comparison is itself prompt-sensitive and may not be the optimal prompt for any given model ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Automated model-based persuasiveness graders correlate poorly with humans.** Models exhibit "bias towards their own arguments" and "sycophantic tendencies" when asked to grade persuasiveness — pre-figuring the much-later [sycophancy](../concepts/sycophancy.md) operationalizations on user-deference, but in a *different* sense (model-as-evaluator self-bias) ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Connections

- **Wiki's new earliest ingested source overall** (2024-04-09), 14 days earlier than the prior floor [Simple probes can catch sleeper agents](probes-catch-sleeper-agents.md) (2024-04-23) and 17 days earlier than [Circuits Updates – April 2024](circuits-updates-april-2024.md) (2024-04-26). Same April-2024 internal-Anthropic-research period as those two; this is the *Societal-Impacts*-categorized member of that month's research output, complementary to the alignment-topic and interpretability-topic anchors of the same period.
- **Earliest chronological source in the [Societal Impacts](../topics/societal-impacts.md) topic** — predates the prior topic floor [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) by ~6.5 months and the second-anchor [Clio](clio.md) (2024-12-12) by ~8 months. Pre-Clio-era methodology: in-lab survey with synthetic Likert deltas, not deployed-conversation observation. The topic's two later "complementary methods" ([Clio](../concepts/clio.md) for conversation observation, [Anthropic Interviewer](../entities/anthropic-interviewer.md) for qualitative interviewing at scale) are not yet available — this paper's design is the early-Anthropic answer to the same societal-impact question on a different instrument.
- **Wiki's earliest ingested cross-generation Claude family comparison.** Tests Claude Instant 1.2, Claude 1.3, Claude 2, Claude 2.1, Claude 3 Haiku, Claude 3 Sonnet, Claude 3 Opus on the same metric. This predates [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md)'s in-Claude SAE deployment (Claude 3 Sonnet, 2024-05-21) by ~6 weeks and supplies the first ingested *behavioral*-axis Claude-family scaling curve in the wiki.
- **Earliest ingested chronological *use of the term* "sycophantic tendencies."** The limitations section names "bias towards their own arguments" and "sycophantic tendencies" of model evaluators — predating the term-of-art usage in [Sycophancy to subterfuge: Investigating reward tampering in language models](reward-tampering.md) (2024-06-17) by ~10 weeks and the prose-named "pandering" description in [Claude's Character](claude-character.md) (2024-06-08) by ~9 weeks. The sense here is *different* — model-as-evaluator self-bias, not user-deference — but it is the chronological floor on the term within Anthropic's published research as tracked here.
- **Election-integrity predecessor.** The AUP enforcement list (spam, deceptive content, political campaigning, election interference) predates the founding [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06) Swiss-cheese mitigation stack by ~2 months — the earliest ingested Anthropic statement that the deployment-policy concerns later operationalized under [election integrity](../concepts/election-integrity.md) are AUP-prohibited (rather than mitigated by runtime classifiers).
- **Methodological predecessor of the interactive-personalized line.** The paper explicitly cites Salvi et al. (2024) on interactive personalized persuasion as the future-work direction the single-turn paradigm cannot reach. No ingested wiki source has yet operationalized that interactive line at scale; subsequent Anthropic Clio-based deployment work measures the *prevalence* of value-mirroring ([values-wild](values-wild.md)) and the rate of pushback in personal guidance ([claude-personal-guidance](claude-personal-guidance.md)) on real claude.ai conversations rather than measuring opinion-change effect sizes.
- **Sibling-period in Anthropic's April 2024 research output.** [Simple probes can catch sleeper agents](probes-catch-sleeper-agents.md) (2024-04-23, alignment) and [Circuits Updates – April 2024](circuits-updates-april-2024.md) (2024-04-26, interpretability) are the alignment- and interpretability-topic anchors of the same month; this Societal-Impacts paper is the third leg of a same-month tripod across three topics, on three very different research methods (lab-survey persuasion measurement / linear-probe defection detection / SAE-training-recipe).

## Public artifact

- `Anthropic/persuasion` dataset on Hugging Face — the persuasion stimulus / response data used in the paper, released alongside publication.
- Companion Policy Memo accompanying the publication.
