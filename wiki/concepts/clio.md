---
type: concept
title: Clio
slug: clio
created: 2026-05-10
updated: 2026-05-10
sources: [clio, the-anthropic-economic-index, anthropic-economic-index-insights-from-claude-sonnet-3-7, values-wild, anthropic-education-report-how-university-students-use-claude, impact-software-development, anthropic-education-report-how-educators-use-claude, how-people-use-claude-for-support-advice-and-companionship, economic-index-geography, estimating-productivity-gains, anthropic-economic-index-january-2026-report, ai-assistance-coding-skills, disempowerment-patterns, claude-personal-guidance, ai-fluency-index, measuring-agent-autonomy]
tags: [methodology, privacy, conversation-analysis, trust-and-safety]
---

# Clio

**Clio** ("Claude insights and observations") is Anthropic's privacy-preserving, Claude-powered conversation-analysis system: a four-stage pipeline (facet extraction → semantic clustering → cluster description → multi-level hierarchy building) that converts large samples of claude.ai conversations into abstracted, aggregated topic clusters, exposing only those that clear a minimum-population threshold to authorized Trust & Safety analysts. Every pipeline stage is run by a Claude model. Founding article: [Clio: A system for privacy-preserving insights into real-world AI use](../sources/clio.md) (2024-12-12; companion paper arXiv:2412.13678).

Clio is the **methodological floor under nearly every "how is Claude used" measurement in this wiki** — the analytic substrate on which the entire conversation-derived [Anthropic Economic Index](../entities/anthropic-economic-index.md) report stream and most of the [Societal Impacts](../topics/societal-impacts.md) topic are built.

## What we know

### Pipeline (all stages Claude-driven)

1. **Facet extraction.** From each conversation, Claude pulls metadata, topic, turn count, and language ([clio](../sources/clio.md)).
2. **Semantic clustering.** Similar conversations are grouped via embedding-based clustering ([clio](../sources/clio.md)).
3. **Cluster description.** Claude generates a description for each cluster, then a separate Claude verification step re-checks the description for identifying information before any human sees it ([clio](../sources/clio.md)).
4. **Multi-level hierarchy building.** Clusters are organized into a tree so analysts can navigate from broad categories down to specific sub-uses ([clio](../sources/clio.md)).

### Privacy mechanisms

- **Automatic anonymization** of conversations on ingest ([clio](../sources/clio.md)).
- **Minimum-user / minimum-conversation thresholds** before any cluster is displayed — analysts never see clusters small enough to identify individuals ([clio](../sources/clio.md)).
- **Claude verification step** strips identifying content from cluster summaries ([clio](../sources/clio.md)).
- **Strict access controls** — analysis limited to authorized Trust & Safety personnel ([clio](../sources/clio.md)).
- **Data minimization and retention policies** ([clio](../sources/clio.md)).
- Authors note explicitly that Clio "may not catch certain kinds of private information" despite passing privacy evaluations, and that ongoing audits are required ([clio](../sources/clio.md)).

### What Clio measures (and does not)

- **Bottom-up discovery** of usage patterns *without* requiring advance knowledge of what to look for — this distinguishes Clio from query- and category-driven moderation systems ([clio](../sources/clio.md)).
- **Aggregate-level safety signals** — detects coordinated misuse and language-based evasion that survive per-conversation classifiers; surfaced an automated SEO-spam network using shared prompt structures, unauthorized-Claude-access resellers, and translation-request jailbreaks during 2024 ([clio](../sources/clio.md)).
- **r = 0.71** correlation with existing per-conversation Trust & Safety classifiers; the disagreement quadrants (Clio-only catches and classifier-only catches) are the value proposition, not the agreement ([clio](../sources/clio.md)).
- Clio observes **what users ask** and **how Claude responds**, not **what users then do** — a recurring limitation flagged across the downstream literature, with [Anthropic Interviewer](../entities/anthropic-interviewer.md) named as the proposed bridge to outcome data ([claude-personal-guidance](../sources/claude-personal-guidance.md)).

### Founding-article empirical findings (1M-conversation Claude.ai sample, Free + Pro)

- **Web / mobile application development:** >10% of conversations.
- **Teaching and learning:** >7%.
- **Business strategy and operations:** ~6%.
- A long tail of thousands of smaller clusters (dream interpretation, soccer analysis, disaster preparedness, crossword hints, Dungeons & Dragons, strawberry-counting exercises, ...).
- Spanish / Chinese / Japanese conversations show distinct topic distributions vs. the (mostly-English) baseline.
- **2024 US General Election** and the **computer use** feature rollout were among the high-stakes events Clio helped monitor ([clio](../sources/clio.md)) — the 2024-US-election application sits downstream of the deployment-policy framework first described in [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06), where Clio is the population-level monitoring layer of the Swiss cheese stack alongside the per-conversation real-time fine-tuned-Claude policy classifier. See [Election integrity](election-integrity.md).

