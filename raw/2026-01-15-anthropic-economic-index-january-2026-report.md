---
url: https://www.anthropic.com/research/anthropic-economic-index-january-2026-report
title: "Anthropic Economic Index: New building blocks for understanding AI use"
published: 2026-01-15
fetched: 2026-05-10
category: Economic Research
authors: Ruth Appel, Maxim Massenkoff, Peter McCrory, Miles McCain, Ryan Heller, Tyler Neylon, Alex Tamkin
---

# Anthropic Economic Index report: Economic Primitives

## Publication Details
- **Title (page):** Anthropic Economic Index report: Economic primitives
- **Date:** January 15, 2026
- **Lead Authors:** Ruth Appel, Maxim Massenkoff, Peter McCrory
- **Additional Authors:** Miles McCain, Ryan Heller, Tyler Neylon, Alex Tamkin

> Note (ingest): the URL `anthropic-economic-index-january-2026-report` and the URL `economic-index-primitives` both correspond to the January 15, 2026 release. The tasks.md line for this URL labels the article "New building blocks for understanding AI use," while the page itself is titled "Economic primitives." We treat them as the same release; the second tasks.md entry (`economic-index-primitives`) likely points to the same underlying report.

---

## Executive Summary

This fourth Anthropic Economic Index report introduces "economic primitives"—foundational measures characterizing how Claude AI is used. The analysis examines 1 million Claude.ai conversations and 1 million first-party API records from November 2025, providing geographic and occupational breakdowns of AI usage patterns and their economic implications.

---

## Five Economic Primitives Introduced

The report operationalizes five new dimensions of AI use:

1. **Task Complexity:** Measured by estimated human completion time without AI, collaboration time with AI, and multitasking within conversations.
2. **Human and AI Skills:** Assessed through education years required to understand prompts and responses, and user capability to complete tasks independently.
3. **Use Case:** Classified as professional, educational, or personal applications.
4. **AI Autonomy:** Measured on 1–5 scale reflecting decision-making delegation to Claude.
5. **Task Success:** Claude's assessment of successful task completion.

(Plus one primitive carried over from prior reports — task category — for six total.)

---

## Key Findings

### Geographic Patterns

**Claude Usage Index (AUI) by Geography:**
- The US, India, Japan, the UK, and South Korea lead in overall Claude.ai use.
- Global adoption remains strongly correlated with GDP: 1% GDP per capita increase → 0.7% usage increase.
- Within US states, workforce composition is the primary predictor: each 1% increase in computer-and-mathematical professionals is associated with 0.36% higher usage per capita.

**Convergence Rates:**
- US states show convergence toward equal adoption: Gini coefficient fell from 0.37 to 0.32 (August → November 2025).
- Extrapolated convergence timeline: 2–5 years for adoption parity across US states.
- Global adoption shows no evidence that low-use countries are catching up.

**High-Usage Country Examples:**
- Denmark (AUI 2.1).
- US, India, Japan, UK, South Korea: leading overall usage.

### Use Case Variation

- Overall Claude.ai allocation: **46% work, 19% coursework, 35% personal**.
- Coursework use is highest in countries with the lowest GDP per capita.
- Rich countries show the highest rates of personal use.
- API customers: overwhelmingly work-related (74% vs. 46% on Claude.ai).

### Task Characteristics

**Most Common Tasks:**
- Top 10 tasks represent 24% of Claude.ai usage and 32% of API traffic.
- "Modifying software to correct errors" represents 6% of Claude.ai and 10% of API usage.
- Computer-and-mathematical tasks: 34% of Claude.ai, 46% of API traffic.

**Complexity and Success Trade-off:**
- Tasks requiring college-level education: 12× speedup but 66% success rate.
- High-school-level tasks: 9× speedup, 70% success rate.
- Decline in success rates as complexity increases (consistent with AI task-horizon findings).

### Interaction Patterns (Automation vs. Augmentation)

**Shift Back to Augmentation:**
- November 2025: **52% augmented (collaborative), 45% automated**.
- August 2025: 48% augmented, 49% automated.
- Directive conversations (minimal back-and-forth) fell from 39% to 32%.
- Product changes (file creation, persistent memory, Skills) drove the collaborative shift.

### Task Duration Effectiveness

Using "task horizons" methodology:
- API data: 50% success rate at 3.5-hour tasks.
- Claude.ai data: 50% success rate at approximately 19-hour tasks.
- Multi-turn conversation enables better long-task performance through iterative feedback.

### Productivity Implications

