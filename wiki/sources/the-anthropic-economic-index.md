---
type: source
title: The Anthropic Economic Index
slug: the-anthropic-economic-index
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/the-anthropic-economic-index
published: 2025-02-10
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
sources: [the-anthropic-economic-index]
tags: [economic-research, societal-impacts, anthropic-economic-index, clio, augmentation-automation]
---

# The Anthropic Economic Index

The **inaugural** [Anthropic Economic Index](../entities/anthropic-economic-index.md) (AEI) report — the **chronologically earliest ingested AEI source in the wiki** and the launch of the program. Anthropic's first published attempt to measure AI's effect on labor markets via observed Claude.ai conversations rather than surveys or theoretical projections. Establishes the canonical augmentation/automation taxonomy and the 57% / 43% baseline that every subsequent AEI report measures change against.

## TL;DR

Anthropic launched the Economic Index with a ~1-million-conversation [Claude.ai](../entities/claude.md) sample classified by **Clio** against the U.S. Department of Labor's **O*NET** task taxonomy (~20,000 work-related tasks). Headline split: **57% augmentation / 43% automation**, with augmentation broken into Task Iteration / Learning / Validation and automation into Directive / Feedback Loop. Concentration is the dominant adoption pattern: ~4% of occupations use AI on three-quarters of their tasks, ~36% on at least a quarter; **Computer & Mathematical roles are 37.2% of conversations vs. 3.4% of the workforce**, mid-to-high earners dominate, and lowest- and highest-wage occupations show minimal use. Dataset released on Hugging Face; companion paper at arXiv 2503.04761.

## Key claims

- AI use on Claude.ai leans **augmentation (57%)** over **automation (43%)** — the first ingested numerical anchor for the all-occupations Claude.ai augmentation/automation split, the value subsequent reports compare *change* against ([the-anthropic-economic-index](the-anthropic-economic-index.md)).
- Adoption is **concentrated, not comprehensive**: ~4% of occupations use AI for ≥75% of their tasks; ~36% for ≥25% ([the-anthropic-economic-index](the-anthropic-economic-index.md)).
- **Computer & Mathematical roles dominate** (37.2% of conversations vs. 3.4% of US workforce — ~11× over-representation); **Arts/Design/Media** is also heavily over-represented (10.3% vs. 1.4%); manual-labor categories (Farming/Fishing/Forestry 0.1%) are nearly absent ([the-anthropic-economic-index](the-anthropic-economic-index.md)).
- **Wage-pattern claim**: mid-to-high-earning roles (computer programmers, copywriters) show heaviest AI use; lowest- and highest-wage occupations both show minimal adoption ([the-anthropic-economic-index](the-anthropic-economic-index.md)).
- Augmentation breaks down into **Task Iteration 31.3% / Learning 23.3% / Validation 2.8%**; Automation breaks down into **Directive 27.8% / Feedback Loop 14.8%** — the **canonical five-bucket interaction taxonomy** that subsequent AEI reports continue to use ([the-anthropic-economic-index](the-anthropic-economic-index.md)).
- The classifier-derived dataset is released openly on **Hugging Face** ([the-anthropic-economic-index](the-anthropic-economic-index.md)). The accompanying research paper is arXiv 2503.04761.

## Methods / setup

- **Sample.** ~1,000,000 anonymized Claude.ai conversations.
- **Pipeline.** **Clio**, Anthropic's automated privacy-preserving conversation-analysis system, applied to classify each conversation against the **O*NET** taxonomy of ~20,000 work-related tasks maintained by the U.S. Department of Labor.
- **Output.** Each conversation is mapped to (i) an O*NET-anchored occupational task and (ii) an **augmentation vs. automation** label with five sub-buckets: Task Iteration, Learning, and Validation under augmentation; Directive and Feedback Loop under automation.
- **Release artifact.** Classifier outputs released on Hugging Face; companion arXiv paper.

This pipeline is the **methodological ancestor** of every subsequent conversation-derived AEI report. The [March 2025 second report](anthropic-economic-index-insights-from-claude-sonnet-3-7.md) reuses the pipeline with Claude 3.7 Sonnet replacing Claude 3.5 Sonnet as the classifier and drops occupational pre-filtering. The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) generalizes the single "task category" axis into six **[economic primitives](../concepts/economic-primitives.md)** (task category + complexity, human/AI skill, use case, AI autonomy, task success).