### How Clio is reused across the wiki

Clio is the engine behind nearly every conversation-observation result tracked here. Notable downstream uses (chronological):

- **[The Anthropic Economic Index](../sources/the-anthropic-economic-index.md)** (2025-02-10) — Clio + O*NET on ~1M Claude.ai conversations gives the foundational **57% augmentation / 43% automation** anchor and the canonical five-bucket interaction taxonomy.
- **[Values in the Wild](../sources/values-wild.md)** (2025-04-21) — Clio on 700,000 Claude.ai conversations builds the [values-in-the-wild taxonomy](values-in-the-wild.md) (Practical / Epistemic / Social / Protective / Personal).
- **[Anthropic Education Report: How University Students Use Claude](../sources/anthropic-education-report-how-university-students-use-claude.md)** (2025-04-08) — Clio on `.edu`/`.ac.uk` accounts (574,740 student-relevant conversations) yields the **CS-students-7×-overrepresented** finding and the Bloom's-Taxonomy cognitive-role split.
- **[Anthropic Economic Index: AI's impact on software development](../sources/impact-software-development.md)** (2025-04-28) — Clio applied to *both* Claude.ai and Claude Code in the same week — first ingested cross-surface comparison.
- **[How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md)** (2025-06-27) — Clio on ~4.5M Free + Pro conversations gives the 2.9% / <0.5% / <0.1% [affective-conversations](affective-conversations.md) prevalence cascade.
- **[Anthropic Education Report: How Educators Use Claude](../sources/anthropic-education-report-how-educators-use-claude.md)** (2025-08-27) — Clio + O*NET on ~74,000 higher-ed conversations.
- **[Anthropic Economic Index report: Uneven geographic and enterprise AI adoption](../sources/economic-index-geography.md)** (2025-09-15) — Clio on Aug 2025 sample establishes the API-vs-Claude.ai automation split.
- **[Estimating AI productivity gains from Claude conversations](../sources/estimating-productivity-gains.md)** (2025-11-25) — Clio underlies the 100,000-conversation macro-productivity estimate (1.8 pp/yr).
- **[Disempowerment patterns in real-world AI usage](../sources/disempowerment-patterns.md)** (2026-01-28) — Clio on ~1.5M conversations classifies reality / value / action distortion + amplifying factors.
- **[Anthropic Economic Index: New building blocks for understanding AI use](../sources/anthropic-economic-index-january-2026-report.md)** (2026-01-15) — Clio supplies the conversation-side measurements behind the [economic primitives](economic-primitives.md) framework.
- **[Measuring AI agent autonomy in practice](../sources/measuring-agent-autonomy.md)** (2026-02-18) — extends the Clio-style infrastructure from chat conversations to ~998,481 public-API tool calls and Claude Code session telemetry — first ingested *agent-deployment* application of the methodology.
- **[Anthropic Education Report: The AI Fluency Index](../sources/ai-fluency-index.md)** (2026-02-23) — Clio on 9,830 Claude.ai conversations against the 24-behavior 4D AI Fluency Framework.
- **[How people ask Claude for personal guidance](../sources/claude-personal-guidance.md)** (2026-04-30) — Clio on ~38,000 personal-guidance conversations; sycophancy by domain.

## Sources

- **[Clio: A system for privacy-preserving insights into real-world AI use](../sources/clio.md)** (2024-12-12) — founding article; companion paper arXiv 2412.13678.
- All Clio-using downstream sources listed above.

## Related

- Topic: [Societal Impacts](../topics/societal-impacts.md)
- Topic: [Economic Research](../topics/economic-research.md)
- Entity: [Anthropic Economic Index](../entities/anthropic-economic-index.md)
- Entity: [Claude](../entities/claude.md) — Clio uses Claude as the engine of every pipeline stage; Claude.ai conversations are its primary data source.
- Concept: [Affective conversations](affective-conversations.md) — Clio-derived prevalence cascade.
- Concept: [Values-in-the-wild taxonomy](values-in-the-wild.md) — Clio-derived three-level taxonomy.
- Concept: [Disempowerment patterns](disempowerment-patterns.md) — Clio-derived classification.
- Concept: [Sycophancy](sycophancy.md) — Clio-derived per-domain measurement.
- Concept: [AI fluency (4D Framework)](ai-fluency.md) — Clio-derived behavioral scoring.
- Concept: [Constitutional Classifiers](constitutional-classifiers.md) — per-conversation safety lever; Clio is its aggregate-population complement.
