---
type: source
title: "India Country Brief: The Anthropic Economic Index"
slug: india-brief-economic-index
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/india-brief-economic-index
published: 2026-02-16
category: Economic Research
authors: Ruth Appel
sources: [india-brief-economic-index]
tags: [economic-research, anthropic-economic-index, country-brief, india, anthropic-ai-usage-index]
---

# India Country Brief: The Anthropic Economic Index

## TL;DR

Country brief from the [Anthropic Economic Index](../entities/anthropic-economic-index.md) program, built on a 1-million-conversation, week-long November 2025 sample of [Claude](../entities/claude.md).ai (58,098 India conversations). India is the **2nd-largest country source of Claude.ai traffic at 5.8% of global use** but ranks **101st of 116 countries on per-capita adoption** — concentrated, not broad. Adoption clusters in India's IT-sector states (Maharashtra, Tamil Nadu, Karnataka, Delhi together >50%) and in software-related tasks (**45.2% of India's classified usage — the highest software share globally**, ahead of Vietnam at 42.1%). Indian users are work-skewed (51.3% work-related vs. 46% global), grant Claude more autonomy (3.60 vs. 3.38 globally on the 1–5 scale), achieve a 15× speedup on tasks they would otherwise spend ~3.8 hours on, and rank in the global top 10% on AI-response-sophistication ([india-brief-economic-index](india-brief-economic-index.md)).

## Key claims

- **India is 2nd globally in absolute Claude.ai usage but 101st per capita.** 5.8% of global Claude.ai conversations vs. a ranking of 101 of 116 included countries on per-capita adoption — a gap the brief attributes to India's large population combined with within-country geographic clustering ([india-brief-economic-index](india-brief-economic-index.md)).
- **Four IT-heavy states account for >50% of India's Claude.ai usage.** Maharashtra 15.5%, Tamil Nadu 13.2%, Karnataka 12.7%, Delhi 10.5% — "pattern mirrors India's established IT sector geography" ([india-brief-economic-index](india-brief-economic-index.md)).
- **Software-related tasks are 45.2% of India's classified Claude.ai usage — the highest country share globally**, ahead of Vietnam at 42.1%. Educational tasks also feature prominently ([india-brief-economic-index](india-brief-economic-index.md)).
- **Indian users are more work-oriented and less personal-use-oriented than the global average.** Work 51.3% vs. 46% globally; coursework 20.9% vs. 19.3%; personal 27.8% vs. 34.7% ([india-brief-economic-index](india-brief-economic-index.md)).
- **Indian users grant more autonomy to Claude than the global average.** Autonomy score **3.60 / 5** in India vs. **3.38 / 5** globally — i.e., greater willingness to grant the model independent decision-making authority ([india-brief-economic-index](india-brief-economic-index.md)).
- **Higher productivity multiplier on more-difficult tasks.** Indian users achieve a **15× speedup** (3.8 hours → ~14.8 minutes) vs. **12× globally**; **84.6%** of Indian-user tasks could theoretically be completed by humans alone vs. **87.9%** globally — Indian users delegate proportionally more tasks at the borderline-impossible end of the difficulty distribution ([india-brief-economic-index](india-brief-economic-index.md)).
- **AI-response sophistication ranks India in the global top 10%.** Human education level required to understand prompts: 12.2 years; AI education level of responses: 12.5 years ([india-brief-economic-index](india-brief-economic-index.md)).
- **Income/adoption correlation cited as the structural barrier.** Authors flag that "per-capita AI adoption is strongly correlated with per-capita income," suggesting income, digital infrastructure, and sector awareness as the binding constraints on broader adoption beyond IT hubs ([india-brief-economic-index](india-brief-economic-index.md)).

## Methods / setup

- **Dataset.** Claude.ai privacy-preserving usage logs, **November 13–20, 2025** (one week). Approximately **1,000,000 conversations globally**; **India = 58,098 conversations** ([india-brief-economic-index](india-brief-economic-index.md)).
- **Geographic assignment.** IP-based geolocation ([india-brief-economic-index](india-brief-economic-index.md)).
- **Occupational classification.** O*NET task taxonomy plus SOC occupation groups ([india-brief-economic-index](india-brief-economic-index.md)).
- **Country inclusion threshold.** Minimum 200 observations ([india-brief-economic-index](india-brief-economic-index.md)).
- **Comparable countries referenced for cross-country interpretation:** Vietnam, Egypt, Singapore, Malaysia ([india-brief-economic-index](india-brief-economic-index.md)).

## Findings

### Global positioning

- India = **5.8% of global Claude.ai use** (2nd, behind the United States) ([india-brief-economic-index](india-brief-economic-index.md)).
- Per-capita ranking: **101st of 116 included countries** ([india-brief-economic-index](india-brief-economic-index.md)).
- The gap between absolute volume (top-2) and per-capita rank (bottom-quartile) reflects population size and geographic clustering rather than uniform low adoption ([india-brief-economic-index](india-brief-economic-index.md)).

### Geographic distribution within India

| State / Territory | Share of India traffic |
| --- | --- |
| Maharashtra | 15.5% |
| Tamil Nadu | 13.2% |
| Karnataka | 12.7% |
| Delhi | 10.5% |

