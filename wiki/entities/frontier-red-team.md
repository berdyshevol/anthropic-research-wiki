---
type: entity
title: Frontier Red Team
slug: frontier-red-team
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-institute-agenda, mozilla-firefox-security, project-fetch-robot-dog, building-ai-cyber-defenders]
tags: [team, cybersecurity, robotics, uplift-study, frontier-red-team]
---

# Frontier Red Team

An Anthropic team that runs threat-assessment and dual-use security research on frontier AI systems. Named alongside the [Anthropic Economic Index](anthropic-economic-index.md), the [Anthropic Fellow Program](anthropic-fellow-program.md), and **Project Glasswing** as initiatives operating under or alongside [The Anthropic Institute](the-anthropic-institute.md) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). FRT now spans three ingested methodology classes: **public benchmark-based capability evaluation of Claude on cybersecurity tasks** ([building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md)), **direct capability red-teaming of Claude on adversarial tasks in production codebases** ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)), and **controlled human-AI uplift studies** in real-world domains ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)). FRT's public-facing site is **red.anthropic.com**, which is the original venue for [building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md) (2025-09-29 there; 2025-10-03 on the main research blog).

## What we know

- **Role within TAI.** The Frontier Red Team "drives the threat-assessment research agenda" within [The Anthropic Institute](the-anthropic-institute.md) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). The agenda's "Threats and Resilience" pillar is dual-use-framed and explicitly includes offense-defense balance research in cyber and biological domains ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).
- **Reporting line not stated.** The TAI agenda names the Frontier Red Team but does not describe its reporting structure or budget ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

### First ingested benchmark-evaluation output: Building AI for cyber defenders

- **Sonnet 4.5 step-function on public cybersecurity benchmarks (Oct 2025).** [Building AI for cyber defenders](../sources/building-ai-cyber-defenders.md) reports [Claude](claude.md) Sonnet 4.5 reaching **76.5% on Cybench (10 attempts), doubled from 35.9% six months prior** — and "Sonnet 4.5 achieves a higher probability of success given one attempt per task than Opus 4.1 when given ten attempts." On **CyberGym**, Sonnet 4.5 hits **state-of-the-art 28.9% at $2-per-task**, **66.7% reproduction at 30 trials (~$45/task)**, and **33% novel-vulnerability discovery at 30 trials** vs. ~**2% for Sonnet 4** ([building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md)).
- **Defensive prioritization is a deliberate research-direction choice.** Anthropic's investments target vulnerability discovery, patching, and simulated security testing; advanced exploitation and malware authoring are *not* enhanced — under the position that "we should not cede the cyber advantage derived from AI to attackers and criminals" ([building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md)).
- **First ingested third-party-deployment metric for AI-assisted vulnerability triage.** HackerOne's CPO is quoted reporting Sonnet 4.5 "reduced average vulnerability intake time by 44% while improving accuracy by 25%"; CrowdStrike's SVP states Claude "shows strong promise for red teaming — generating creative attack scenarios" ([building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md)).
- **Methodology bridge to Mozilla.** The benchmark-evaluation work establishes the capability claim that the live-codebase Mozilla collaboration then validates in production a few months later on a *later* model (Opus 4.6).

### First ingested deployed-vulnerability-discovery output: Mozilla–Firefox vulnerability research

- **22 Firefox vulnerabilities, 14 high-severity, in two weeks (Feb 2026).** The team drove [Claude](claude.md) Opus 4.6 through nearly 6,000 C++ files of the Firefox codebase, producing 22 confirmed vulnerabilities (14 rated high-severity by Mozilla) and 112 total unique reports; the high-severity count represents "nearly a fifth of all high-severity Firefox vulnerabilities remediated in 2025." Fixes shipped in **Firefox 148.0** ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).
- **Discovery vs. exploitation gap.** Across "several hundred" exploitation attempts and "$4,000 in API credits," the team got working exploits only in **two cases**, and only with browser security features partially removed; sandbox protections would have mitigated those exploits in production. The team frames this as a current defender's advantage — "we urge developers to take advantage of this window" — and warns it is "unlikely…to last very long" ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).
- **Workflow.** Internal CVE benchmark → JavaScript-engine first → "task verifier" tooling so the agent can check its own work → multi-stage human re-validation (isolated VM, then two more researchers) → three-part Bugzilla submissions (minimal test case + PoC + candidate patch) → patch-then-regress check ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)). See [AI vulnerability research](../concepts/ai-vulnerability-research.md).
- **Forward-looking commitment.** "If and when future language models break through this exploitation barrier, we will need to consider additional safeguards or other actions to prevent our models from being misused by malicious actors" ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).

