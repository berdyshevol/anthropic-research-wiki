---
type: source
title: "Anthropic Economic Index: Insights from Claude 3.7 Sonnet"
slug: anthropic-economic-index-insights-from-claude-sonnet-3-7
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-economic-index-insights-from-claude-sonnet-3-7]
url: https://www.anthropic.com/news/anthropic-economic-index-insights-from-claude-sonnet-3-7
published: 2025-03-27
category: Societal Impacts
tags: [economic-research, anthropic-economic-index, claude-3-7-sonnet, extended-thinking]
---

# Anthropic Economic Index: Insights from Claude 3.7 Sonnet

## TL;DR

Second [Anthropic Economic Index](../entities/anthropic-economic-index.md) report (March 27, 2025), the direct ~6-week follow-up to the **inaugural** [The Anthropic Economic Index](the-anthropic-economic-index.md) report (2025-02-10, now ingested and the chronologically earliest AEI source in the wiki) and the **second-earliest ingested AEI cut**, ahead of the [AI's impact on software development](impact-software-development.md) report (2025-04-28) by ~1 month and the [Uneven geographic and enterprise AI adoption](economic-index-geography.md) report (2025-09-15) by ~6 months. Built on **~1 million anonymized [Claude.ai](../entities/claude.md) Free + Pro conversations** drawn over 11 days following the [Claude 3.7 Sonnet](../entities/claude.md) launch (Feb–Mar 2025) and classified by [Clio](../entities/claude.md). Headline findings: usage share rose for coding, education, science, and healthcare; **extended thinking mode is concentrated in technical/creative roles** (CS researchers ~10%, software developers ~8%, multimedia artists ~7%, video game designers ~6%); the **augmentation/automation balance is unchanged at 57/43** from the first AEI report; and the report introduces a **first-of-its-kind bottom-up 630-cluster usage taxonomy** as a complement to the [O*NET](../entities/anthropic-economic-index.md)-based top-down view.

## Key claims

- Since [Claude 3.7 Sonnet](../entities/claude.md) became the default on Claude.ai and the mobile app, usage share rose for coding, educational, scientific, and healthcare applications; **computer and mathematical occupations saw the largest absolute share increase (+3 percentage points)** ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Extended thinking mode** usage is concentrated in technical and creative problem-solving roles: computer & information research scientists ~10%, software developers ~8%, multimedia artists / animators ~7%, video game designers ~6% ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Augmentation 57% / automation 43% — unchanged from the first AEI report** ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Learning interactions rose from ~23% to ~28%** of conversations ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **No occupational category shows automation dominating augmentation**; Community and Social Service tasks are the most augmentation-skewed (~75%); Production and computer/mathematical occupations are closer to a 50/50 balance ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Within the augmentation side, **copywriters and editors lead in task iteration (co-writing) at ~58%**; **translators and interpreters lead in directive (minimal-human-involvement) use**; **librarians lead in learning interactions (~56%)** ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Anthropic releases a **bottom-up taxonomy of 630 granular usage clusters** built with Clio, organized in a three-level hierarchy with prevalence and automation/augmentation breakdowns — described as a complement to the [O*NET](../entities/anthropic-economic-index.md) top-down view ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

## Methods / setup

- **Sample.** ~1,000,000 anonymized Claude.ai Free + Pro conversations drawn over 11 days following the Claude 3.7 Sonnet launch (Feb–Mar 2025) ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Top-down taxonomy.** [O*NET](../entities/anthropic-economic-index.md) (~17,000 task descriptions) mapped via [Clio](../entities/claude.md) ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Classifier model.** Claude 3.7 Sonnet (replaces Claude 3.5 Sonnet, used as classifier in the first report — flagged as a methodological delta) ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Sample-construction delta.** Conversations are no longer pre-filtered for occupational relevance the way the first AEI report filtered ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Bottom-up taxonomy.** A separate Clio-derived 630-cluster three-level hierarchy with prevalence and automation/augmentation breakdowns; released on Hugging Face at `huggingface.co/datasets/Anthropic/EconomicIndex/` ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

## Findings

### Occupational usage shifts

- **Computer and mathematical occupations: +3pp absolute share.** Largest absolute increase across the O*NET top-level categories; education and sciences also up notably ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Coding gains plausibly attributed to Claude 3.7 Sonnet's stronger coding benchmarks; education and sciences gains attributed to ongoing diffusion, novel coding applications, or unexpected capability gains ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

### Extended thinking mode adoption

- CS / information research scientists: ~10%
- Software developers: ~8%
- Multimedia artists / animators: ~7%
- Video game designers: ~6%
- Anthropic frames this as "predominantly used in technical and creative problem-solving contexts" ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

### Augmentation vs. automation

- **Overall: 57% augmentation / 43% automation — unchanged from first AEI report** ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Community and Social Service tasks: ~75% augmentation (highest).
- Production and computer/mathematical occupations: closer to 50/50.
- **No occupational category shows automation dominating augmentation** — direct quote: "We don't see any occupational categories where automation dominates" ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Learning interactions rose ~23% → ~28% of conversations ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

### Interaction types by occupation

- **Task iteration (co-writing):** Copywriters and editors lead at ~58%.
- **Directive (minimal human involvement):** Translators and interpreters among the highest.
- **Learning:** Librarians at ~56%.
- **Validation and feedback loop:** Reported in the appendix ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

### Task depth curve

- Curve shape similar to the first AEI report; slight reduction in area-under-curve possibly because more conversations are concentrated in coding ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- ~40% of occupations see Claude usage in at least 20% of their tasks (x ≈ 0.2, y ≈ 0.4) ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

### Bottom-up taxonomy (illustrative clusters)

- "Help with water management systems and infrastructure projects"
- "Create physics-based simulations with interactive visualization capabilities"
- "Help me with font selection, implementation, and troubleshooting"
- "Help me create or improve job application materials"
- "Provide guidance on battery technologies and charging systems"
- "Help with time zone handling in code and databases"

These clusters illustrate use-cases that the [O*NET](../entities/anthropic-economic-index.md)-derived top-down view does not surface cleanly. Anthropic's framing: "Reveal use-cases that might be missed by top-down approaches" ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

## Open questions / limitations

- "Many important questions remain about this new model capability" — referring to *how* extended thinking mode is being used, not just by whom ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- The [O*NET](../entities/anthropic-economic-index.md) taxonomy may not match Claude.ai usage cleanly — Anthropic flags "fine artists" as labeled for painting/sculpture but in practice covering digital art ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- Deeper analysis of the new bottom-up 630-cluster taxonomy is deferred to future work ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- The depth-of-task curve barely moved over two months — authors commit to continued monitoring rather than drawing strong conclusions ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Methodological discontinuity with the first AEI report.** No occupational pre-filtering and a new classifier model — comparisons to the first report carry a partial methodological gap ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).

