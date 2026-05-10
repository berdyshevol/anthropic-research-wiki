---
url: https://www.anthropic.com/research/anthropic-economic-index-september-2025-report
title: "Anthropic Economic Index report: Uneven geographic and enterprise AI adoption"
published: 2025-09-15
fetched: 2026-05-10
category: Economic Research
authors: Ruth Appel, Peter McCrory, Alex Tamkin (lead authors); Miles McCain, Tyler Neylon, Michael Stern
---

# Anthropic Economic Index report: Uneven geographic and enterprise AI adoption

## Abstract / Introduction

AI adoption is occurring at unprecedented speed — 40% of US employees report using AI at work, compared to 20% two years prior. However, this adoption exhibits concentrated patterns across both geography and task types, mirroring early-stage technological diffusion. This report extends the Anthropic Economic Index along two dimensions: geographic analysis of Claude.ai conversations and a first-time examination of enterprise API deployment.

## Key Claims

- AI adoption speed far exceeds historical precedent (reached in 2 years what the internet took 5 years to achieve).
- Early technological adoption is characteristically concentrated in limited geographies and specific tasks.
- Educational and scientific task usage on Claude.ai is rising while business operations usage declines.
- Directive automation increased from 27% to 39% of conversations over 8 months.
- Claude usage strongly correlates with GDP per capita globally (1% income increase → 0.7% usage increase).
- Enterprise API usage is 77% automation-focused versus ~50% for Claude.ai.
- Model capabilities matter more than cost in determining business deployment.
- Geographic concentration of AI benefits risks widening global economic inequality.

## Methods / Setup

**Data sources:**
- 1 million Claude.ai conversations randomly sampled August 4–11, 2025.
- 1 million 1P API transcripts (random sample from half of 1P API usage, August 2025).
- IP geolocation (excluding VPN/hosting services).
- Working-age population data (World Bank, ages 15–64).
- US Census Business Trends and Outlook Survey (BTOS).

**Methodology:**
- Privacy-preserving classification using Claude Sonnet models.
- O*NET task taxonomy mapping; Standard Occupation Classification (SOC).
- Bottom-up request clustering analysis.
- Introduced Anthropic AI Usage Index (AUI) = usage share ÷ working-age population share.
- Elasticity analysis and regression controls for task characteristics.
- Lorenz curves / Gini coefficient; Zipf's-law analysis.

## Findings

### Claude.ai usage patterns (V1 → V3, ~8-month period)
- Coding dominates at 36% but is declining relatively.
- Education tasks: 9.3% → 12.4%.
- Science tasks: 6.3% → 7.2%.
- Business operations: 6% → 3%.
- Code creation doubled (+4.5pp to 8.6%).
- Debugging fell 2.8pp to 13.3%.
- Web search usage: 0.03% → 0.49%.
- Directive ("automation") conversations: 27% → 39%.

### Geographic distribution

**Global (country level, AUI):**
- US accounts for 21.6% of total usage.
- Israel leads in per-capita AUI at 7.0×.
- Singapore: 4.57×.
- Australia: 4.10×.
- New Zealand: 4.05×.
- South Korea: 3.73×.
- Canada: 2.91×.
- UK: 2.67×.
- France: 1.94×.
- Japan: 1.86×.
- Germany: 1.84×.
- Bolivia: 0.48×.
- Indonesia: 0.36×.
- India: 0.27×.
- Nigeria: 0.20×.

**US state level:**
- DC: 3.82× (leads).
- Utah: 3.78×.
- California: 2.13× (despite 25.3% of total US usage).
- New York: 1.58×.
- Virginia: 1.57×.

### Income correlation
- Global: 1% GDP per capita increase → 0.7% usage increase.
- US states: 1% GDP per capita increase → 1.8% AUI increase.
- Income explains less than half of cross-state variation.

### Task composition by development level
- Lower-adoption countries: coding >50% (e.g., India, where coding is overwhelmingly dominant).
- Higher-adoption countries: more diverse applications (education, science, business).
- Global coding average: ~33%.

### Collaboration patterns
- Low-AUI countries: automation-dominant (full task delegation).
- High-AUI countries: augmentation-dominant (learning, iteration).
- Relationship holds after controlling for task mix.

### Enterprise API deployment

**Usage distribution:**
- Computer/mathematical tasks: 44% (vs 36% Claude.ai).
- Office/administrative: 10%.
- Education: 3.6% (vs 12.3% Claude.ai).
- Arts/entertainment: 5.2% (vs 8.2% Claude.ai).
- Marketing materials: 4.7%.
- AI system development: 5%.
- Debugging web applications: 6%.
- Resolving technical issues: 6%.

**Automation vs augmentation:**
- API: 77% automation, 12% augmentation (18% neutral).
- Claude.ai: ~50% automation.
- 97% of API task categories are automation-dominant vs 47% on Claude.ai.

**Task concentration:**
- Gini coefficient: 0.84–0.86 (extreme concentration).
- Bottom 80% of task categories account for only 10–13% of usage.
- Software development dominates both platforms.

### Input/output context
- Output token elasticity: 0.38 (1% input increase → 0.38% output increase).
- Tasks vary 4× in output length between 10th and 90th percentile.
- Complex tasks require disproportionately more context.

### Cost sensitivity
- Price elasticity: −0.29 (after task controls).
- 10% cost reduction → ~3% usage increase.
- Higher-cost tasks show higher usage rates (capability elasticity ≈ 3.0).
- Suggests capabilities, not cost, drive adoption.

### Public AI adoption (US firms, BTOS)
- Overall firm AI use: 3.7% (fall 2023) → 9.7% (August 2025).
- Information sector: 25%.
- Accommodation/Food Services: ~2.5%.

### Regional specialization
- **California**: IT, digital marketing, translation, numerical testing.
- **Florida**: business advice, fitness.
- **DC**: document editing, job applications (1.84× national average for those tasks).
- **Texas / South Carolina**: emerging-economy task baselines.
- **Brazil**: legal services, translation (judicial AI adoption).
- **Vietnam**: software development, education.
- **India**: software development (overwhelmingly dominant).

## Open Questions / Limitations

- Whether increased directive usage reflects model improvement or user learning-by-doing (different labor-market implications).
- What determines adoption variation beyond income across countries.
- Role of cost in enterprise deployment (weak preliminary evidence).
- Why firms can automate certain tasks but not others.
- Labor-market consequences of uneven AI adoption.
- Whether current geographic gaps will narrow or widen.
- Factors explaining preference for automation in low-adoption economies.
- Context bottleneck implications for occupational change.

## Named concepts, products, organizations

**Anthropic products/services:** Claude, Claude.ai, Claude API, Anthropic Economic Index, Anthropic AI Usage Index (AUI), Research Mode (April release), Web Search (March release), Artifacts, Claude Sonnet 3.7, Claude Sonnet 4.

**Partner platforms:** Amazon Bedrock, Google Cloud Vertex AI, Microsoft Foundry.

**Data/methodology:** O*NET taxonomy, Standard Occupation Classification (SOC), Lorenz curves, Gini coefficient, Zipf's law.

**Referenced organizations:** World Bank, US Census Bureau, Gallup.

## Selected quotes

- "AI differs from prior technologies in its unprecedented adoption speed."
- "Hallmark of early technological adoption is that it is concentrated."
- "By just typing or speaking—without specialized training."
- "Education and science usage shares are on the rise."
- "Users are entrusting Claude with more autonomy."
- "AI usage is geographically concentrated."
- "Productivity gains concentrate in already-rich regions."
- "Capabilities seem to matter more than cost."
- "Context constrains sophisticated use."