### First ingested uplift-study output: Project Fetch — quadruped robotics

- **Eight-researcher randomized uplift design.** FRT divided eight Anthropic researchers with minimal robotics expertise into Team Claude (Claude + Claude Code) and Team Claude-less, then ran them across three escalating phases — manufacturer controllers → custom code with sensor integration → fully autonomous ball detection and retrieval — over a single day in a warehouse setting ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Headline performance gap.** Team Claude completed **7 of 8** tasks vs. **6 of 8** for Team Claude-less, finished shared tasks in **about half the time**, and wrote **~9× more code**. Team Claude approached but did not reach fully autonomous ball retrieval ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Robust frustration signal in audio transcripts.** Team Claude-less expressed negative emotion at **2× the rate** of Team Claude (**p = 0.0017, d = 2.16**), asked **44% more questions**, and showed higher confusion. Net emotional expression difference was not significant (p = 0.2703). Team Claude members worked individually with the AI; Team Claude-less strategized collectively — a collaboration-pattern shift, not just a productivity-rate change ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Subtask-specific uplift heterogeneity.** Claude excelled at hardware connectivity, sensor integration (including lidar), and triaging conflicting documentation. Team Claude-less was **faster on writing control programs once connected and on robot localization algorithms** — i.e., uplift is not uniform across subtasks ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Authors' core thesis.** "**Uplift often precedes autonomy**" — present human-AI collaboration is read as a leading indicator for future autonomous AI capability in physical systems, motivating monitoring of robotics under the **Responsible Scaling Policy**'s AI R&D autonomy thresholds ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)).
- **Methodology contrast with Mozilla.** The Mozilla post measures *Claude's own offensive capability* on a defender's-window framing; Project Fetch instead measures **human + Claude uplift** on a real-world physical task. Two complementary FRT methodologies, not redundant ones.

## Sources

- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md) — names the Frontier Red Team as a TAI-adjacent initiative driving threat assessment.
- [Building AI for cyber defenders](../sources/building-ai-cyber-defenders.md) — originally posted 2025-09-29 on **red.anthropic.com** (the Frontier Red Team's site) before republication on the main research blog 2025-10-03; first ingested benchmark-evaluation source for Anthropic's defensive cybersecurity capability (Cybench 76.5% / 10 attempts on Sonnet 4.5; CyberGym 33% novel-vulnerability discovery at 30 trials).
- [Partnering with Mozilla to improve Firefox's security](../sources/mozilla-firefox-security.md) — first ingested concrete deployed-vulnerability-discovery output: 22 Firefox vulnerabilities, 14 high-severity, shipping in Firefox 148.0.
- [Project Fetch: Can Claude train a robot dog?](../sources/project-fetch-robot-dog.md) — randomized uplift study on quadruped robotics; Team Claude finishes shared tasks ~2× faster with ~9× more code and 2× lower negative-emotion rate (p = 0.0017, d = 2.16); "uplift often precedes autonomy" framing tied to RSP autonomous AI R&D thresholds.

## Related

- Entity: [The Anthropic Institute](the-anthropic-institute.md)
- Entity: [Claude](claude.md)
- Entity: [Project Vend](project-vend.md) — sibling AI-physical-world experiment cited as prior work in Project Fetch.
- Concept: [AI vulnerability research](../concepts/ai-vulnerability-research.md)
- Topic: [Policy](../topics/policy.md)
