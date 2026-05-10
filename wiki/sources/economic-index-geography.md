---
type: source
title: "Anthropic Economic Index report: Uneven geographic and enterprise AI adoption"
slug: economic-index-geography
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/economic-index-geography
published: 2025-09-15
fetched: 2026-05-10
category: Economic Research
authors: Ruth Appel, Peter McCrory, Alex Tamkin (lead authors); Miles McCain, Tyler Neylon, Michael Stern
sources: [economic-index-geography, anthropic-economic-index-september-2025-report]
tags: [economic-research, anthropic-economic-index, geography, automation, augmentation, enterprise-vs-consumer, AUI]
---

# Anthropic Economic Index report: Uneven geographic and enterprise AI adoption

> Note: tasks.md titles this entry as above; the page's own headline is **"Anthropic Economic Index: Tracking AI's Role in the US and Global Economy"**. The fetched content focuses on geographic adoption disparities, the Claude.ai-vs-API (consumer-vs-enterprise) split, and the directive-automation trajectory. Filed under slug `economic-index-geography` per the URL.
>
> **Alias.** Anthropic also publishes this same report at `/research/anthropic-economic-index-september-2025-report`. The companion `tasks.md` entry under that URL has been processed as a [slug-canonical alias source page](anthropic-economic-index-september-2025-report.md) pointing back here for synthesis (mirrors the [Jan 2026 primitives ↔ building-blocks alias pair](economic-index-primitives.md)).

## TL;DR

Third [Anthropic Economic Index (AEI)](../entities/anthropic-economic-index.md) report. Built on a fresh **August 2025 sample** (Claude.ai conversations + ~1M [Anthropic API](../entities/claude.md) transcripts ≈ half of first-party API usage) and compared against earlier AEI cuts going back to **December 2024**, it documents (i) **automation crossing augmentation for the first time** (49.1% vs. 47%) on Claude.ai, with **directive automation rising 27% → 39%** over nine months; (ii) a steep **enterprise-vs-consumer divide** (API 77% automation, Claude.ai ~50%); and (iii) a **geographic adoption gradient** in which Israel, Singapore, Australia, New Zealand, and South Korea lead per-capita while DC, Utah, California, and New York lead inside the US — with within-US GDP-per-capita elasticity (**+1.8% usage per +1% GDP/capita**) materially stronger than the cross-country elasticity (**+0.7%**). This is the **August 2025 baseline** the [Anthropic Economic Index: New building blocks for understanding AI use](anthropic-economic-index-january-2026-report.md) report later compares Nov 2025 against, including for the augmentation-reversal claim.

## Key claims

1. **Automation has crossed augmentation on Claude.ai for the first time.** Aug 2025: **automated 49.1% / augmented 47%** of conversations. Within automation, **directive** conversations (Claude completing work with minimal back-and-forth) rose **27% → 39%** between Dec 2024 and Sep 2025 — the AEI's first ingested numerical anchor for the "users delegate complete tasks" narrative the [Oct 2025 economic-policy-responses](economic-policy-responses.md) piece later asserts as a behavioral premise.

2. **Enterprise (API) workloads are far more automation-intensive than consumer (Claude.ai) ones.** **API: 77% automation, mostly directive; Claude.ai: ~50%.** The split survives task controls — coding/mathematical tasks make up **44% of API traffic vs. 36% on Claude.ai**, and educational instruction is **4% API vs. 12% Claude.ai**.

3. **Per-capita Claude.ai adoption follows income, but the gradient is steeper *inside* the US than across countries.** Cross-country: **+0.7% Claude.ai usage per +1% GDP/capita**. Within US: **+1.8% per +1% per-capita state GDP** — the same direction, ~2.5× the slope.

4. **Country and state leaders.** US dominates absolute share (**21.6%** of global Claude use); India, Brazil, Japan, South Korea round out the top five. On the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md), the leaders are **Israel, Singapore, Australia, New Zealand, South Korea**. Inside the US, **DC leads at AUI 3.82**, followed by **Utah, California, and New York**.

5. **Task mix is shifting toward education and physical/social science, away from management and business operations.** Dec 2024 → Sep 2025: **educational instruction 9% → 13% (+40%)**, physical/social-science tasks **6% → 8% (+33%)**, **management 5% → 3% (−40%)**, **business and financial operations 6% → 3% (−50%)**. Computer/mathematical work remains dominant (**37–40%**) across the period.

6. **Regional task specialization is real and large.** Massachusetts skews scientific research; California skews coding; New York skews finance; **Hawaii's tourism queries run ~2× the national average**; **Brazil uses Claude for translation/language-learning at 6× the global average**. Single-state-level task-mix variance limits how finely the report can analyze adoption-rate patterns within US states.