These four jurisdictions together account for **>50% of India's Claude.ai usage**. The brief reads the pattern as mirroring India's IT-sector geography ([india-brief-economic-index](india-brief-economic-index.md)).

### Use-case mix

- **Work: 51.3%** vs. 46% globally
- **Coursework: 20.9%** vs. 19.3% globally
- **Personal: 27.8%** vs. 34.7% globally

India is the only ingested country brief so far where the work share clears 50% — Anglosphere markets (e.g., Australia at 46% / 7% / 47%) sit lower on work and much higher on personal use ([india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md)).

### Occupational mix and software intensity

- **Software-related tasks: 45.2% of India's classified Claude.ai use — the highest globally**, ahead of Vietnam (42.1%).
- Educational tasks feature prominently among common use cases ([india-brief-economic-index](india-brief-economic-index.md)).

### Productivity, autonomy, prompt sophistication

- **Productivity multiplier:** 15× speedup (3.8 hours → ~14.8 minutes); higher than the global 12× ([india-brief-economic-index](india-brief-economic-index.md)).
- **Human-doable share of delegated tasks:** 84.6% in India vs. 87.9% globally — Indian users delegate proportionally more borderline-impossible tasks ([india-brief-economic-index](india-brief-economic-index.md)).
- **AI autonomy:** **3.60 / 5** vs. **3.38** globally — greater willingness to grant the model independent decision-making ([india-brief-economic-index](india-brief-economic-index.md)).
- **Prompt sophistication:** 12.2 years of human schooling required to understand prompts; AI responses score at 12.5 years; **top 10% globally on response sophistication** ([india-brief-economic-index](india-brief-economic-index.md)).

## Open questions / limitations

1. **Single-week snapshot.** Nov 13–20, 2025 only; no seasonal or trend control ([india-brief-economic-index](india-brief-economic-index.md)).
2. **IP-based geolocation.** State-level shares assume IP-to-state mapping is accurate at the relevant resolution; not directly validated in the brief ([india-brief-economic-index](india-brief-economic-index.md)).
3. **Income correlation flagged but not modeled.** The authors note "per-capita AI adoption is strongly correlated with per-capita income" but the brief does not explore interventions to address structural barriers (income, digital infrastructure, sector awareness) ([india-brief-economic-index](india-brief-economic-index.md)).
4. **Conversation-derived measurement only.** Like the Australia brief, this is built from sampled Claude.ai conversations, not first-hand surveys; the [Anthropic Economic Index Survey](economic-index-survey-announcement.md) (launched Apr 2026) is the parallel survey-based stream and is not sampled here ([india-brief-economic-index](india-brief-economic-index.md), [economic-index-survey-announcement](economic-index-survey-announcement.md)).

## Connections

- **Second ingested AEI country brief.** Companion to the [How Australia Uses Claude](how-australia-uses-claude.md) brief (2026-03-31), which introduced the [Anthropic AI Usage Index (AUI)](../concepts/anthropic-ai-usage-index.md). The India brief does not publish an AUI value but its 5.8%-traffic-vs-101st-rank-of-116 framing is the AUI-style absolute-vs-per-capita inversion in qualitative form. The two briefs together ground a contrast: **Australia** is a small, high-AUI Anglosphere economy with broad workforce-composition adoption; **India** is a large, low-per-capita economy with adoption concentrated in IT hubs and software work ([india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md)).
- **Built from a separate, earlier sample than Australia / Learning Curves.** Nov 13–20, 2025 (~1M conversations) vs. the Feb 2026 1-million-conversation sample on which both [How Australia Uses Claude](how-australia-uses-claude.md) and [Anthropic Economic Index report: Learning curves](economic-index-march-2026-report.md) are built. India's 5.8% global share here is therefore a Nov 2025 cut and not directly comparable to the Feb 2026 cross-country shares those reports emphasize ([india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md), [economic-index-march-2026-report](economic-index-march-2026-report.md)).
- **Reverses Australia's coding under-representation pattern.** Australia's coding share is 13.5% vs. 16.8% globally (under-represented, compensated by management/admin); India's software-task share is 45.2% (highest globally). The Anglosphere-vs-India contrast is the cleanest cross-country occupational mix divergence in the AEI conversation-derived stream so far ([india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md)).
- **Higher autonomy-delegation than the wealthy-Anglosphere benchmark.** Indian users at autonomy 3.60 vs. Australia at 3.38 — and the global mean at 3.38 — suggests autonomy delegation is not a simple function of per-capita income or per-capita adoption ([india-brief-economic-index](india-brief-economic-index.md), [how-australia-uses-claude](how-australia-uses-claude.md)).
- **Forward-pointed-to from [Learning curves](economic-index-march-2026-report.md)?** Not in the cross-country concentration cut (top-20-country share rose 45% → 48% Nov 2025 → Feb 2026); India's 5.8% Nov-2025 figure is an empirical anchor for the "top-20" basket the Learning Curves report tracks ([economic-index-march-2026-report](economic-index-march-2026-report.md)).
