---
type: source
title: "How Australia Uses Claude: Findings from the Anthropic Economic Index"
slug: how-australia-uses-claude
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/how-australia-uses-claude
published: 2026-03-31
category: Economic Research
authors: Peter McCrory
sources: [how-australia-uses-claude, anthropic-economic-index-january-2026-report]
tags: [economic-research, anthropic-economic-index, country-brief, australia, anthropic-ai-usage-index]
---

# How Australia Uses Claude: Findings from the Anthropic Economic Index

## TL;DR

Country brief from the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program: a 1-million-conversation February 2026 sample of [Claude](../entities/claude.md).ai usage finds Australia accounts for **1.6%** of global Claude.ai traffic against ~0.4% of the global working-age population — a roughly **4× per-capita adoption multiplier**. Adoption is uneven inside the country (NSW + Victoria carry it; mining/agriculture-heavy states lag) and the workforce-mix story explains more than aggregate income. Use-case mix mirrors other wealthy English-speaking economies: ~46% work / 7% coursework / 47% personal, with a noticeably *lower* coding share (13.5% vs. 16.8% global) compensated by management, administrative, and personal-life-management work ([how-australia-uses-claude](how-australia-uses-claude.md)).

## Key claims

- **Australia is the 11th-largest country source of Claude.ai traffic and the 7th-most-intense per-capita adopter.** 1.6% of global Claude.ai traffic; **Anthropic AI Usage Index (AUI) of 4.1**, behind Singapore, Israel, Luxembourg, Switzerland, the United States, and Canada ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **State-level adoption is concentrated.** NSW (37.2%) + Victoria (30.8%) = ~68% of Australian Claude.ai traffic; only those two states have AUI > 1.0 (1.19–1.20). Mining-heavy WA/NT and small-population Tasmania all sit below 1.0 ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Aggregate state income does *not* predict adoption inside Australia.** High-GSP WA and NT show low AUI; slightly-below-average-income NSW and Victoria lead. The author attributes this to **workforce composition**, not aggregate wealth — breaking the cross-country income/adoption pattern when applied within one country ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Use-case mix matches the Anglosphere.** 46% work / 7% coursework / 47% personal — typical for high-adoption, high-income, English-speaking markets (lower-adoption countries show 14–21% coursework) ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Prompt sophistication is high; task durations are short.** Australian prompts require ~11.9 years of schooling to understand (above global median); tasks would take **2.7 hours** for a professional without AI vs. **3.3 hours** globally — a profile of "delegate relatively simple tasks that still require sophisticated understanding" ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **AI autonomy score 3.38 / 5** — collaborative rather than delegated, similar to other Anglosphere countries ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Coding is under-represented; admin/management is over-represented vs. global.** Top-100-task occupational mix vs. global: Computer & Mathematical −8.0pp, Management +2.3pp, Office & Administrative Support +1.3pp, Educational Instruction −2.7pp. Anglosphere peers compensate for the coding gap with more *educational* tasks; Australia compensates with more *management/admin* ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Task diversity is broader than global.** Top 100 tasks cover **47.3%** of Australian classified usage vs. **52.3%** globally ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Most over-represented request clusters vs. global:** personal life management (+1.9pp), health & well-being support (+1.8pp), workplace correspondence (+1.7pp), business documents (+1.6pp), financial guidance (+1.3pp). Most under-represented: general coding assistance (13.5% vs. 16.8%, −3.3pp) and document translation (English-dominant market) ([how-australia-uses-claude](how-australia-uses-claude.md)).

## Methods / setup

