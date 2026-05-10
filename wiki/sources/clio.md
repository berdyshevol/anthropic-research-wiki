---
type: source
title: "Clio: A system for privacy-preserving insights into real-world AI use"
slug: clio
created: 2026-05-10
updated: 2026-05-10
sources: [clio]
url: https://www.anthropic.com/research/clio
published: 2024-12-12
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
tags: [societal-impacts, clio, privacy, trust-and-safety, conversation-analysis]
---

# Clio: A system for privacy-preserving insights into real-world AI use

## TL;DR

**Founding article for [Clio](../concepts/clio.md)** — Anthropic's privacy-preserving, Claude-powered conversation-analysis system. Clio runs a four-stage pipeline (facet extraction → semantic clustering → cluster description → hierarchy building) entirely with Claude itself, then exposes only abstracted, aggregated topic clusters above a minimum-population threshold to authorized Trust & Safety analysts. Anthropic released Clio's first usage-pattern findings on a 1M-conversation Claude.ai sample (Free + Pro), reporting that **coding/web development is >10% of conversations, teaching/learning >7%, business strategy/operations ~6%**, and that Clio agrees with existing Trust & Safety classifiers at **r = 0.71**, with both false-negative (translation-request jailbreaks) and false-positive (resume advice flagged as personal-info misuse) examples documented. Companion paper: arXiv 2412.13678.

No longer the wiki's earliest ingested source overall — that is now [A Statistical Approach to Model Evaluations](statistical-approach-to-model-evals.md) (2024-11-19), 23 days earlier — but still predates [Alignment faking in large language models](alignment-faking.md) (2024-12-18) by 6 days and [Building Effective Agents](building-effective-agents.md) (2024-12-19) by 7 days, and remains the **earliest chronological member of the [Societal Impacts](../topics/societal-impacts.md) topic** — the methodological floor under nearly every later "how is Claude used" measurement in the wiki. Every subsequent Clio-based observational paper ingested into this wiki — from [Values in the Wild](values-wild.md) to [The Anthropic Economic Index](the-anthropic-economic-index.md) to the entire AEI conversation-derived report stream to [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) to the [AI Fluency Index](ai-fluency-index.md) — is downstream of the system this article introduces.

## Key claims

- **Bottom-up discovery by design.** Clio enables "bottom-up discovery of patterns" without requiring advance knowledge of what to monitor — distinguishing it from query- or category-driven moderation systems ([clio](clio.md)).
- **Claude analyzes [Claude](../entities/claude.md).** All four pipeline stages — facet extraction (metadata, topic, turn count, language), semantic clustering, cluster description, multi-level hierarchy building — are powered by Claude models ([clio](clio.md)).
- **Privacy is the abstraction-and-aggregation layer.** Identifying information is removed automatically, only high-level clusters are exposed to analysts, and a **minimum-user / minimum-conversation threshold** must be cleared before any cluster is displayed; a Claude verification step re-checks summaries for identifying content ([clio](clio.md)).
- **Coordinated misuse is detectable in aggregate that is invisible per-conversation.** Clio surfaced an automated SEO-spam network using shared prompt structures (late September), unauthorized-Claude-access reseller activity, and translation-request jailbreaks that standard per-conversation classifiers missed ([clio](clio.md)).
- **False positives and false negatives are themselves the value proposition.** r = 0.71 with existing Trust & Safety classifiers; the disagreements (resume advice misflagged as personal-info misuse; security-programming Q&A misflagged as hacking; combat-statistics questions misflagged as harmful — all on the over-flagging side) and the Clio-only catches on the under-flagging side are what justifies running Clio alongside existing systems ([clio](clio.md)).
- **Aggregate language differences are real.** Spanish, Chinese, and Japanese conversation distributions differ meaningfully from the (mostly English) baseline ([clio](clio.md)).

## Methods / setup

- **Dataset:** 1M conversations from claude.ai Free + Pro tiers ([clio](clio.md)).
- **Pipeline (four stages, each driven by Claude):**
  1. **Facet extraction** — pull metadata, topic, turn count, language from each conversation.
  2. **Semantic clustering** — group similar conversations.
  3. **Cluster description** — generate descriptions that exclude private information; a Claude verification step re-checks them.
  4. **Hierarchy building** — assemble clusters into multi-level topic trees.
- **Privacy mechanisms:**
  - Automatic anonymization at ingest.
  - Minimum-user / minimum-conversation thresholds before any cluster is displayed.
  - Claude-driven verification step on summaries.
  - Strict access controls — analysis limited to authorized Trust & Safety personnel.
  - Data minimization and retention policies.