## Methods

- **Privacy-preserving classification** of conversations by O*NET task taxonomy, supplemented by [Claude](../entities/claude.md)'s own task classification to fill gaps in the O*NET schema. (The same [CLIO](../sources/economic-index-survey-announcement.md)-family methodology Anthropic uses across the AEI program.)
- **Sample composition.** Sampled Claude.ai interactions plus **~1 million API transcripts from August 2025** — described as "roughly half" of first-party API usage in the period. (First ingested AEI report to use a non-trivial first-party API sample as an explicit comparison surface; the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) later expands this to a 1M API record sample alongside its 1M Claude.ai sample.)
- **Geographic normalization.** The [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md) population-adjusts Claude.ai conversation share by working-age population to make small/large countries comparable. (Same metric the [Australia brief](how-australia-uses-claude.md) and [India brief](india-brief-economic-index.md) later use.)
- **Models in-period.** Claude Sonnet 3.6 / 3.7 (named) — i.e., the report's behavioral observations precede the Sonnet 4.x family that anchors most of the Nov 2025+ AEI cuts.

## Findings

### Automation/augmentation — the Aug 2025 baseline

- **Overall automation 49.1% / augmentation 47%** — the first ingested AEI snapshot in which the automation share exceeds the augmentation share on Claude.ai ([economic-index-geography](economic-index-geography.md)).
- **Directive automation: 27% (Dec 2024) → 39% (Sep 2025)** — i.e., the share of conversations in which Claude completes work with minimal user back-and-forth has grown by ~12pp in nine months.
- **Counterintuitive finding:** higher-adoption countries show **less** automation, not more — early adopters appear to favor augmentation. The report flags it as unexplained: "We're not yet sure why this is."
- **Direct corroborator for the Jan 2026 reversal claim.** The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) reports a **partial reversal between Aug and Nov 2025** — augmented 48% → 52%, automated 49% → 45%, directive 39% → 32% — attributed to product changes (file creation, persistent memory, Skills). The Aug 2025 numbers in *this* source are exactly the baseline that report compares against.

### Enterprise vs. consumer split

- **API automation rate: 77% (mostly directive).** **Claude.ai automation rate: ~50%.**
- **API task mix:** **44% computer/mathematical** (vs. 36% on Claude.ai); **4% educational instruction** (vs. 12%); **5% arts/entertainment** (vs. 8%).
- **Cost-vs-value signal:** higher-cost tasks see *more* API use, not less, "suggesting capability value outweighs token costs" — first ingested AEI evidence that token economics are not the binding constraint on enterprise capability adoption.
- **Direct corroborator for the Jan 2026 split.** The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) reports **API customers 74% work-skewed vs. 46% on Claude.ai** and **API computer/mathematical share 46% vs. 34%** — the Aug 2025 → Nov 2025 trajectory shows the split is structurally stable, with the work share in the API segment continuing to rise slightly.

### Geographic adoption — country level

- **US share of global Claude use: 21.6%.** Top five by absolute Claude use: **US, India, Brazil, Japan, South Korea**.
- **Top five by [AUI](../concepts/anthropic-ai-usage-index.md): Israel, Singapore, Australia, New Zealand, South Korea.**
- **Cross-country income elasticity: +0.7% Claude.ai usage per +1% GDP/capita** — same value the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) later confirms on the Nov 2025 sample, suggesting the income gradient is structurally stable across the Aug → Nov 2025 window.
- **Australia's AUI rank trajectory.** Aug 2025 sample places Australia at AUI rank **#3** (behind Israel and Singapore); the Feb 2026 sample in the [Australia brief](how-australia-uses-claude.md) places Australia at AUI rank **#7** (behind Singapore, Israel, Luxembourg, Switzerland, US, Canada). The relative ordering at the very top is stable across the two windows; Australia's rank slip is consistent with the cross-country *concentration* trend the [Learning Curves report](economic-index-march-2026-report.md) measured (top-20-country share rose 45% → 48% Nov 2025 → Feb 2026). **Contradiction to flag inline:** numerical AUI level for Australia is **not** published in this source, so the Aug 2025 AUI level cannot be directly compared against the Feb 2026 ≈ 4.1.

### Geographic adoption — US state level

- **DC leads at AUI 3.82.** Top five US states by AUI: **DC, Utah, California, New York** (+ implied 5th).
- **Within-US income elasticity: +1.8% per +1% per-capita state GDP** — materially steeper than the cross-country +0.7%, suggesting that within a single legal/labor/digital-infrastructure regime income explains adoption more cleanly than across countries.
- **Direct successor.** The [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) measures **per-state cross-section convergence** (Gini 0.37 → 0.32 between Aug and Nov 2025) on the same population of US states, plus the **workforce-composition coefficient** (each +1% computer-and-mathematical share → +0.36% per-capita usage) — i.e., the US-state slope flagged here at 1.8% in income terms is decomposed into income + composition components in the later report.