**Labor Productivity Growth Estimates:**
- Baseline (without reliability adjustment): 1.8 percentage points annually.
- Adjusted for task success rates: 1.0–1.2 percentage points annually.
- With task complementarity constraints (CES elasticity of substitution σ = 0.5): 0.6–0.9 percentage points.

**Occupational Coverage:**
- 49% of jobs have AI usage for ≥25% of tasks.
- Effective AI coverage metric (success-rate weighted): captures 36% average task coverage with ~67% success rate.
- Data-entry keyers and database architects show highest effective coverage.

### Skill and Deskilling Effects

**Education Gradient:**
- Claude-covered tasks require 14.4 years of education (Associate's-degree level).
- All economy tasks: 13.2 years average.
- Net effect: removing AI-covered tasks produces deskilling for most occupations.

**Occupational Examples:**
- **Deskilling:** technical writers, travel agents (lose higher-skill planning tasks, retain routine work).
- **Upskilling:** real-estate managers (lose bookkeeping, retain negotiation tasks).

### AI Success by Task Complexity

- Claude succeeds on most tasks but less so on the most complex ones.
- Success–education relationship validates education as a complexity proxy.
- Success rates span 45–70% range across complexity levels.

---

## Methodology

### Data Source
- Privacy-preserving analysis of anonymized transcripts (Clio-style pipeline).
- 1M Claude.ai conversations (Free / Pro / Max).
- 1M first-party API transcripts.
- Period: November 13–20, 2025.
- Geolocation via IP address (excluding VPN/hosting services).

### Classifier Development
- Used Claude as classifier via specific prompts.
- Validation against: human-coded samples (Claude.ai), synthetic data (API).
- Tested with/without chain-of-thought prompting.
- Selected "directionally accurate" measures over perfect classification.

### External Validation
- Time estimates correlated with actual software-engineering task duration.
- Education measures correlated with BLS occupational education data (r > 0.92).
- Task success patterns align with METR AI benchmarking (2–5 hour task horizons).

---

## Limitations and Open Questions

**Acknowledged Limitations:**
- Individual primitives "deviate somewhat from human ratings."
- API data limited to single input-output pairs (not full conversations).
- Selection bias: users choose tasks they expect to succeed on.
- Education-level task estimates based on embedding-trained Ridge regression.
- Convergence estimates based on 3-month change (high uncertainty).

**Unresolved Questions:**
- Whether primitives causally drive adoption or are proxies for other factors.
- How task complementarity actually constrains productivity gains (elasticity unknown).
- Whether observed success rates reflect true capability or user selection.
- How usage patterns will evolve with improved model capabilities.
- Whether deskilling effects translate to employment / wage impacts.

---

## Education–Usage Relationship

- Bivariate correlation r = 0.925 (country level), r = 0.928 (US state level).
- Human education of prompts perfectly predicts AI response education.

## Occupational Geography (US)
- Washington DC, Virginia, Washington: high tech-worker concentration.
- States with workforce composition matching Claude usage patterns show higher AUI.

---

## Named Concepts and Benchmarks

- **Anthropic AI Usage Index (AUI):** ratio of geographic usage share to working-age population share.
- **Task Horizons:** longest task duration at 50% success rate (METR-aligned).
- **Effective AI Coverage:** success-weighted, time-adjusted task coverage percentage.
- **Economic Primitives:** foundational usage dimensions (5 new + 1 carried over).
- **CES Production Function:** model for testing task substitutability elasticity (σ parameter).

---

## Dataset and Code References

- Online appendix / dataset: https://huggingface.co/datasets/Anthropic/EconomicIndex
- All analysis consistent with Anthropic privacy/retention policies.
- Previous productivity research cited (Anthropic 2025).

---

## Changes from Prior Report (September 2025)

1. Task concentration slightly increased (23% → 24% top-10 share).
2. Augmentation reversed recent automation trend.
3. US-state convergence accelerated (Gini 0.37 → 0.32).
4. Global convergence unchanged.
5. Five new economic primitives operationalized.
6. Geographic data expanded to first global breakdown.

---

## Policy and Practical Implications

- Higher adoption requires developing "human capital" for effective AI use, particularly in lower-income economies.
- Education–usage correlation suggests "AI's impact will be mediated by existing institutional structures rather than unfolding uniformly."
- Bottleneck tasks may constrain automation benefits despite high task-level speedups.
- Complementarity between automation and human judgment likely in high-value work.

---

## Citation

Appel, Ruth, et al. "Anthropic Economic Index report: economic primitives." Anthropic, January 15, 2026.