- **Dataset.** 1,000,000 conversations sampled from [Claude](../entities/claude.md).ai in February 2026 ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Headline metric: [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md).** Per-capita Claude.ai usage relative to working-age population. AUI = 1.0 means a country/region's share of Claude.ai traffic equals its share of the global working-age workforce; AUI > 1.0 means above-expected adoption ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Occupational classification.** O*NET task taxonomy (US Department of Labor) plus SOC major groups (US Bureau of Labor Statistics) for occupational aggregation. Request clusters classify usage patterns ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Comparison groups.** Anglosphere peers (USA, UK, Canada, New Zealand, Ireland), high-adoption economies (AUI > 1, ≥200 conversations), and the global sample ([how-australia-uses-claude](how-australia-uses-claude.md)).
- **Population denominators.** ABS Estimated Resident Population (June quarter 2025); ABS Australian National Accounts: State Accounts (2024–25) for state income ([how-australia-uses-claude](how-australia-uses-claude.md)).

## Findings

### Global positioning

- Australia: **1.6% of global Claude.ai traffic** vs. ~0.4% of the global working-age population — **AUI ≈ 4.1**, the 7th-highest per-capita ranking ([how-australia-uses-claude](how-australia-uses-claude.md)).
- Higher per-capita than Australia: Singapore, Israel, Luxembourg, Switzerland, United States, Canada ([how-australia-uses-claude](how-australia-uses-claude.md)).

### Geographic distribution within Australia

| State / Territory | Share of AU traffic | AUI |
| --- | --- | --- |
| New South Wales | 37.2% | ~1.19 |
| Victoria | 30.8% | ~1.20 |
| Queensland | 17.7% | <1.0 |
| Western Australia | 7.6% | 0.68 |
| South Australia | 4.6% | <1.0 |
| Australian Capital Territory | 1.4% | <1.0 |
| Tasmania | 0.6% | 0.32 |
| Northern Territory | 0.1% | 0.12 |

([how-australia-uses-claude](how-australia-uses-claude.md))

The income/adoption decoupling at the state level is the headline structural finding: WA and NT have high gross state product per capita yet very low AUI, while NSW and Victoria — slightly below national average GSP per capita — lead. The author attributes this to workforce composition rather than wealth.

### Use-case mix

- **Work: 46%** — Anglosphere median.
- **Coursework: 7%** — toward the low end (lower-adoption countries: 14–21%).
- **Personal: 47%** — near top of distribution; consistent with high-income economies ([how-australia-uses-claude](how-australia-uses-claude.md)).

### Task complexity, duration, and autonomy

- Prompt sophistication: **~11.9 years of schooling required to understand** (above global median).
- Task duration without AI: **~2.7 hours** vs. **~3.3 hours** globally — about 20% shorter tasks.
- AI autonomy: **3.38 / 5** (collaborative rather than delegated); similar to other Anglosphere countries ([how-australia-uses-claude](how-australia-uses-claude.md)).

### Task diversity and occupational mix

- **Concentration:** Top 100 tasks cover **47.3%** of Australian classified usage vs. **52.3%** globally — broader task distribution.
- **Occupational deltas vs. global top-100 mix:**
  - Computer & Mathematical: **−8.0pp** (Anglosphere average: −8.9pp)
  - Management: **+2.3pp** (Anglosphere: +1.2pp)
  - Office & Administrative Support: **+1.3pp** (Anglosphere: +0.1pp)
  - Life, Physical, Social Sciences: **+1.3pp**
  - Educational Instruction: **−2.7pp** (Anglosphere: +1.6pp)

The Anglosphere-vs-Australia divergence: peers compensate for the coding gap with educational tasks, while Australia compensates with management and administrative work ([how-australia-uses-claude](how-australia-uses-claude.md)).

### Request clusters

- **Most under-represented vs. global:** general coding assistance (13.5% vs. 16.8%, −3.3pp); document translation (English-dominant market).
- **Most over-represented vs. global:** personal life management (+1.9pp), health & well-being support (+1.8pp), workplace correspondence (+1.7pp), business documents (+1.6pp), financial guidance (+1.3pp) ([how-australia-uses-claude](how-australia-uses-claude.md)).

The article reads the over-representation pattern as: Australia's personal-use intensity is concentrated in personal life management and non-technical professional work, not in educational or coding applications.

## Open questions / limitations

