---
url: https://www.anthropic.com/research/impact-software-development
title: "Anthropic Economic Index: AI's impact on software development"
published: 2025-04-28
fetched: 2026-05-10
category: Societal Impacts
authors: not listed
---

# Anthropic Economic Index: AI's impact on software development

## TL;DR

This Anthropic Economic Index report analyzes ~500,000 coding-related interactions from Claude.ai (Free/Pro) and Claude Code over April 6–13, 2025, using the privacy-preserving Clio pipeline. It compares how the chat-style assistant (Claude.ai) and the agentic coding tool (Claude Code) are being used differently for software work, surfacing three core patterns: (1) heavy automation on Claude Code (79% automation vs. 21% augmentation) versus a near-even split on Claude.ai; (2) web-development dominance — JavaScript/TypeScript and HTML/CSS together cover ~59% of queries; (3) startups over-index on Claude Code while enterprise share is comparatively lower than on Claude.ai.

## Key claims

- Claude Code skews strongly toward automation: 79% of conversations classified as automation vs. 21% augmentation, compared to 49% / 51% on Claude.ai.
- "Directive" interactions (full task delegation) dominate Claude Code at 43.8% vs. 27.5% on Claude.ai; "Feedback Loop" interactions are 35.8% vs. 21.3%.
- Web languages dominate AI coding usage: JavaScript + TypeScript = 31% of queries, HTML + CSS = 28%; Python is 14% and SQL is 6%.
- Top coding use cases: "UI/UX Component Development" (~12%) and "Web & Mobile App Development" (~8%); also strong: software architecture/design and debugging/performance.
- Startup work accounts for 32.9% of Claude Code conversations vs. 25.9% on Claude.ai. Enterprise applications: 23.8% on Claude Code vs. 25.9% on Claude.ai. Startups appear to disproportionately adopt the more specialized agentic tool.
- Within Claude.ai, software-development tasks show 18.3 percentage points more "Feedback Loop" patterns and 11.2 percentage points fewer "Directive" patterns than non-software tasks — software work is more iterative and review-heavy than other domains on the same product.
- "Vibe coding" — describing desired outcomes in natural language and letting the AI produce implementation — is named as an emergent workflow category.
- Forward speculation: front-end / simple-UI work may be disrupted earliest; developers may shift toward higher-level design and AI-management roles; startups gaining competitive advantage by adopting earlier mirrors past tech shifts.

## Methods / setup

- **Dataset:** ~500,000 coding-related conversations from Claude.ai (Free and Pro) and Claude Code, sampled April 6–13, 2025.
- **Pipeline:** Clio, the privacy-preserving analysis system, was used for categorizing and clustering interactions.
- **Weighting:** Claude.ai and Claude Code conversations equally weighted in the comparison.
- **Classification framework — Automation:**
  - **Directive** — complete task delegation with minimal interaction.
  - **Feedback Loop** — task completion guided by environmental feedback (e.g. error messages, test outcomes).
- **Classification framework — Augmentation:**
  - **Task Iteration** — collaborative back-and-forth refinement.
  - **Learning** — knowledge acquisition / explanation.
  - **Validation** — verifying or improving the user's own work.
- **Excluded from analysis:** Team, Enterprise, and API traffic; the "Could Not Classify" residual (5% Claude.ai, 2% Claude Code).
- **Caveat noted in methodology:** Claude.ai's Artifacts feature (which renders HTML) may inflate HTML's share of queries.

## Findings

- **Automation vs. augmentation by surface:** Claude Code 79/21 automation/augmentation; Claude.ai 49/51. The agentic tool is used to *do* tasks; the chatbot is used to *help with* tasks.
- **Within automation:** Directive 43.8% (Claude Code) vs. 27.5% (Claude.ai); Feedback Loop 35.8% (Claude Code) vs. 21.3% (Claude.ai). Even Claude.ai shows substantial automation when the task is software.
- **Language distribution:** Web languages combine to ~59% of all coding queries (JavaScript/TypeScript 31%, HTML/CSS 28%). Python at 14% serves both back-end and data-analysis use cases; SQL at 6%.
- **Top use case clusters:** UI/UX component development (~12%), web & mobile app development (~8%), software architecture & code design, debugging/performance optimization.
- **Audience composition:** Roughly 50% of conversations across both surfaces come from students, academics, personal builders, and tutorial users — an early-adopter / learner skew, not exclusively professional.
- **Organizational segments:** Startups 32.9% on Claude Code vs. 25.9% on Claude.ai; enterprise 23.8% on Claude Code vs. 25.9% on Claude.ai. The specialist agent over-indexes on startups.
- **Software vs. non-software within Claude.ai:** Feedback Loop +18.3 pp, Directive –11.2 pp on software tasks — software work is more interactive than other Claude.ai workloads.

## Open questions / limitations

- **Coverage gap:** Team, Enterprise, and API usage excluded; professional settings may show different patterns.
- **Single-vendor view:** Only Anthropic surfaces analyzed; many developers use multiple AI coding tools, so this is a partial view of the AI-coding ecosystem.
- **User-classification uncertainty:** Startup vs. enterprise vs. student labels rest on educated guesses from limited context; "Could Not Classify" was dropped (5% / 2%).
- **Self-selection bias:** Sample skews to experienced or technically adventurous early adopters.
- **Outcome blindness:** The study measures *what is delegated*, not *how the output is used* downstream, nor productivity or code-quality effects.
- **Window effects:** A one-week snapshot may miss sprint or release cycles.
- **Boundary blur:** As agentic tools advance, the automation-vs-augmentation distinction becomes harder to draw.
- **Forward uncertainty:** Whether the "Feedback Loop" human-in-loop persists as capability scales; whether developers shift wholesale to managing AI; which sub-roles will disappear; whether AI-coding gains will accelerate AI research itself ("recursive" loop).

## Connections

- **Methodology lineage:** This report applies the same Clio-based pipeline used in earlier Economic Index work (e.g. *Anthropic Economic Index: New building blocks for understanding AI use*, 2026-01-15).
- **Augmentation/automation framing:** Same dichotomy that runs through later Index reports (*How Australia Uses Claude*, 2026-03-31; *Estimating AI productivity gains from Claude conversations*, 2025-11-25; *Labor market impacts of AI*, 2026-03-05) — this is one of the early data drops establishing the framing for software specifically.
- **Coding-skill follow-ups:** *How AI assistance impacts the formation of coding skills* (2026-01-29) and *How AI is transforming work at Anthropic* (2025-12-02) build on the question of what happens to developer skills when automation share rises.
- **Claude Code as a product:** This is one of the earliest large-scale empirical looks at Claude Code usage; later Vend / Fetch / agent autonomy work (*Project Vend: Phase two*, *Project Fetch*, *Measuring AI agent autonomy in practice*) explore Claude operating agentically in adjacent domains.
- **"Vibe coding":** Cousin concept to "vibe physics" (*Vibe physics: The AI grad student*, 2026-03-23) — both describe natural-language-first workflows where AI handles implementation/derivation while the human directs intent.