### Task composition shifts (Dec 2024 → Sep 2025, Claude.ai)

- **Educational instruction:** 9% → 13% (**+40%**)
- **Physical/social-science tasks:** 6% → 8% (**+33%**)
- **Management:** 5% → 3% (**−40%**)
- **Business and financial operations:** 6% → 3% (**−50%**)
- **Computer/mathematical:** 37–40% throughout — dominant and stable.
- The educational-instruction rise here precedes — and is consistent with — the **personal-use rise from 35% → 42%** the [Learning Curves report](economic-index-march-2026-report.md) measures Nov 2025 → Feb 2026, suggesting Claude.ai's secular composition shift toward personal/educational use is a multi-quarter trend, not a one-off Feb 2026 artifact.

### Regional task specialization

- **Massachusetts:** scientific research over-represented.
- **California:** coding over-represented.
- **New York:** finance over-represented.
- **Hawaii:** tourism/travel-planning queries at **~2× national average**.
- **Brazil:** translation/language-learning queries at **6× global average**.
- **India:** web development over-represented (consistent with the [India brief](india-brief-economic-index.md)'s **45.2% software task share** finding measured on the later Nov 2025 sample).

## Open questions / limitations

- **Why does income explain adoption variance differently within the US (1.8%) versus globally (0.7%)?** The report flags the gap but does not decompose it.
- **Why do lower-adoption countries prefer automation while higher-adoption countries favor augmentation?** Authors explicitly state: "We're not yet sure why this is."
- **State-level task-mix variance limits sub-national analysis.** The report cannot dive deeper into adoption-rate patterns at the US-state level because of within-state task-mix heterogeneity.
- **Long-term stability of the interaction-pattern shifts is unclear.** The Dec 2024 → Sep 2025 directive-automation surge (27% → 39%) is the most striking such shift; whether it persists is the question the Jan 2026 report partially answers — and partially reverses.

## Connections

- **The August 2025 baseline.** This source supplies the **explicit Aug 2025 measurement baseline** that the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) later compares Nov 2025 against — augmented 47% → 52%, automated 49% → 45%, directive 39% → 32%. The augmentation/automation reversal narrative depends on the Aug 2025 numbers measured here.
- **Cross-country GDP elasticity confirmed across two samples.** The 0.7% Claude.ai usage per 1% GDP/capita figure measured here on the Aug 2025 sample is reproduced exactly on the Nov 2025 sample in the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) — i.e., the cross-country income gradient is structurally stable.
- **API/Claude.ai task-mix split first measured here.** API 44% computer/mathematical vs. Claude.ai 36% (Aug 2025) → API 46% vs. Claude.ai 34% (Nov 2025) per the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md).
- **AUI cross-country leaderboard.** This is the wiki's **earliest** AEI snapshot of the per-capita-adoption leaderboard. The two later country briefs ([Australia](how-australia-uses-claude.md), [India](india-brief-economic-index.md)) zoom into the small-high-AUI and large-low-per-capita corners respectively.
- **Within-US income elasticity (1.8%).** First ingested AEI within-US adoption-rate measurement, decomposed in the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md) into +0.36% per-capita usage per +1% computer-and-mathematical share.
- **Behavioral premise of the [Oct 2025 policy-responses piece](economic-policy-responses.md).** The 27% → 39% directive-automation rise is the AEI signal the [October 2025 outward-facing economic-policy proposals](economic-policy-responses.md) cite as the empirical basis for the "users delegate complete tasks" framing.
- **Editorial AEI release history.** Third Anthropic Economic Index report (after the Feb 2025 [inaugural release](the-anthropic-economic-index.md) and the [March 2025 follow-up](anthropic-economic-index-insights-from-claude-sonnet-3-7.md) — both now ingested); chronological predecessor of [Estimating AI productivity gains from Claude conversations](estimating-productivity-gains.md) (Nov 2025), the [India brief](india-brief-economic-index.md) (Feb 2026), the [Jan 2026 primitives report](anthropic-economic-index-january-2026-report.md), the [Australia brief](how-australia-uses-claude.md), the [Learning Curves report](economic-index-march-2026-report.md), the [Labor market impacts paper](labor-market-impacts.md), and the [survey announcement](economic-index-survey-announcement.md) + [first survey-based analysis](81k-economics.md).
