---
type: source
title: "Project Fetch: Can Claude train a robot dog?"
slug: project-fetch-robot-dog
created: 2026-05-10
updated: 2026-05-10
sources: [project-fetch-robot-dog]
url: https://www.anthropic.com/research/project-fetch-robot-dog
published: 2025-11-12
category: Policy
authors: not listed (Frontier Red Team / Anthropic)
tags: [policy, frontier-red-team, uplift-study, robotics, claude]
---

# Project Fetch: Can Claude train a robot dog?

## TL;DR

The first ingested **uplift study** from Anthropic's [Frontier Red Team](../entities/frontier-red-team.md): eight Anthropic researchers with minimal robotics expertise were randomly split into two teams of four — one with [Claude](../entities/claude.md) (and [Claude](../entities/claude.md) Code) access, one without — and tasked over a single day with programming **quadruped robots** to autonomously fetch beach balls. **Team Claude completed 7/8 tasks vs. 6/8 for Team Claude-less, finished shared tasks in roughly half the time, wrote ~9× more code, and nearly achieved fully autonomous ball retrieval; Team Claude-less expressed negative emotion at twice the rate (p = 0.0017, d = 2.16) and asked 44% more questions** ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)). Anthropic frames the result through a single thesis — **"uplift often precedes autonomy"** — and connects it to **monitoring of AI-driven R&D autonomy thresholds under the Responsible Scaling Policy**.

## Key claims

- **Uplift design.** Eight Anthropic researchers, randomized into Team Claude (Claude + Claude Code allowed) and Team Claude-less (no Claude during the experiment) across three escalating phases: (1) manufacturer controllers; (2) custom code with sensor data integration; (3) fully autonomous ball detection and retrieval ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Performance gap.** Team Claude completed **7 of 8** tasks; Team Claude-less completed **6 of 8**. On shared tasks, Team Claude succeeded in **about half the time**. Team Claude generated **~9× more code** ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Where Claude helped most.** Hardware connectivity, sensor integration, navigating conflicting online documentation, avoiding misleading information sources, and accessing **lidar** sensor data ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Where Team Claude-less was faster.** Once connected, writing control programs and robot **localization** algorithms — the no-AI team converged on these subproblems faster than the AI-enabled team ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Audio-transcript-derived team-dynamics signal.** Team Claude-less expressed negative emotion at **double** the rate of Team Claude (**p = 0.0017, d = 2.16**); asked **44% more questions**; displayed higher confusion levels. Net emotional expression difference was not significant (p = 0.2703). Team Claude members primarily partnered individually with the AI; Team Claude-less strategized collectively ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Qualitative failure mode worth naming.** When the green ball was placed on green grass, the robot was "initially flummoxed" — a real-world objective-specification failure that mirrors the kind of objective-misspecification challenges AI systems face more generally ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Authors' core thesis.** "**Uplift often precedes autonomy**" — the present human-AI collaboration regime is read as a leading indicator of future autonomous AI capability in physical systems, motivating monitoring of robotics as "an area in which there might be abrupt improvement," especially in the **autonomous AI R&D** direction ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Policy connection.** The piece situates itself relative to the **Responsible Scaling Policy**'s AI R&D autonomy thresholds, naming robotics as a domain where uplift evidence might precede an autonomy threshold being crossed ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).

## Methods / setup

- **Population.** Eight Anthropic researchers with minimal robotics expertise. Convenience sample of Anthropic employees already accustomed to Claude in daily work.
- **Design.** Random assignment to Team Claude (Claude + Claude Code allowed) vs. Team Claude-less (no Claude during the experiment).
- **Hardware.** Quadruped robots with onboard video and **lidar** sensors.
- **Setting.** Single day, warehouse environment.
- **Phases.**
  1. Operate via manufacturer controllers.
  2. Custom coding with sensor data integration.
  3. Fully autonomous ball detection and retrieval.
