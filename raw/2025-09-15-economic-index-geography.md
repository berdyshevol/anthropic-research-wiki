---
url: https://www.anthropic.com/research/economic-index-geography
title: "Anthropic Economic Index report: Uneven geographic and enterprise AI adoption"
published: 2025-09-15
fetched: 2026-05-10
category: Economic Research
authors: not listed
---

# Anthropic Economic Index: Tracking AI's Role in the US and Global Economy

Note: tasks.md titles this entry "Anthropic Economic Index report: Uneven geographic and enterprise AI adoption". The page itself uses the broader headline above; the content focuses on geographic adoption disparities and the Claude.ai-vs-API (consumer-vs-enterprise) split.

**Publication Date:** September 15, 2025
**Authors:** Not explicitly listed

---

## TL;DR / Abstract

Third Anthropic Economic Index (AEI) report analyzing how Claude is adopted across geographies, industries, and user types. AI adoption correlates strongly with income levels, varies significantly by regional economy composition, and shows businesses automating tasks much more frequently than individual users. Directive automation (minimal human input) increased from 27% to 39% of conversations over nine months.

---

## Key Claims

1. **Geographic Inequality:** Claude adoption follows income patterns globally; countries with 1% higher GDP per capita show 0.7% higher adoption rates, potentially widening economic divergence similar to historical general-purpose technologies.

2. **Task Shift in Wealthy Nations:** Higher-income countries use Claude for diverse tasks beyond coding, while lower-income countries concentrate on automation-heavy workflows.

3. **Business vs. Consumer Divide:** API customers (businesses) use Claude for automation 77% of the time versus roughly 50% for Claude.ai users, suggesting major labor market implications ahead.

4. **Growing User Trust:** Directive automation (AI completing work with minimal oversight) surged from 27% to 39% between December 2024 and September 2025.

---

## Key Findings with Specific Numbers

### Global Adoption
- US dominates with 21.6% of global Claude use
- India ranks second, followed by Brazil, Japan, South Korea
- Israel, Singapore, Australia, New Zealand, South Korea lead on "Anthropic AI Usage Index" (population-adjusted adoption)

### US Geographic Data
- District of Columbia leads with 3.82 AUI score
- Utah ranks second; California third; New York fourth
- Within US, 1% higher per capita GDP correlates with 1.8% higher adoption (stronger than global pattern)

### Task Composition Changes (December 2024 to September 2025)
- Educational instruction tasks: +40% (9% to 13%)
- Physical/social science tasks: +33% (6% to 8%)
- Management tasks: -40% (5% to 3%)
- Business/financial operations: -50% (6% to 3%)
- Computer/mathematical work remains dominant: 37-40% across all periods

### Automation vs. Augmentation Shift
- Overall automation: 49.1% (first time exceeding augmentation's 47%)
- Directive automation specifically: 27% → 39%
- Counterintuitive finding: Higher-adoption countries show *less* automation, suggesting early adopters trust automation more

### Business (API) vs. Consumer Use
- API conversations: 44% coding/mathematical tasks (vs. 36% on Claude.ai)
- API automation rate: 77% (mostly directive)
- Claude.ai automation rate: ~50%
- Educational instruction: 4% on API vs. 12% on Claude.ai
- Arts/entertainment: 5% API vs. 8% Claude.ai

### Economic Insights
- Positive correlation: higher-cost tasks see more API use, suggesting capability value outweighs token costs
- Regional specialization: Hawaii shows 2x national average tourism-related queries
- Brazil uses Claude for translation/language-learning 6x the global average

---

## Methods

- **Privacy-preserving classification:** Uses O*NET (US government occupational database) taxonomy to categorize anonymized conversation transcripts
- **Supplementary method:** Claude's own task classification to address O*NET gaps
- **Data source:** Sampled interactions from Claude.ai users plus 1 million API transcripts from August 2025 (roughly half of first-party API usage)
- **Geographic adjustment:** Population-adjusted "Anthropic AI Usage Index" (AUI) to normalize for working-age population differences

---

## Open Questions & Limitations

- Why do lower-use countries prefer automation while higher-adoption countries favor augmentation? (Authors note uncertainty: "We're not yet sure why this is")
- Why does income explain adoption variance differently within the US (1.8% multiplier) versus globally (0.7% multiplier)?
- Task-mix variance in US states limits ability to explore adoption-rate patterns in detail
- Long-term stability of interaction pattern shifts unclear

---

## Named Concepts, Products & Organizations

**Products/Services:**
- Claude (including Claude.ai, API variants)
- Claude Sonnet 3.6, Claude Sonnet 3.7
- Anthropic first-party API

**Methodologies:**
- CLIO (privacy-preserving analysis methodology)
- O*NET occupational classification

**Data Resources:**
- Anthropic Economic Index (interactive website)
- HuggingFace dataset (publicly available)

**Organizations/Entities:**
- Anthropic, US government (O*NET), Amazon Bedrock, Google Vertex AI, Microsoft Foundry

---

## Geographic & Enterprise Breakdowns

**Top Countries by Claude Share:** US (21.6%), India, Brazil, Japan, South Korea

**Top Countries by AUI:** Israel, Singapore, Australia, New Zealand, South Korea

**Top US States by AUI:** Washington DC (3.82), Utah, California, New York

**Regional Task Specialization:**
- Massachusetts: Scientific research
- California: Coding
- New York: Finance
- Hawaii: Tourism/travel planning
- Brazil: Language/translation
- India: Web development
