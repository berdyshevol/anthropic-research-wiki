---
type: source
title: "Anthropic Economic Index: AI's impact on software development"
slug: impact-software-development
created: 2026-05-10
updated: 2026-05-10
sources: [impact-software-development]
url: https://www.anthropic.com/research/impact-software-development
published: 2025-04-28
category: Societal Impacts
tags: [economic-research, anthropic-economic-index, claude-code, software-development]
---

# Anthropic Economic Index: AI's impact on software development

## TL;DR

AEI-branded single-domain follow-up between the second numbered [Anthropic Economic Index](../entities/anthropic-economic-index.md) report ([Insights from Claude 3.7 Sonnet](anthropic-economic-index-insights-from-claude-sonnet-3-7.md), 2025-03-27, ~1 month earlier) and the third numbered AEI release ([Uneven geographic and enterprise AI adoption](economic-index-geography.md), 2025-09-15, ~5 months later); now the **second-earliest ingested AEI cut in the wiki**, after the [Insights from Claude 3.7 Sonnet](anthropic-economic-index-insights-from-claude-sonnet-3-7.md) report. Built on ~500,000 coding-related conversations from [Claude.ai](../entities/claude.md) (Free/Pro) and [Claude](../entities/claude.md) Code over April 6–13, 2025, classified by Clio. Headline contrast: **Claude Code is 79% automation / 21% augmentation while Claude.ai is 49% / 51%** — the agentic coding tool is used to *do* software work, the chatbot to *help with* it. Web languages dominate (JavaScript + TypeScript 31%, HTML + CSS 28%) and **startups over-index on Claude Code** (32.9% vs. 25.9% on Claude.ai) while enterprise share is comparatively lower (23.8% vs. 25.9%). The earliest ingested AEI cut on coding-specific behavior, and the earliest ingested empirical Claude.ai-vs-Claude-Code surface comparison.

## Key claims

- **Surface-level automation/augmentation split.** [Claude Code](../entities/claude.md) 79/21 automation/augmentation; Claude.ai 49/51. The dominant interaction style is set by the surface, not by the task ([impact-software-development](impact-software-development.md)).
- **Within automation: Directive vs. Feedback Loop.** Directive (full task delegation) 43.8% on Claude Code vs. 27.5% on Claude.ai; Feedback Loop (env-feedback-guided completion) 35.8% on Claude Code vs. 21.3% on Claude.ai ([impact-software-development](impact-software-development.md)).
- **Web-language dominance.** JavaScript + TypeScript = **31%** of coding queries; HTML + CSS = **28%**; together ~**59%** of all coding queries. Python 14% (back-end + data); SQL 6% ([impact-software-development](impact-software-development.md)).
- **Top use-case clusters.** UI/UX Component Development ~12% of conversations; Web & Mobile App Development ~8%; software architecture/design and debugging/performance optimization also large ([impact-software-development](impact-software-development.md)).
- **Audience composition.** ~50% of conversations across both surfaces come from students, academics, personal builders, and tutorial users — early-adopter / learner skew, not exclusively professional ([impact-software-development](impact-software-development.md)).
- **Startup-over-enterprise tilt on Claude Code.** Startups 32.9% on Claude Code vs. 25.9% on Claude.ai; enterprise 23.8% on Claude Code vs. 25.9% on Claude.ai ([impact-software-development](impact-software-development.md)).
- **Software is more interactive on Claude.ai than non-software work.** Within Claude.ai, software tasks show **+18.3pp Feedback Loop and −11.2pp Directive** vs. non-software tasks ([impact-software-development](impact-software-development.md)).
- **"Vibe coding" named.** Workflow where developers describe desired outcomes in natural language and let the AI fill in implementation — flagged as an emergent category, but not deeply analyzed in this report ([impact-software-development](impact-software-development.md)).
- **Forward speculation.** Front-end and simple-UI work may be disrupted earliest; developers may shift toward higher-level design and AI-management roles; startup-first adoption may mirror past tech shifts and produce competitive advantage ([impact-software-development](impact-software-development.md)).

## Methods / setup

