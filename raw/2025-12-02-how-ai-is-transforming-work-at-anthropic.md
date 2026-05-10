---
url: https://www.anthropic.com/research/how-ai-is-transforming-work-at-anthropic
title: How AI is transforming work at Anthropic
published: 2025-12-02
fetched: 2026-05-10
category: Societal Impacts
authors: Saffron Huang, Bryan Seethor, Esin Durmus, Kunal Handa, Miles McCain, Michael Stern, Deep Ganguli
---

# How AI Is Transforming Work at Anthropic

## TL;DR

Anthropic conducted an internal mixed-methods study of how AI transforms work among its own software engineers and researchers. Through surveys (132 participants), in-depth interviews (53 participants), and privacy-preserving analysis of 200,000 Claude Code transcripts, the team found that engineers achieve a self-reported +50% productivity gain (up from +20% one year prior) and use Claude in 59% of their daily work (up from 28%). However, gains are accompanied by concerns about skill atrophy, the "paradox of supervision," changing mentorship dynamics, and long-term career uncertainty. The authors caution that Anthropic engineers are an early, privileged adopter population and that productivity self-reports are notoriously unreliable.

## Key Claims and Findings

### Survey findings (n=132)

- Self-reported share of daily work involving Claude rose from 28% to 59% over twelve months.
- Self-reported productivity boost from Claude rose from +20% to +50% over the same period.
- 27% of Claude-assisted work consists of tasks that wouldn't have been done otherwise.
- Most employees can "fully delegate" only 0–20% of their work to Claude.
- 14% of respondents reported productivity gains of 100% or more — labeled "power users."
- Daily uses: 55% use Claude for debugging, 42% for code understanding, 37% for implementing features.
- Engineers and researchers use Claude most often for fixing code errors and learning about the codebase.
- Across task categories, time spent decreased while output volume increased.

### Qualitative interview themes (n=53)

- Engineers preferentially delegate tasks that are easily verifiable, low-complexity, well-defined, or boring.
- "Skills are broadening into more areas, but some are getting less practice." Engineers report becoming more "full-stack" while losing reps on specific subskills.
- The **paradox of supervision**: supervising AI requires the very skills that may atrophy from over-reliance on AI.
- Claude has become "the first stop for questions that used to go to colleagues," shifting mentorship and collaboration patterns.
- Junior engineers receive less hands-on guidance from seniors; concern about how juniors develop expertise without traditional problem-solving experience.
- Career uncertainty is widespread; engineers express conflicting feelings about the profession's future. Representative quote: "I feel optimistic in the short term but in the long term I think AI will end up doing everything."
- Other quotes: "I thought that I really enjoyed writing code, and instead I actually just enjoy what I get out of writing code." / "It kind of feels like I'm coming to work every day to put myself out of a job." / "The tools are definitely making junior engineers more productive and more bold."

### Claude Code usage trends (200,000 transcripts, Feb vs. Aug 2025)

- Average task complexity (1–5 scale) rose from 3.2 to 3.8.
- Maximum consecutive tool calls per session rose 116% (9.8 → 21.2 actions).
- Human turns per transcript fell 33% (6.2 → 4.1) — suggesting longer autonomous runs between human checkpoints.
- Feature-implementation tasks grew from 14% to 37% of Claude Code usage.
- Code design / planning tasks grew from 1% to 10%.
- 8.6% of Claude Code tasks classified as "papercut fixes" (minor quality-of-life improvements).

## Methods

- **Survey:** 132 Anthropic engineers and researchers. Mixed sampling — 68 responses from Slack channels, 64 from targeted outreach (31% response rate). Survey questions published for transparency and replication.
- **Interviews:** 53 semi-structured interviews drawn from survey respondents; thematic analysis.
- **Usage data:** Privacy-preserving analysis of ~200,000 Claude Code transcripts from February and August 2025, with proportionate sampling and a 1–5 task-complexity classifier.
- **Time frame:** Data collected August 2025, when Claude Sonnet 4 and Claude Opus 4 were the state-of-the-art models. Authors flag this as an early snapshot.

## Findings

The study triangulates self-report and behavioral data: engineers say they delegate more (survey), they describe delegating more (interviews), and Claude Code transcripts show longer autonomous runs at higher complexity (usage data). The combination suggests directional movement toward more agentic, less hand-on-keyboard engineering work, alongside qualitative anxiety about what that means for skill development, mentorship, and long-run career trajectories.

## Open questions / limitations

- **Sampling bias.** Convenience plus purposive sampling. Engaged users and those with strong opinions are likely overrepresented; neutral respondents underrepresented.
- **Self-report bias.** Non-anonymous survey of all Anthropic employees risks social-desirability bias. Recency bias likely affects the 12-month retrospective items.
- **Productivity is hard to measure.** Authors cite **METR's July 2025 study** (Early 2025 AI-Experienced OS Dev Study) showing experienced developers tend to overestimate AI productivity gains.
- **Proportionate sampling caveat.** The Claude Code analysis can only measure relative shifts in distribution, not absolute changes in work volume — "feature implementation grew from 14% to 37%" does not by itself prove more total feature work was done.
- **Generalizability.** Anthropic engineers have early access to cutting-edge tools and work in a relatively stable field. Findings may not transfer to other organizations.
- **Recommended follow-ups:** anonymous data collection, more robustly validated measurement instruments, expanding research beyond engineers, supporting external partners (e.g., CodePath) adapting CS curricula.

## Named concepts, products, teams

- **Products / tools:** Claude (Sonnet 4, Opus 4, Haiku), Claude Code.
- **Internal teams referenced:** Pre-training, Alignment & Safety, Post-training, Security, Infrastructure, plus non-technical employees.
- **Concepts coined or invoked:** AI fluency framework, "full-stack" capability expansion, "vibe coding," paradox of supervision, trust-progression delegation model, papercut fixes.
- **External:** METR study (July 2025); CodePath (computer-science curriculum partner).

## Connections

- Companion to Anthropic's external **Anthropic Economic Index** and **labor-market-impacts** research, but turned inward on Anthropic's own engineers.
- Builds on **AI Fluency Index** themes (self-reported skill, productivity correlates) and **AI assistance and coding skills** (cognitive atrophy in junior engineers).
- Echoes **disempowerment patterns** themes around over-reliance and the **cognitive atrophy** concept observed in external Claude usage.
- Internal use of Claude Code complements external **Project Vend** and **long-running Claude** research on agentic, multi-step Claude operation.

## Notes for synthesis

- The "paradox of supervision" framing is novel here and worth a concept page if it recurs.
- The Anthropic-as-subject angle is methodologically distinctive — Anthropic's other workplace research studies external users.