1. **Single-month snapshot.** February 2026 only; no seasonal or trend control ([how-australia-uses-claude](how-australia-uses-claude.md)).
2. **State-level income analysis is suggestive, not conclusive.** Eight jurisdictions is a small N; ACT public-sector adoption barriers and mining-state patterns are inferred but not directly measured ([how-australia-uses-claude](how-australia-uses-claude.md)).
3. **O*NET task taxonomy may miss emerging or hybrid task categories.** The classification was built for the US labor market and may under-represent novel AI-mediated work.
4. **Conversation-derived measurement only.** Unlike the [Anthropic Economic Index Survey](economic-index-survey-announcement.md), this brief does not include first-hand worker self-reports — only sampled Claude.ai conversation patterns. The `tasks.md` queue still contains earlier AEI reports built on similar conversation-derived methodology that have not yet been ingested.

## Connections

- **A country brief inside the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program.** Methodologically distinct from the [Anthropic Economic Index Survey](economic-index-survey-announcement.md) (the survey instrument): this brief is built on **conversation-derived measurement** of Claude.ai usage; the AEI Survey ([economic-index-survey-announcement](economic-index-survey-announcement.md), [81k-economics](81k-economics.md)) is built on **first-hand structured-interview self-reports**. The two streams are complementary and both feed the same overall AEI program.
- **Companion to the same Feb 2026 dataset's temporal/user-attribute slice.** The [Anthropic Economic Index report: Learning curves](economic-index-march-2026-report.md) (2026-03-24) is built on the same 1-million-conversation Feb 2026 Claude.ai sample, but slices it temporally (Nov 2025 vs. Feb 2026) and by user attributes (tenure, model selection) instead of geographically. Together the two reports define the conversation-derived stream's two measurement axes — geographic dispersion (AUI here) and temporal/user-attribute dynamics (learning curves there).
- **Forward-pointed-to from [81k-economics](81k-economics.md).** The 81,000-respondent survey analysis explicitly forward-references this Australia brief and the [Learning curves](economic-index-march-2026-report.md) report for additional country- and time-resolved cuts of AEI data; both are now ingested.
- **Defines the Anthropic AI Usage Index publicly.** Introduces the per-capita-vs-working-age-population AUI metric used in this brief. The January 2026 [primitives report](anthropic-economic-index-january-2026-report.md) extends the metric with the second ingested numerical AUI value (Denmark ≈ 2.1) and the first global cross-country breakdown (1% GDP/capita → 0.7% usage; no cross-country convergence). The within-Australia workforce-composition-over-aggregate-income result here is also confirmed cross-jurisdictionally there (each 1% increase in computer-and-mathematical share → 0.36% higher US-state per-capita usage).
- **Sibling country brief (large-country, low-per-capita-rank corner).** [India Country Brief](india-brief-economic-index.md) (2026-02-16, Nov 2025 sample, ~1M conversations globally; India = 58,098) is the wiki's complementary AEI country brief. It does not publish a numerical AUI but reports the same kind of absolute-vs-per-capita inversion the metric was designed to surface (India = 5.8% of global Claude.ai conversations vs. 101st of 116 per-capita), and inverts Australia's coding under-representation (India software share = 45.2%, highest globally; Australia coding share = 13.5%, under global). The two briefs together frame the cross-country contrast: Anglosphere small-country, high-AUI, broad-workforce-composition adoption (Australia) vs. large-country, IT-sector-clustered, low-per-capita adoption (India).
- **Workforce-composition narrative parallels [observed exposure](../concepts/observed-exposure.md).** Both sources point at task-mix structure (rather than aggregate income or aggregate adoption) as the explanatory variable for AI-impact heterogeneity — observed exposure for displacement concern in [81k-economics](81k-economics.md), occupational mix for cross-state AUI dispersion here.
- **Coding under-representation echoes broader Anglosphere pattern.** The −8pp Computer & Mathematical delta vs. global is roughly the Anglosphere norm; the divergence is what compensates for it (administrative/management work in Australia vs. educational tasks in the rest of the Anglosphere).
