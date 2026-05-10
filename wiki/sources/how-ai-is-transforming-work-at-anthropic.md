---
type: source
title: How AI is transforming work at Anthropic
slug: how-ai-is-transforming-work-at-anthropic
created: 2026-05-10
updated: 2026-05-10
sources: [how-ai-is-transforming-work-at-anthropic]
url: https://www.anthropic.com/research/how-ai-is-transforming-work-at-anthropic
published: 2025-12-02
category: Societal Impacts
authors: Saffron Huang, Bryan Seethor, Esin Durmus, Kunal Handa, Miles McCain, Michael Stern, Deep Ganguli
tags: [societal-impacts, internal-anthropic, claude-code, productivity, cognitive-atrophy]
---

# How AI is transforming work at Anthropic

## TL;DR

Anthropic's first internal mixed-methods study of how its own engineers and researchers work with Claude. Triangulates a 132-respondent survey, 53 in-depth interviews, and a privacy-preserving analysis of ~200,000 Claude Code transcripts (Feb vs. Aug 2025). Self-reported share of daily work involving Claude rose from **28% to 59%** in twelve months, and self-reported productivity gains rose from **+20% to +50%**. Behavioral data corroborates the directional shift: average task complexity rose 3.2 → 3.8, max consecutive tool calls per session rose **116%** (9.8 → 21.2), and human turns per transcript fell **33%** (6.2 → 4.1). The study's most novel contribution is qualitative: introduction of the **paradox of supervision** — supervising AI requires the very skills that may atrophy from over-reliance on AI — alongside concerns about mentorship erosion, narrowing junior-engineer development, and long-run career uncertainty. Authors flag that Anthropic engineers are an early, privileged adopter population and that productivity self-reports are notoriously unreliable (citing METR's 2025 finding that experienced developers overestimate AI gains).

## Key claims

- **AI saturation rose fast.** Daily-work share involving [Claude](../entities/claude.md) rose **28% → 59%** year-over-year ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Self-reported productivity gain doubled and a half.** **+20% → +50%** over the same window. **14% of respondents** report ≥100% productivity gains ("power users") ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **27% of Claude-assisted work would not have been done otherwise** — i.e., a meaningful fraction of the gain is *new tasks done* rather than existing tasks done faster ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Full delegation is rare.** Most respondents can fully delegate only **0–20%** of their work to Claude ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Daily uses, top three:** debugging (55%), code understanding (42%), feature implementation (37%) ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Claude Code transcripts (200k, Feb vs. Aug 2025) corroborate the survey direction:**
  - Average task complexity (1–5 scale) **3.2 → 3.8**.
  - Max consecutive tool calls per session **+116%** (9.8 → 21.2).
  - Human turns per transcript **−33%** (6.2 → 4.1) — longer autonomous runs between human checkpoints.
  - Feature-implementation tasks **14% → 37%** of Claude Code usage.
  - Code design/planning tasks **1% → 10%**.
  - **8.6%** of Claude Code tasks classified as "papercut fixes" (minor quality-of-life improvements) ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Delegation criteria.** Engineers preferentially delegate tasks that are easily verifiable, low-complexity, well-defined, or boring ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Skill profile is broadening but with thinner reps.** Engineers report becoming more "full-stack" while losing practice on specific subskills ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Paradox of supervision.** The skills required to supervise AI are the same skills that may atrophy under over-reliance on AI — a structural tension the study introduces and treats as a central open problem (see [paradox of supervision](../concepts/paradox-of-supervision.md)) ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Mentorship and collaboration patterns are shifting.** "Claude has become the first stop for questions that used to go to colleagues." Junior engineers receive less guidance from seniors; concerns about how juniors develop expertise without traditional problem-solving experience ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Career uncertainty is widespread.** Conflicting feelings about the profession's future. Representative quote: *"I feel optimistic in the short term but in the long term I think AI will end up doing everything"* ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).

## Methods / setup

- **Survey:** 132 Anthropic engineers and researchers across pre-training, alignment & safety, post-training, security, infrastructure, and non-technical roles. Mixed sampling — 68 responses via Slack channels, 64 from targeted outreach (31% response rate). Survey questions published for transparency and replication ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Interviews:** 53 semi-structured qualitative interviews drawn from survey respondents; thematic analysis ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Usage data:** Privacy-preserving analysis of ~200,000 Claude Code transcripts from February and August 2025, with proportionate sampling across the two windows and a 1–5 task-complexity classifier ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Time frame:** Data collected August 2025, when Claude Sonnet 4 and Claude Opus 4 were the state-of-the-art models. Authors flag the result as an early snapshot ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).

## Findings

The study triangulates self-report and behavioral data along the same direction:

- Engineers say they delegate more (survey, 28% → 59%).
- Engineers describe delegating more in the qualitative interviews — and name the kinds of tasks they delegate (verifiable, low-complexity, well-defined, boring).
- Claude Code transcripts show longer autonomous runs at higher complexity (max consecutive tool calls **116%** higher; human turns **33%** lower; complexity 3.2 → 3.8; feature implementation 14% → 37%).

The combined picture is directional: more agentic, less hand-on-keyboard engineering work. The qualitative side accompanies this with anxiety about what the shift means for skill development, mentorship, and long-run career trajectories — anxieties the survey/transcript data cannot adjudicate but which the authors deliberately surface.

## Open questions / limitations

- **Sampling bias.** Mixed convenience + purposive sampling. Engaged users and respondents with strong opinions are likely overrepresented; neutral respondents underrepresented ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Self-report bias.** Non-anonymous survey of all-Anthropic-employees risks social-desirability effects. Recency bias likely affects the 12-month retrospective items ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Productivity is hard to measure.** Authors cite **METR's July 2025 study** (Early-2025 AI-Experienced OS Dev Study) showing experienced developers tend to overestimate AI productivity gains — directly weakens the headline +50% number ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Proportionate-sampling caveat.** The Claude Code analysis can only measure relative shifts in the *distribution* of tasks, not absolute changes in work volume — "feature implementation grew 14% → 37%" does not by itself prove more total feature work ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Generalizability.** Anthropic engineers have early access to cutting-edge tools, work in a relatively stable field, and are studying their own employer. Findings may not transfer to other organizations or to less-AI-saturated industries ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).
- **Recommended follow-ups.** Anonymous data collection, more robustly validated measurement instruments, expanding research beyond engineers, and supporting external partners (e.g., **CodePath**) adapting computer-science curricula ([how-ai-is-transforming-work-at-anthropic](how-ai-is-transforming-work-at-anthropic.md)).

## Connections

- **Internal-Anthropic counterpart to [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md).** Both studies analyze Claude Code session telemetry, but on different samples and time windows: this source uses ~200,000 internal-Anthropic-engineer transcripts (Feb vs. Aug 2025); `measuring-agent-autonomy` uses full Claude Code session telemetry (presumably broader / customer-inclusive) over Oct 2025 → Jan 2026. The two trends are consistent — longer autonomous runs at higher complexity — but the populations differ.
- **Internal-Anthropic anchor for [cognitive atrophy](../concepts/cognitive-atrophy.md).** [How AI assistance impacts the formation of coding skills](ai-assistance-coding-skills.md) is the *external, controlled* experimental anchor (RCT, n=52 mostly junior engineers; AI-assisted scored 17pp lower on comprehension quiz). This source is the *internal, observational* counterpart in fully-employed senior+junior Anthropic engineers, with the **paradox of supervision** as the structural framing of the same concern. Both are quoted in the wiki's [cognitive-atrophy](../concepts/cognitive-atrophy.md) page.
- **Productivity-gain comparison with [What 81,000 people told us about the economics of AI](81k-economics.md).** The AEI Survey reports mean productivity 5.1/7 across 80,508 Claude.ai users; this source reports +50% productivity from Anthropic engineers. The two are not directly comparable (different scales, different populations) but both are subjective self-reports flagged by Anthropic as needing objective validation. The METR overestimation result cited here is the same kind of subjective–objective gap that [labor-market-impacts](labor-market-impacts.md) documents at the macro level (no detectable post-ChatGPT unemployment divergence vs. 20% displacement concern).
- **Methodological siblings on Anthropic-as-subject.** The [Anthropic Interviewer launch study](anthropic-interviewer.md) interviewed external professionals on Claude.ai using Anthropic Interviewer; this study turns inward and interviews Anthropic engineers. Both surface the augmentation/automation framing; both flag the difficulty of measuring productivity at all. This study's "paradox of supervision" complements the Interviewer launch study's "control-anxiety" finding for creatives and "trust/reliability" finding for scientists — three sample-specific framings of how knowledge workers relate to AI assistance.
- **Long-running agents echo.** The 116% increase in max consecutive tool calls (9.8 → 21.2) in Claude Code sessions over six months is the internal-Anthropic-engineer counterpart of [measuring-agent-autonomy](measuring-agent-autonomy.md)'s 99.9th-percentile turn-duration doubling (<25 min → >45 min, Oct 2025 → Jan 2026). Both indicate the [long-running-agents](../concepts/long-running-agents.md) pattern is generalizing past hand-crafted worked examples.
- **Claude Code Learning and Explanatory mode.** [How AI assistance impacts the formation of coding skills](ai-assistance-coding-skills.md) names this Claude Code feature as a product-level mitigation for cognitive offloading; this source documents the engineer-population that the feature is presumably aimed at.
- **External partner: CodePath.** Anthropic supports CodePath in adapting computer-science curricula to an AI-augmented environment — a downstream operationalization of the junior-engineer-pipeline concern surfaced in interviews here.
