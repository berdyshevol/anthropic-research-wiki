---
url: https://www.anthropic.com/news/anthropic-economic-index-insights-from-claude-sonnet-3-7
title: "Anthropic Economic Index: Insights from Claude 3.7 Sonnet"
published: 2025-03-27
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
---

# Anthropic Economic Index: Insights from Claude 3.7 Sonnet

## TL;DR

Second report from the Anthropic Economic Index. Anthropic analyzed ~1 million anonymized Claude.ai Free and Pro conversations collected over 11 days following the Claude 3.7 Sonnet launch (February–March 2025). Findings: modest share increases for coding, educational, scientific and healthcare use cases; extended thinking mode is predominantly used for technical/creative problem-solving; augmentation-to-automation ratio holds steady at ~57/43 with no occupational category showing automation dominance. The report introduces a bottom-up 630-cluster taxonomy as a complement to the O*NET-based top-down view.

## Key claims

- Since Claude 3.7 Sonnet launched, usage share rose for coding, educational, scientific, and healthcare applications.
- Computer and mathematical occupations saw the largest absolute share increase (+3%).
- Extended thinking mode is concentrated in technical/creative roles: computer & information research scientists (~10%), software developers (~8%), multimedia artists (~7%), video game designers (~6%).
- Augmentation still ~57% of usage; automation ~43% — essentially unchanged from the first report.
- Learning interactions rose from ~23% to ~28% of conversations.
- No occupational category shows automation dominating augmentation.
- Copywriters/editors lead in "task iteration" (co-writing) at ~58%; translators/interpreters lead in "directive" use; librarians lead in "learning" interactions (~56%).
- Anthropic released a first-of-its-kind bottom-up taxonomy of 630 granular usage clusters built with Clio.

## Methods / setup

- **Data:** ~1 million anonymized Claude.ai Free and Pro conversations over 11 days following the Claude 3.7 Sonnet launch (Feb–Mar 2025).
- **Taxonomy:** U.S. Department of Labor's O*NET (≈17,000 tasks) for the top-down occupational view, mapped via Clio (Anthropic's privacy-preserving analysis tool).
- **Model:** Primarily Claude 3.7 Sonnet, which became the default on Claude.ai and the mobile app.
- **Methodological deltas vs. first report:** Conversations are no longer pre-filtered for occupational relevance; Claude 3.7 Sonnet replaces Claude 3.5 Sonnet as the classifier. Comparisons to the first report (Dec 2024–Jan 2025 data) should account for this.
- **New dataset:** A 630-cluster bottom-up taxonomy with prevalence and automation/augmentation breakdowns, organized as a three-level hierarchy. Released on Hugging Face at huggingface.co/datasets/Anthropic/EconomicIndex/.

## Findings

### Overall usage distribution
- Computer and mathematical occupations: largest absolute increase (+3%).
- Education and sciences: notable percentage increases.
- Coding gains attributed plausibly to Claude 3.7 Sonnet's stronger coding benchmarks.
- Increases in education/sciences possibly reflect diffusion, novel coding applications, or unexpected capability gains.

### Extended thinking mode adoption (by occupation, share of usage)
- Computer & information research scientists: ~10%
- Software developers: ~8%
- Multimedia artists / animators: ~7%
- Video game designers: ~6%
- Characterized as "predominantly used in technical and creative problem-solving contexts."

### Augmentation vs. automation
- Overall: 57% augmentation / 43% automation — unchanged from the prior report.
- Community and Social Service tasks: ~75% augmentation (highest).
- Production and computer/mathematical occupations: closer to a 50/50 balance.
- No occupational category shows automation dominating augmentation.

### Interaction types by occupation
- **Task iteration (co-writing):** Copywriters and editors lead (~58%).
- **Directive (minimal human involvement):** Translators and interpreters among the highest.
- **Learning:** Librarians ~56%.
- **Validation and feedback loop:** Detailed figures in appendix.

### Task depth curve
- Similar shape to the first report; slight decrease in area under the curve possibly because more conversations are concentrated in coding.
- ~40% of occupations see AI usage in at least 20% of their tasks (x≈0.2, y≈0.4).

### Bottom-up taxonomy examples (illustrative clusters)
- "Help with water management systems and infrastructure projects"
- "Create physics-based simulations with interactive visualization capabilities"
- "Help me with font selection, implementation, and troubleshooting"
- "Help me create or improve job application materials"
- "Provide guidance on battery technologies and charging systems"
- "Help with time zone handling in code and databases"

## Open questions / limitations

- Authors flag that "many important questions remain about this new model capability" regarding how extended thinking mode is being used.
- The O*NET taxonomy may not match Claude.ai usage well (e.g., "fine artists" is mapped to painting/sculpture but in practice covers digital art).
- Deeper analysis of the bottom-up 630-cluster taxonomy is deferred to future work.
- The depth-of-task curve barely moved over two months — authors commit to continued monitoring rather than drawing strong conclusions.

## Named concepts / entities / products / datasets

- **Anthropic Economic Index** (AEI) — second report in the series.
- **Claude 3.7 Sonnet** — default model studied; new at time of report.
- **Claude 3.5 Sonnet** — prior model, used as comparison baseline.
- **Claude.ai** (Free and Pro tiers).
- **Clio** — privacy-preserving conversation analysis tool used to construct both the O*NET mapping and the 630-cluster bottom-up taxonomy.
- **Extended thinking mode** — Claude 3.7 Sonnet feature whose usage patterns are profiled here.
- **O\*NET** (U.S. Department of Labor) — ~17,000-task occupational taxonomy used for top-down classification.
- **Hugging Face** — hosts the released dataset (huggingface.co/datasets/Anthropic/EconomicIndex/).
- **Anthropic Economic Index first report** (Dec 2024–Jan 2025 data) — methodological reference point.

## Direct quotes worth preserving

- "Where the human and model co-write something together." (definition of task iteration)
- "Where the model completes the task with minimal human involvement." (definition of directive behavior)
- "We don't see any occupational categories where automation dominates."
- "Extended thinking mode is predominantly used in technical and creative problem-solving contexts."
- "Reveal use-cases that might be missed by top-down approaches." (rationale for bottom-up taxonomy)
- "As models continue to advance, so too must our measurement of their economic impacts."
