---
url: https://www.anthropic.com/research/labor-market-impacts
title: "Labor market impacts of AI: A new measure and early evidence"
published: 2026-03-05
fetched: 2026-05-10
category: Economic Research
authors: Maxim Massenkoff, Peter McCrory (with 20+ acknowledged contributors)
---

# Labor Market Impacts of AI: A New Measure and Early Evidence

## TL;DR

This research introduces "observed exposure," a metric combining theoretical LLM capability with real-world usage data to measure occupational vulnerability to AI automation. Despite significant theoretical AI potential, actual adoption remains limited. Early evidence shows minimal unemployment impacts for highly exposed workers since late 2022, though hiring of young workers (22–25) into exposed fields may be slowing by ~14%.

## Key Claims

- A new "observed exposure" measure better predicts labor market impacts than theoretical capability alone.
- AI adoption remains far below theoretical potential across most occupations.
- Higher-exposed occupations project slower employment growth through 2034 (per BLS).
- Exposed workers tend to be older, female, more educated, and higher-paid than unexposed peers.
- No systematic increase in unemployment for highly exposed workers since late 2022.
- Tentative evidence: hiring of younger workers (22–25) into exposed occupations has slowed by ~14% (barely statistically significant).

## Methods / Setup

Three data sources combined:
- **O*NET database**: Task inventories for ~800 US occupations.
- **Anthropic Economic Index**: Real-world Claude usage patterns.
- **Eloundou et al. (2023)**: Theoretical LLM capability scores (β metric).

The "observed exposure" measure weights tasks by:
- Theoretical feasibility
- Work-related usage frequency
- Automation vs. augmentation patterns
- Task share within occupations

Analysis: Difference-in-differences comparisons of unemployment and job-finding rates between high-exposure and low-exposure worker groups, using Current Population Survey data 2016–2026.

## Findings

### Occupational coverage
- Computer Programmers: 75% observed exposure
- Customer Service Representatives: high exposure
- Data Entry Keyers: 67% observed exposure
- ~30% of workers have zero coverage (cooks, mechanics, lifeguards, bartenders, etc.)

### Theoretical vs. observed exposure
- Computer & Math occupations: theoretical 94%, observed 33%.
- Office & Admin occupations: theoretical 90%.
- Claude usage concentrated where theoretical β is high: 97% of work-related usage in β≥0.5 tasks; 68% in β=1 tasks; only 3% in β=0 tasks.

### Correlation with BLS projections
- 10pp increase in coverage → 0.6pp decrease in BLS projected growth (2024–2034).
- This relationship only appears with observed exposure data, not theoretical measures alone.

### Worker demographics (pre-ChatGPT, Aug–Oct 2022)
- +16pp female in exposed vs. unexposed groups
- +11pp white in exposed groups
- ~2× proportion of Asian workers
- 47% higher average earnings
- Graduate degree share: 17.4% (exposed) vs. 4.5% (unexposed)

### Employment outcomes
- Unemployment-rate gap between exposed and unexposed groups: no significant change post-ChatGPT.
- Young worker (22–25) job-finding rates in exposed occupations dropped ~0.5pp absolute relative to unexposed fields.
- Pooled estimate: 14% relative reduction in job-finding rate for young workers in exposed occupations post-ChatGPT (barely statistically significant).

## Open Questions / Limitations

- Which coverage threshold signals actual displacement risk remains unclear; paper centers analysis on top quartile as exploratory.
- Usage data covers only Anthropic's Claude platform; broader AI adoption patterns may differ.
- Eloundou et al. capability scores reflect early-2023 LLM capabilities; may be outdated.
- Young-worker job transitions may be more vulnerable to survey mismeasurement.
- Authors acknowledge their framework "won't capture every channel" through which AI reshapes labor markets.
- Alternative explanations for slowed young-worker hiring: workers staying in current jobs, pursuing education, job transitions, survey error.
- Timeline too short (since Nov 2022) to detect gradual displacement patterns.
- Framework can detect differential unemployment increases on "the order of 1 percentage point"; "merely a ballpark estimate."

## Named Concepts, Products, Datasets

**Products / services:** Claude; Anthropic Economic Index.

**Datasets:** O*NET; Current Population Survey (CPS); BLS Employment Projections 2024–2034; ADP payroll data; Burning Glass / Lightcast job postings; Revelio labor market data.

**Concepts / methods:** Observed exposure (new); β metric (Eloundou et al. 2023); difference-in-differences; task-based exposure analysis; O-ring model.

**Historical / comparative references:** Offshorability (Blinder et al. 2009); industrial robot adoption (Graetz & Michaels 2018; Acemoglu & Restrepo 2020); China trade shock (Autor et al. 2013).

## Numerical Results

| Metric | Value |
|---|---|
| Claude usage in theoretically feasible tasks (β≥0.5) | 97% |
| Claude usage in β=1 tasks | 68% |
| Claude usage in β=0 tasks | 3% |
| Computer & Math theoretical exposure | 94% |
| Office & Admin theoretical exposure | 90% |
| Computer & Math observed exposure | 33% |
| Workers with zero coverage | ~30% |
| Earnings premium (exposed vs. unexposed) | +47% |
| Graduate-degree share (exposed vs. unexposed) | 17.4% vs. 4.5% |
| BLS growth projection per +10pp coverage | −0.6pp |
| Female (exposed vs. unexposed) | +16pp |
| White (exposed vs. unexposed) | +11pp |
| Asian (exposed vs. unexposed) | ~2× proportion |
| Detectable unemployment differential | ~1pp |
| Young-worker job-finding decline in exposed fields | ~0.5pp absolute; ~14% relative |
| Post-ChatGPT unemployment-gap change | indistinguishable from zero |
| Time period analyzed | 2016–2026 |
| US occupations in O*NET | ~800 |
