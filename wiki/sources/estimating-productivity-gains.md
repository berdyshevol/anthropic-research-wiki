---
type: source
title: Estimating AI productivity gains from Claude conversations
slug: estimating-productivity-gains
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/estimating-productivity-gains
published: 2025-11-25
fetched: 2026-05-10
category: Economic Research
authors: [Alex Tamkin, Peter McCrory]
sources: [estimating-productivity-gains]
tags: [economic-research, productivity, anthropic-economic-index, claude]
---

# Estimating AI productivity gains from Claude conversations

## TL;DR

[Tamkin and McCrory (2025)](https://www.anthropic.com/research/estimating-productivity-gains) is the first ingested Anthropic macro labor-productivity estimate built directly from observed Claude.ai usage. On a 100,000-conversation [Claude.ai](../entities/claude.md) sample, [Claude](../entities/claude.md) estimated each task's no-AI completion time and time spent in-conversation; the median per-task time savings is **81%** (range 50–95%) on tasks that would otherwise take **1.4 hours on average** at **~$54 in professional labor per conversation**. Aggregated under Hulten's theorem and weighted by [Anthropic Economic Index](../entities/anthropic-economic-index.md) usage shares, the central extrapolation is **1.8 pp/yr US labor-productivity growth** over a decade — "roughly double recent growth rates." The paper is the conceptual predecessor to the **success-rate-adjusted** macro estimate later published in the January 2026 [economic-primitives](../concepts/economic-primitives.md) report (1.0–1.2 pp/yr; 0.6–0.9 pp/yr at task-complementarity CES σ = 0.5).

## Key claims

- **Median time savings of 81% across tasks**, range 50–95%; healthcare assistance ≈ 90%, hardware troubleshooting ≈ 56% ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Estimated tasks would take professionals 1.4 hours on average without AI**; management (2.0 hrs) and legal (1.8 hrs) longest; food preparation, installation, transportation shortest (0.3–0.5 hrs) ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Average task = $54 in professional-labor-equivalent per conversation** ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Central macro extrapolation: 1.8 pp/yr US labor-productivity growth** (implying ≈ 1.08 pp/yr TFP growth) over a decade — "roughly double recent growth rates" ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Software developers account for 19% of the estimated productivity contribution**; managers 6%, marketing specialists 5%, customer service representatives 4%, teachers 3% ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Self-consistency of Claude time estimates is high** (r = 0.89–0.93 across prompt rephrasings); cross-validated against **1,000 JIRA software-development tasks** (Claude ρ = 0.44 vs. developer self-estimates ρ = 0.50 against ground truth) ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Caveat — RCTs show smaller effects.** Randomized controlled trials in the literature have found **14% to 56% time savings**, smaller than the 81% conversation-derived median; the paper attributes the gap to either uncounted validation/iteration time outside the conversation or the older models used in those RCTs ([estimating-productivity-gains](estimating-productivity-gains.md)).

## Methods / setup

- **Sample.** 100,000 anonymized [Claude.ai](../entities/claude.md) conversations, classified under the **O*NET occupational task taxonomy** using Anthropic's privacy-preserving Clio analysis system ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Time-savings construction (per-task).**
  1. [Claude](../entities/claude.md) estimates the hours required to complete the task **without AI assistance**.
  2. Conversation-clock time is measured directly.
  3. **Time savings = 1 − (time_with_AI / time_without_AI).**
- **Validation.**
  - **Self-consistency:** prompt-rephrasing tests show r = 0.89–0.93.
  - **External benchmarking:** 1,000 JIRA software-engineering tasks with ground-truth durations. Claude's estimates ρ = 0.44 vs. developer self-estimates ρ = 0.50 — Claude is "modestly less accurate than the humans who actually did the work." Both Claude and developer estimates are *compressed* (under-estimate short tasks, over-estimate long tasks) ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Macro aggregation.** Per-task gains aggregated under **Hulten's theorem**, weighted by occupational wage-bill share (BLS Occupational Employment and Wage Statistics) and per-task time allocation. Treats current usage patterns as a snapshot and projects them forward under the assumption of universal adoption within ten years and unchanged model capabilities ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Macro outputs.** Central case 1.8 pp/yr labor-productivity growth → 1.08 pp/yr TFP growth, "roughly double recent growth rates" ([estimating-productivity-gains](estimating-productivity-gains.md)).

## Findings

- **Time savings is the dominant productivity channel in current usage.** The 81% median per-task time savings, attached to ~$54 in equivalent professional-labor cost per conversation and 1.4-hour average task duration, gives the macro estimate its central value before any successor adjustments ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Productivity gains are unevenly concentrated across occupations.** Software developers contribute 19% of the estimated total gain — much more than their share of the labor force — and the long tail is led by managers, marketing specialists, customer service representatives, and teachers. This is the conversation-derived complement to the AEI's [observed-exposure](../concepts/observed-exposure.md) finding that **97% of work-related Claude usage is in tasks with capability score β ≥ 0.5** ([labor-market-impacts](labor-market-impacts.md)), and to the [india-brief-economic-index](india-brief-economic-index.md) finding that India's classified usage is 45.2% software-related — "the highest country share globally."
- **Self-report and conversation-derived time-savings estimates are larger than experimental ones.** Anthropic explicitly contrasts the 81% median against RCT-derived 14–56% time savings and flags that the conversation method **cannot account for time spent validating Claude's output outside the chat window** — i.e., the 81% is a *workflow-time-saved* estimate, not a *total-task-completion-time-saved* estimate ([estimating-productivity-gains](estimating-productivity-gains.md)).

## Open questions / limitations

The paper itself is unusually frank about its caveats:

- **Does not capture out-of-conversation work.** "We can't account for additional time humans spend on tasks outside of their conversations with Claude, including validating the quality or accuracy of Claude's work" ([estimating-productivity-gains](estimating-productivity-gains.md)). The success-rate-adjusted Jan 2026 macro estimate operationalizes this limitation by re-weighting per-task gains by classifier-derived task success.
- **Compressed estimator behavior.** Claude's time estimates underestimate short tasks and overestimate long tasks — a calibration artifact also present in developer self-estimates ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **O*NET taxonomy gaps.** Real jobs involve tacit knowledge, relationships, and inter-task dependencies the taxonomy does not capture ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Sample-selection bias.** The 100,000-conversation sample is restricted to Claude.ai users and to tasks they brought to AI in the first place — likely skewed toward tasks where users expected high benefit ([estimating-productivity-gains](estimating-productivity-gains.md)).
- **Universal-adoption / fixed-capability extrapolation is acknowledged unrealistic.** "Seems unlikely to hold" is the paper's own characterization. Does not predict organizational restructuring, firm-level adoption dynamics, scientific-discovery effects, or production-process redesign ([estimating-productivity-gains](estimating-productivity-gains.md)).

## Connections

- **First ingested AEI macro-productivity estimate (chronologically).** This is the conceptual predecessor of the macro estimate in [Anthropic Economic Index: New building blocks for understanding AI use](anthropic-economic-index-january-2026-report.md): 1.0–1.2 pp/yr (success-rate-adjusted) / 0.6–0.9 pp/yr (CES σ = 0.5). The headline gap (1.8 → 1.0–1.2 pp/yr) is essentially the **success-rate adjustment** introduced via the [economic-primitives](../concepts/economic-primitives.md) framework two months later, with co-author Peter McCrory continuing across both reports.
- **First ingested objective-outcome counterpart.** [Massenkoff and McCrory (2026)](labor-market-impacts.md) — published 2026-03-05, also co-authored by McCrory — defines [observed-exposure](../concepts/observed-exposure.md) on the same Claude.ai usage data and reports **no detectable post-ChatGPT unemployment divergence** between high- and low-exposure CPS workers, only a tentative young-worker hiring slowdown. The two papers together set up the wiki's recurring **subjective–objective gap** in AEI measurement.
- **Survey-side complement.** [What 81,000 people told us about the economics of AI](81k-economics.md) (2026-04-22) reports mean self-rated productivity 5.1/7 with U-shaped speedup-vs-threat curve; the Tamkin–McCrory conversation-derived methodology is the conversation-side anchor that the AEI Survey program is designed to triangulate against — and the Jan 2026 primitives report is the convergence point where both methodologies are reconciled.
- **Anthropic Economic Index program.** Ingested as one of the **conversation-derived reports from Claude.ai conversation samples** — the second AEI measurement stream alongside the survey ([anthropic-economic-index](../entities/anthropic-economic-index.md)). Predates and frames the Nov 13–20, 2025 1M-conversation primitives baseline.
