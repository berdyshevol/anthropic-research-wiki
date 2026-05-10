---
url: https://www.anthropic.com/research/project-fetch-robot-dog
title: "Project Fetch: Can Claude train a robot dog?"
published: 2025-11-12
fetched: 2026-05-10
category: Policy
authors: not listed (Frontier Red Team / Anthropic)
---

# Project Fetch: Can Claude train a robot dog?

## Publication Details
- **Title:** Project Fetch: Can Claude train a robot dog?
- **Publication Date:** November 12, 2025
- **Authors:** Not listed
- **Organization:** Anthropic (Frontier Red Team)

## Abstract / TL;DR
Anthropic conducted an experiment dividing eight researchers into two teams — one with Claude access, one without — tasking both with programming quadruped robots to fetch beach balls. Team Claude accomplished tasks roughly twice as fast and made substantially more progress toward autonomous ball retrieval.

## Methodology
The study employed an "uplift" design, randomly assigning participants to Claude-enabled and Claude-less groups across three escalating task phases:

- **Phase One:** Using manufacturer controllers.
- **Phase Two:** Custom coding with sensor data integration.
- **Phase Three:** Fully autonomous ball detection and retrieval.

Participants consisted of eight Anthropic researchers with minimal robotics expertise. The experiment was conducted over a single day in a warehouse setting.

## Major Findings

### Performance Metrics
- Team Claude completed 7 of 8 tasks; Team Claude-less completed 6 of 8.
- "Team Claude succeeded in about half the time it took Team Claude-less" on shared tasks.
- Team Claude generated approximately 9× more code.

### Technical Advantages
Claude excelled at:
- Hardware connectivity and sensor integration.
- Navigating conflicting online documentation.
- Avoiding misleading information sources.
- Accessing lidar sensor data.

Team Claude-less performed faster on:
- Writing control programs (once connected).
- Robot localization algorithms.

### Team Dynamics
Audio transcript analysis revealed:
- Team Claude-less expressed "negative emotion at double the rate."
- Team Claude-less asked 44% more questions.
- Team Claude-less displayed higher confusion levels.
- Team Claude members primarily partnered individually with AI; Team Claude-less strategized collectively.

## Quantitative Results
- Negative emotion difference: statistically significant (p = 0.0017, d = 2.16).
- Net emotional expression difference: not statistically significant (p = 0.2703).
- Code volume: Team Claude wrote ~9× more lines.
- Task completion time: Team Claude averaged ~50% faster.

## Notable Observations
Team Claude nearly achieved autonomous ball retrieval by day's end but encountered algorithmic precision limitations. An interesting failure involved the robot being "initially flummoxed" when the green ball was placed on green grass — a challenge in objective specification that mirrors those AI systems face.

## Stated Limitations
- Small sample size (single experiment, two teams).
- Single-day duration.
- Convenience sample of Anthropic employees familiar with AI.
- Practical task triviality.
- Not a test of Claude's end-to-end autonomous robotics capability.
- Participants already accustomed to Claude in daily work, potentially inflating withdrawal effects.

## Key Concepts & Organizations
- **Uplift study methodology:** Measures performance differential between AI-assisted and non-assisted groups.
- **Quadruped robotics:** Hardware with onboard sensors (video, lidar).
- **Claude / Claude Code:** AI assistant tools (Claude Code debuted ~six months before the experiment).
- **Project Vend:** Prior Anthropic research on AI-physical world interaction.
- **Responsible Scaling Policy:** Framework monitoring AI R&D autonomy thresholds.
- **Frontier Red Team:** The Anthropic team that ran the study.

## Critical Insights from Authors
The researchers emphasize that "uplift often precedes autonomy" — suggesting current human-AI collaboration foreshadows future independent AI capability. They highlight concerns about monitoring AI progress on robotics "as an area in which there might be abrupt improvement," particularly regarding autonomous AI R&D development.

The team explicitly notes uncertainty about improvement timelines and whether physical-world iteration creates operational bottlenecks for AI advancement.