- **Comparison datasets:** [WildChat](https://huggingface.co/datasets/allenai/WildChat) and [LMSYS-Chat-1M](https://huggingface.co/datasets/lmsys/lmsys-chat-1m); Google Trends as a public-baseline analogy.
- **Companion paper:** arXiv:2412.13678.

## Findings

### Top-of-hierarchy usage on the 1M sample

- **Web / mobile application development:** **>10%** of conversations.
- **Teaching and learning:** **>7%**.
- **Business strategy and operations:** **~6%**.
- A long tail of thousands of smaller clusters — examples named in the source include dream interpretation, soccer analysis, disaster preparedness, crossword hints, Dungeons & Dragons gaming, and strawberry-counting exercises.

### Language differences

Spanish, Chinese, and Japanese speakers show topic-distribution differences from the base (mostly-English) usage rates. The article does not break the deltas out numerically.

### Trust & Safety applications

- **Coordinated SEO-spam network** (late September) — multiple automated accounts using similar prompt structures, surfaced in aggregate.
- **Unauthorized Claude access resale** attempts identified.
- **Language-based evasion** — violating content embedded in translation requests — caught by Clio after escaping standard classifiers.
- **False positives in existing classifiers** identified by Clio: resume advice misflagged as personal-info misuse, security-related programming misflagged as hacking, combat statistics misflagged as harmful.
- **High-stakes-event monitoring**, including the **2024 US General Election** and the rollout of new features such as **computer use**. The 2024-US-election application is downstream of the deployment-policy framework first described in [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06, ~6 months earlier — the wiki's earliest ingested source overall) — Clio supplies the population-level monitoring layer of that article's Swiss cheese stack, complementing the per-conversation real-time fine-tuned-Claude policy classifier and the TurboVote / European-Parliament redirects ([testing-and-mitigating-elections-related-risks](testing-and-mitigating-elections-related-risks.md)).

### Comparison with existing safety classifiers

- Broad agreement: **r = 0.71** between Clio's per-topic flag rates and Trust & Safety classifier flag rates.
- Disagreement quadrants:
  - **Top-left** — Clio flagged, classifier didn't (false negatives — translation-request evasion).
  - **Bottom-right** — classifier flagged, Clio didn't (false positives — resume advice, security programming, combat statistics).

## Open questions / limitations

- Authors acknowledge Clio "may not catch certain kinds of private information" despite passing privacy evaluations ([clio](clio.md)).
- Some users may perceive aggregate-conversation analysis as invasive even with privacy guarantees ([clio](clio.md)).
- False-positive and false-negative rates remain a moving target; ongoing refinement required ([clio](clio.md)).
- Rollout across all Anthropic enforcement systems still in progress at time of writing ([clio](clio.md)).
- Privacy protections require regular audits — the system is not "set and forget" ([clio](clio.md)).

## Connections

- **Founding article for [Clio](../concepts/clio.md).** Defines the pipeline, privacy mechanisms, and measurement framing every subsequent Clio-based paper inherits.
- **Methodological floor of the [Societal Impacts](../topics/societal-impacts.md) topic.** Every later Societal-Impacts source ingested into this wiki — including [Values in the Wild](values-wild.md), [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md), the [Anthropic Education Reports](anthropic-education-report-how-university-students-use-claude.md), [Disempowerment patterns](disempowerment-patterns.md), [How people ask Claude for personal guidance](claude-personal-guidance.md), the [AI Fluency Index](ai-fluency-index.md), and [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md) — runs on the system this article introduces. The 1M-sample, four-stage, Claude-as-engine pattern is the template they all reuse.
- **Methodological floor of the conversation-derived [Anthropic Economic Index](../entities/anthropic-economic-index.md) reports.** [The Anthropic Economic Index](the-anthropic-economic-index.md) (2025-02-10, the inaugural AEI report ~2 months later) is the first AEI report to use Clio at scale; every subsequent AEI conversation-derived release is downstream of the same pipeline ([the-anthropic-economic-index](the-anthropic-economic-index.md), [anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md), [impact-software-development](impact-software-development.md), [economic-index-geography](economic-index-geography.md), [estimating-productivity-gains](estimating-productivity-gains.md), [anthropic-economic-index-january-2026-report](anthropic-economic-index-january-2026-report.md), [economic-index-march-2026-report](economic-index-march-2026-report.md), [how-australia-uses-claude](how-australia-uses-claude.md), [india-brief-economic-index](india-brief-economic-index.md)).
- **Trust-and-safety lineage.** Clio is the first ingested example of Anthropic running an aggregate-observation safety system *alongside* per-conversation classifiers; the [Constitutional Classifiers](constitutional-classifiers.md) family (founding 2025-02-03; second-generation 2026-01-09) is the per-conversation lever, Clio is the population-level lever. They are explicitly described in this article as complementary rather than competitive — Clio's value is exactly the disagreement quadrants with the per-conversation classifier line.
- **Earliest in-Claude usage-pattern measurement.** The 1M-sample top-of-hierarchy breakdown (>10% coding / >7% teaching / ~6% business strategy) is the first ingested empirical answer to "what is Claude actually used for at scale." Subsequent reports refine and re-cluster this question — most directly the AEI line, which moves to O*NET-task classification — but the headline finding that **coding dominates** survives across every later cut (e.g., the AEI inaugural report's 37.2% Computer & Mathematical share, ~11× US workforce share).
- **Companion paper:** arXiv 2412.13678 — for the technical/methodological details not in the blog post.