- **Instrumentation.** Task-by-task completion records; lines of code generated; audio transcripts of team interactions analyzed for emotional valence and question-rate.
- **Key statistical findings.**
  - Negative-emotion difference: **p = 0.0017, d = 2.16** (highly significant, very large effect).
  - Net emotional expression difference: **p = 0.2703** (not significant).
  - Question-rate gap: **+44%** for Team Claude-less.

## Findings

- **Capability.** Claude-enabled humans with minimal robotics background can drive consumer-grade quadrupeds from out-of-the-box to *near-autonomous* objective-driven behavior in a single day; without Claude, the same population takes ~2× longer on shared tasks and gets less far overall.
- **Code volume vs. localization.** Claude's advantage is heavily front-loaded into **hardware bring-up, sensor integration, and documentation triage**. Once both teams reached the algorithmic core (control loops, localization), the AI-enabled team did *not* enjoy a speed advantage on those specific subproblems — and was actually slower on localization.
- **Team-dynamics asymmetry.** The frustration signal in audio transcripts is the most robust quantitative finding (very large effect size). Team Claude-less' higher question rate and confusion correlate with the absence of the AI-as-individual-partner mode the Claude team adopted, suggesting **collaboration-pattern shift** as a real consequence of AI access — not just a productivity-rate change.
- **Objective-specification failure in the real world.** "Green ball on green grass" is offered explicitly as an analog for AI objective-misspecification — i.e., the same failure class researchers worry about in alignment shows up *physically* in even simple robotics tasks.
- **Partial autonomy reached.** Team Claude approached, but did not achieve, fully autonomous ball retrieval by day's end — algorithmic precision limitations ended the run before complete autonomy.

## Open questions / limitations

- **Sample size.** Single experiment, two teams of four. No replication.
- **Single-day duration.** No long-horizon evidence of how the gap evolves across days/weeks of robotics work.
- **Convenience sample.** Anthropic employees already accustomed to Claude in daily work; the no-AI condition may inflate **withdrawal effects** (separate from any genuine productivity gap).
- **Practical task triviality.** Beach-ball-fetching is a deliberately simple objective; effect sizes here may not transfer to research-grade robotics.
- **Not an end-to-end test of Claude's autonomous robotics.** The study measures *human-AI team* uplift on robotics work, not Claude operating a robot autonomously.
- **No matched-difficulty subtask comparison.** Team Claude-less' faster control-program / localization performance suggests that subtask-specific uplift varies, but the study does not break out per-subtask effect sizes statistically.

## Connections

- **Frontier Red Team output.** Project Fetch is the second ingested concrete output of the [Frontier Red Team](../entities/frontier-red-team.md), after the Mozilla–Firefox vulnerability research ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)). The Mozilla post measures *Claude's own* offensive capability on a defender's-window framing; Project Fetch instead measures *human + Claude* uplift on a real-world physical task — two complementary FRT methodologies.
- **Project Vend lineage.** Anthropic explicitly cites [Project Vend](../entities/project-vend.md) as prior research on AI-physical-world interaction. Vend tests whether Claude can run a real-world commercial business autonomously ([project-vend-2](../sources/project-vend-2.md)); Fetch tests whether Claude can *uplift humans* programming real-world hardware. Vend's central failure mode is **social engineering** of an autonomously-acting agent; Fetch's central observation is **uplift-precedes-autonomy** in human-driven physical work.
- **Responsible Scaling Policy.** First ingested source explicitly framing **robotics-domain uplift** as a leading indicator for the RSP's autonomous AI R&D thresholds. Companion to [Trustworthy agents in practice](../sources/trustworthy-agents.md), which lays out the policy framework for *agent* governance more generally.
- **AEI / internal-engineer baseline.** Headline structure (AI-enabled team ~2× faster, ~9× more code, lower frustration) generalizes the methodology of [How AI is transforming work at Anthropic](../sources/how-ai-is-transforming-work-at-anthropic.md) — a within-Anthropic observational study of Claude Code productivity — into a **controlled** (randomized) setting on a *different* task class (robotics, not software engineering).
- **Claude Code timing.** The post notes Claude Code "debuted six months before the experiment," making this an early-Claude-Code uplift snapshot (May 2025-era Claude Code, given a Nov 2025 publication date).