- **Sample.** ~500,000 coding-related conversations from Claude.ai (Free + Pro) and [Claude Code](../entities/claude.md), drawn April 6–13, 2025 ([impact-software-development](impact-software-development.md)).
- **Pipeline.** Clio (Anthropic's privacy-preserving conversation-analysis system) for clustering and category assignment ([impact-software-development](impact-software-development.md)).
- **Weighting.** Claude.ai and Claude Code conversations equally weighted in the comparison; Team / Enterprise / API traffic excluded ([impact-software-development](impact-software-development.md)).
- **Automation taxonomy.** *Directive* (full delegation, minimal interaction) and *Feedback Loop* (autonomous task completion guided by environmental feedback such as test outcomes / error messages) ([impact-software-development](impact-software-development.md)).
- **Augmentation taxonomy.** *Task Iteration* (collaborative refinement), *Learning* (knowledge acquisition), *Validation* (verification and improvement of the user's own work) ([impact-software-development](impact-software-development.md)).
- **Excluded residual.** "Could Not Classify" — 5% of Claude.ai, 2% of Claude Code — dropped from analysis ([impact-software-development](impact-software-development.md)).
- **Stated caveat.** Claude.ai's [Artifacts](../entities/claude.md) feature renders HTML and may inflate HTML's share of queries ([impact-software-development](impact-software-development.md)).

## Findings

- **Claude Code skews automated.** 79% automation / 21% augmentation. Within the automation side, Directive 43.8% (vs. 27.5% on Claude.ai) and Feedback Loop 35.8% (vs. 21.3%) — the agentic surface is heavily used for direct task performance with environmental feedback as the supervision channel ([impact-software-development](impact-software-development.md)).
- **Claude.ai is closer to balanced.** 49% automation / 51% augmentation on the chat surface — and even within Claude.ai, software tasks pull noticeably toward Feedback Loop relative to non-software work (+18.3pp Feedback Loop, −11.2pp Directive) ([impact-software-development](impact-software-development.md)).
- **Web languages dominate.** ~59% of coding queries combine JavaScript/TypeScript (31%) and HTML/CSS (28%). Python 14%; SQL 6%. UI/UX Component Development at ~12% and Web & Mobile App Development at ~8% are the two largest clusters ([impact-software-development](impact-software-development.md)).
- **Audience is mixed early-adopter.** ~50% of conversations across both surfaces come from students, academics, personal builders, or tutorial users. Startup-related work is 33% of Claude Code conversations; enterprise applications 13% ([impact-software-development](impact-software-development.md)).
- **Startup-over-enterprise tilt is stronger on Claude Code.** Startups 32.9% on Claude Code vs. 25.9% on Claude.ai; enterprise 23.8% on Claude Code vs. 25.9% on Claude.ai. Claude Code is the surface where the early-adopter / startup tilt is most visible ([impact-software-development](impact-software-development.md)).
- **Software is interactive even when delegated.** The +18.3pp Feedback Loop / −11.2pp Directive shift between software and non-software Claude.ai work is the report's strongest within-surface signal that software work is genuinely more iterative than other domains using the same product ([impact-software-development](impact-software-development.md)).
- **"Vibe coding" surfaces.** Natural-language-first development is named as an emerging workflow, with implementation handled by AI; the report flags it as a category to watch but does not measure prevalence ([impact-software-development](impact-software-development.md)).

## Open questions / limitations

- **Coverage gap.** Team, Enterprise, and API traffic excluded; professional settings may show different patterns ([impact-software-development](impact-software-development.md)).
- **Single-vendor view.** Only Claude.ai and Claude Code analyzed; many developers use multiple AI coding tools ([impact-software-development](impact-software-development.md)).
- **User-classification uncertainty.** Startup vs. enterprise vs. student labels rest on educated guesses from limited context; "Could Not Classify" residuals (5% / 2%) dropped ([impact-software-development](impact-software-development.md)).
- **Self-selection bias.** Sample skews to experienced or technically adventurous early adopters ([impact-software-development](impact-software-development.md)).
- **Outcome blindness.** The study measures *what is delegated*, not *how the output is used* downstream, nor productivity or code-quality effects ([impact-software-development](impact-software-development.md)).
- **Window effects.** A one-week April 2025 snapshot may miss sprint or release cycles ([impact-software-development](impact-software-development.md)).
- **Boundary blur.** As agentic tools advance, the automation-vs-augmentation distinction becomes harder to draw — the report flags this as a methodological constraint going forward ([impact-software-development](impact-software-development.md)).
- **Forward uncertainty.** Whether "Feedback Loop" human involvement persists as capability scales; whether developers shift wholesale to managing AI; which sub-roles will disappear; whether AI-coding gains accelerate AI research itself ([impact-software-development](impact-software-development.md)).

## Connections

- **Earliest ingested [Anthropic Economic Index](../entities/anthropic-economic-index.md) report.** This 2025-04-28 release pre-dates the previously-earliest ingested AEI cut ([Uneven geographic and enterprise AI adoption](economic-index-geography.md), 2025-09-15) by ~5 months and supplies a coding-specific view that the geography report does not. The 79/21 Claude Code automation/augmentation reading is the earliest ingested concrete number on the agentic surface — predating the Aug 2025 baseline (49.1% / 47% on Claude.ai) that the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) compares Nov 2025 against.
- **First ingested empirical Claude.ai-vs-Claude-Code split.** Until now the wiki has had Claude.ai-only AEI reads (e.g. [Uneven geographic and enterprise AI adoption](economic-index-geography.md)) and Claude-Code-only behavioral reads (e.g. [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md)). This report sits at the intersection: the same Clio pipeline applied to both surfaces in the same week.
- **Methodology lineage.** Same automation/augmentation framing the AEI uses throughout — see [How Australia Uses Claude](how-australia-uses-claude.md), [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md), [Labor market impacts of AI](labor-market-impacts.md), [Anthropic Economic Index: New building blocks for understanding AI use](anthropic-economic-index-january-2026-report.md). This report is the earliest ingested instance applying that framing to a single occupational domain.
- **Claude Code as a product.** Earliest ingested large-scale empirical look at [Claude Code](../entities/claude.md) usage; the agent-deployment counterpart [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md) (2026-02-18) extends this measurement regime to ~998,481 public-API tool calls plus full Claude Code session telemetry — the 79% automation reading here is consistent with the later "auto-approval rises 20% → 40%+ with experience" arc, but on a different cohort and a different week.
- **Software-skill-formation counterpart.** [How AI assistance impacts the formation of coding skills](ai-assistance-coding-skills.md) (2026-01-29) and [How AI is transforming work at Anthropic](how-ai-is-transforming-work-at-anthropic.md) (2025-12-02) supply the *user-skill* and *internal-engineer* counterparts to this report's *external aggregate* view: they ask what happens to the developer and to engineering teams when automation share rises.
- **"Vibe coding" cousin.** [Vibe physics: The AI grad student](vibe-physics.md) (2026-03-23) names the same natural-language-first / AI-handles-implementation workflow in theoretical physics — both name a category where the human directs intent and the AI handles the medium.
- **Aggregate-software-share echo in later AEI work.** Software developers are the largest single contributor (19%) to the macro labor-productivity-growth estimate in [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md) (2025-11-25); this report's coding-only Clio cut is the methodological predecessor of that occupational decomposition.