## Connections

- **Predecessor in the AEI series.** This is the **second AEI report**, the direct ~6-week follow-up to the **inaugural** [The Anthropic Economic Index](the-anthropic-economic-index.md) report (2025-02-10, now ingested). The third numbered AEI release is the [Sept 2025 geography report](economic-index-geography.md), which establishes the **Aug 2025 baseline** that later reports compare against. Between this report and the geography report sits the AEI-branded single-domain follow-up [AI's impact on software development](impact-software-development.md) (2025-04-28), which applies the same Clio pipeline to both Claude.ai and Claude Code over April 6–13, 2025.
- **Second-earliest ingested AEI cut.** Behind the [inaugural report](the-anthropic-economic-index.md) (2025-02-10) by ~6 weeks; ahead of [impact-software-development](impact-software-development.md) (2025-04-28) by ~1 month.
- **57/43 augmentation/automation baseline — confirms the inaugural anchor.** The 57% augmentation / 43% automation split on this Feb–Mar 2025 sample is **unchanged from the inaugural [The Anthropic Economic Index](the-anthropic-economic-index.md) report** on Dec 2024–Jan 2025 data, validating the headline number across the AEI program's first two windows; the [Sept 2025 geography report](economic-index-geography.md) records the first crossover into automation dominance (49.1% / 47%) on the Aug 2025 sample, and the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) records a partial reversal back to augmentation 52% / automation 45% on the Nov 2025 sample. The comparable Claude.ai-only number from [impact-software-development](impact-software-development.md) (April 2025 sample) is 49% automation / 51% augmentation, but that is a software-task-only slice and so not directly comparable to the 57/43 all-occupations headline here.
- **Earliest ingested AEI extended-thinking-mode usage profile.** The role-by-role breakdown (CS researchers ~10%, software developers ~8%, multimedia artists ~7%, video game designers ~6%) is the wiki's earliest ingested measurement of how a specific Claude reasoning feature is taken up by occupation.
- **Bottom-up 630-cluster taxonomy.** Anthropic's first ingested bottom-up classification of Claude.ai usage. Predecessor of the [economic primitives](../concepts/economic-primitives.md) framework introduced in the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) (~10 months later) and complementary to the O*NET top-down view used throughout the AEI series.
- **Earliest ingested mention of "learning" as a distinct interaction class on Claude.ai.** Learning rose 23% → 28%; the [Anthropic Education Report: How University Students Use Claude](anthropic-education-report-how-university-students-use-claude.md) (2025-04-08) follows ~12 days later with the founding occupational deep-cut on student-side cognitive delegation under the same Clio infrastructure.
- **Sample window.** ~11 days post-Claude-3.7-Sonnet launch — a different baseline window than the [Aug 2025 geography sample](economic-index-geography.md), the [Nov 13–20, 2025 primitives sample](anthropic-economic-index-january-2026-report.md), and the [Feb 2026 Australia/Learning-Curves sample](how-australia-uses-claude.md). Comparisons across reports must respect the sample-window deltas.