## Findings

### Occupational distribution (% of conversations)

| Category | % conversations | % workforce | Over-/under-representation |
|---|---|---|---|
| Computer & Mathematical | 37.2% | 3.4% | ~11× |
| Arts, Design & Media | 10.3% | 1.4% | ~7× |
| Education & Library | 9.3% | — | — |
| Office & Administrative | 7.9% | — | — |
| Life Sciences | 6.4% | — | — |
| Business & Financial | 5.9% | — | — |
| Farming/Fishing/Forestry | 0.1% | — | near-zero |

### Augmentation vs. automation split

- **Augmentation 57%** — Task Iteration **31.3%**, Learning **23.3%**, Validation **2.8%**
- **Automation 43%** — Directive **27.8%**, Feedback Loop **14.8%**

### Adoption depth

- ~4% of occupations use AI across ≥75% of their tasks
- ~36% use AI on ≥25% of their tasks

### Wage profile

Mid-to-high earning positions (named examples: computer programmers, copywriters) show the heaviest AI use; lowest-wage and highest-wage occupations both show minimal adoption.

## Open questions / limitations

The article explicitly flags:

- **Cannot confirm work-vs-personal use.** Conversations cannot be definitively attributed to occupational tasks vs. personal projects.
- **Sample restricted to Claude.ai Free + Pro.** API and Enterprise traffic excluded.
- **No image generation.** The classifier is text-only.
- **Possible misclassification.** Conversations may be assigned to wrong occupational categories.
- **Coding likely overrepresented.** Anthropic's marketing emphasis on coding may skew the sample beyond the underlying user base.

## Connections

- **Foundational predecessor of every other ingested AEI source.** Specifically the second AEI report ([Insights from Claude 3.7 Sonnet](anthropic-economic-index-insights-from-claude-sonnet-3-7.md), 2025-03-27) — built on the same Clio + O*NET pipeline with Claude 3.7 Sonnet replacing 3.5 Sonnet as the classifier and no occupational pre-filtering, reporting **57% / 43% unchanged from this inaugural report** (the value the wiki's "earliest ingested anchor for the Claude.ai augmentation/automation split" claim is now grounded on this article rather than the March 2025 follow-up).
- **Aug 2025 baseline divergence.** The [Sep 2025 third AEI report](economic-index-geography.md) measures the same Claude.ai split at **49.1% automation / 47% augmentation** — the first crossover, with directive automation rising from 27% (Dec 2024 — implicitly this report's window) to 39% (Sep 2025). The Dec 2024 → Sep 2025 anchor pairs this inaugural report with the Sep 2025 report as the two endpoints of a documented seven-month automation rise.
- **Nov 2025 reversal.** The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) reports a partial reversal back toward augmentation (52% augmented / 45% automated; directive 32%) on its Nov 2025 sample.
- **Methodological successor.** The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) generalizes this report's single "task category" classification into six **[economic primitives](../concepts/economic-primitives.md)**.
- **Survey complement.** The [April 2026 Anthropic Economic Index Survey](economic-index-survey-announcement.md) launched the program's second measurement stream — first-hand survey responses via [Anthropic Interviewer](../entities/anthropic-interviewer.md) — explicitly framed as complement to the conversation-derived stream this report inaugurates ([economic-index-survey-announcement](economic-index-survey-announcement.md)).
- **Software-domain follow-up.** The [April 2025 single-domain follow-up](impact-software-development.md) applies the same pipeline to both Claude.ai and Claude Code in the same week (April 6–13 2025) and supplies the wiki's first empirical Claude.ai-vs-Claude-Code surface comparison.
- **Outward-facing-policy descendant.** The [October 2025 economic-policy proposals piece](economic-policy-responses.md) cites AEI evidence (the directive-automation surge anchored by this report's Dec 2024 baseline) as the empirical premise for its nine policy proposals.
- **Productivity-arc anchor.** The [Tamkin and McCrory (Nov 2025)](estimating-productivity-gains.md) macro-productivity paper and the [Jan 2026 primitives report's](anthropic-economic-index-january-2026-report.md) success-rate-adjusted refinement both build on the Clio + O*NET infrastructure first deployed here.
