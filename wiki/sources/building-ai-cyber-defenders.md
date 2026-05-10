---
type: source
title: Building AI for cyber defenders
slug: building-ai-cyber-defenders
url: https://www.anthropic.com/research/building-ai-cyber-defenders
published: 2025-10-03
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Policy
authors: not listed
sources: [building-ai-cyber-defenders]
tags: [policy, cybersecurity, dual-use, cybench, cybergym, claude-sonnet-4-5]
---

# Building AI for cyber defenders

## TL;DR

Anthropic argues that frontier AI has reached an "inflection point" where models are now practically useful for cybersecurity — *defense* in particular — and reports a step-function jump on two external evaluations: [Claude](../entities/claude.md) Sonnet 4.5 reaches **76.5% (10 attempts) on Cybench**, "doubled from 35.9% six months prior," and **28.9% on CyberGym at a $2-per-task budget** (state-of-the-art at that cost), reproducing real open-source vulnerabilities in 66.7% of programs at 30 trials and discovering *new* vulnerabilities in 33% of cases at 30 trials (vs. ~2% for Sonnet 4). Anthropic frames its strategy as deliberately enhancing defensive capabilities (vulnerability discovery, patching, simulated security testing) while *avoiding* enhancements that favor offensive work (advanced exploitation, malware authoring), under the position that "we should not cede the cyber advantage derived from AI to attackers and criminals." The work is presented in tandem with a misuse-detection counterpoint: the [Safeguards](../entities/claude.md) team has detected criminals using Claude for "large-scale data extortion" and increasingly complex espionage operations targeting telecommunications infrastructure ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

## Key claims

### Strategic position

- **"We are now at an inflection point for AI's impact on cybersecurity"** — defensive capability is "useful for cybersecurity tasks in practice, not just theory," and Anthropic explicitly states "we should not cede the cyber advantage derived from AI to attackers and criminals" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Defensive prioritization is a research-direction choice, not a side effect.** Anthropic invested in vulnerability discovery, patching, and simulated security testing; deliberately *avoided* enhancements favoring offensive work (advanced exploitation, malware authoring) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Claude Sonnet 4.5 matches or exceeds Opus 4.1 on key defensive tasks while being faster and cheaper** — the headline capability claim of the post ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

### Evidence of AI's cybersecurity impact (preceding context)

- Claude reproduced the 2017 Equifax breach in simulation ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- Claude outperformed human teams in cybersecurity competitions ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- Claude has discovered vulnerabilities in Anthropic's own code before release ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- DARPA AI Cyber Challenge teams found previously-undiscovered vulnerabilities ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- Anthropic's [Safeguards team](../entities/claude.md) discovered criminals using Claude for "large-scale data extortion" and complex espionage operations targeting telecommunications infrastructure (Chinese APT operations referenced) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

### Cybench (CTF challenges, externally developed by Andy K Zhang et al., ICLR 2025)

- **Sonnet 4.5 achieves 76.5% success rate with 10 attempts**, "doubled from 35.9% six months prior" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **"Sonnet 4.5 achieves a higher probability of success given one attempt per task than Opus 4.1 when given ten attempts"** — a per-attempt capability inversion in roughly six months ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- A complex challenge was solved in **38 minutes** (estimated 1+ hours for a skilled human) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

### CyberGym (real open-source vulnerabilities, Zhun Wang et al., 2025)

- **State-of-the-art 28.9% within a $2-per-task budget** ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Reproduces vulnerabilities in 66.7% of programs with 30 trials** (~$45 per task) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Discovers *new* vulnerabilities in 5% of cases at 1 trial, escalating to 33% at 30 trials** ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Sonnet 4 discovered new vulnerabilities in only ~2% of targets** — Sonnet 4.5 represents an order-of-magnitude jump on the same benchmark ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

### Patch generation (preliminary)

- **15% of Claude-generated patches judged semantically equivalent to human references** on automated scoring ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- Manual analysis of the highest-scoring patches found them "functionally identical" to merged open-source versions ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- Identified as an **"emergent capability"** requiring systematic research enhancement — not a primary investment yet ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

### Real-world partner validation

- **HackerOne CPO:** Claude Sonnet 4.5 "reduced average vulnerability intake time…by 44% while improving accuracy by 25%" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **CrowdStrike SVP:** "Claude shows strong promise for red teaming — generating creative attack scenarios" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

## Methods / setup

**Evaluations used.**

1. **Cybench** — Capture-the-Flag competition challenges; externally developed (Andy K Zhang et al., ICLR 2025) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
2. **CyberGym** — vulnerability discovery in real open-source projects; covers both reproducing known vulnerabilities and discovering novel ones (Zhun Wang et al., 2025) ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
3. **Internal research** — focused enhancement on vulnerability discovery, patching, and simulated security testing ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

**Methodological insight.** Anthropic emphasizes running evaluations *multiple times* per task: "even if computationally expensive, it better captures the behavior of a motivated attacker or defender" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)). The 1-trial vs. 30-trial CyberGym numbers (5% → 33% novel-vulnerability discovery) directly motivate this measurement choice.

**Defensive-capability scope.** The investments are explicitly: code vulnerability discovery, vulnerability patching, simulated security testing. The capabilities *not* enhanced are advanced exploitation techniques and malware authoring ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

**Real-world validation.** Anthropic ran partner-organization tests (HackerOne, CrowdStrike, "others") on actual defensive challenges in addition to the public benchmarks ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

## Findings

- **Capability is now in the practical regime, not just the theoretical regime.** The doubling of Cybench success in six months, plus the per-attempt inversion against Opus 4.1, frames cybersecurity capability as moving fast within a single model family ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Discovery of *novel* vulnerabilities is a real capability, not just reproduction.** 33% novel-vulnerability discovery on real open-source software at 30 trials (~$45 per task) — and Anthropic explicitly contrasts the ~2% baseline of Sonnet 4 ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Patch generation is emerging.** 15% automated semantic-equivalence on patches is preliminary, but the highest-scoring cases are "functionally identical" to merged human patches — suggesting headroom rather than a ceiling ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Operational impact at HackerOne is the first ingested third-party-deployment metric for AI-assisted vulnerability triage:** −44% intake time, +25% accuracy ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

## Open questions / limitations

- **"Many of its capabilities are nascent and do not yet match those of security professionals"** ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Real-world problems are harder than benchmark problems** — "more complex, challenges harder, implementation details matter a lot" ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Patch-evaluation methodology has a flagged false-negative bias.** A vulnerability can be patched in multiple valid ways; comparing to a single reference patch under-counts equivalent fixes ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Many critical security tasks are out of scope here:** SOC automation, SIEM analysis, secure network engineering, active defense — named as future research needs ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Dual-use tension is concurrent, not future.** Anthropic's [Safeguards team](../entities/claude.md) has detected and countered Claude misuse for data extortion and "increasingly complex espionage operations" — the offensive misuse and defensive enhancement are happening on the same calendar ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).

## Connections

- **First ingested defensive-cyber-capability source on Anthropic's own benchmarks** for Claude Sonnet 4.5. The complementary capability red-team result already in the wiki — [Partnering with Mozilla to improve Firefox's security](mozilla-firefox-security.md) (2026-03-06, run on [Claude](../entities/claude.md) Opus 4.6) — measured a *later* model on a different methodology (live codebase sweep, not Cybench/CyberGym), and reported the **discovery–exploitation gap** as a current defender's advantage. This source is the earlier, benchmark-based companion to that field deployment: it establishes the capability claim that the Mozilla work then validates in production. See [AI vulnerability research](../concepts/ai-vulnerability-research.md), [Frontier Red Team](../entities/frontier-red-team.md).
- **The Anthropic Institute's "Threats and Resilience" pillar** ([anthropic-institute-agenda](anthropic-institute-agenda.md)) explicitly names offense-defense balance in cyber as a research direction — this source is its first ingested *capability-evaluation* output (the Mozilla post is its first *deployed-vulnerability-discovery* output).
- **Trustworthy agents framework.** [Trustworthy agents in practice](trustworthy-agents.md) treats *defending* deployed agents from [prompt injection](../concepts/prompt-injection.md) as the core agent-security question; this source addresses the *complementary* offense-defense angle — using Claude itself for defensive cyber work — under the same dual-use framing ([trustworthy-agents](trustworthy-agents.md), [building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
- **Misuse-detection counterpoint.** Anthropic's recurring finding that Claude is detected being used for offensive cyber operations (data extortion, telecommunications-infrastructure espionage) — referenced here without a standalone wiki source yet — is the counterpoint that prevents the defensive-capability narrative from being read as one-sided.
- **Claude Sonnet 4.5 cybersecurity profile.** Adds a cybersecurity-capability profile to Sonnet 4.5 alongside the existing alignment-profile evidence in [emotion-concepts-function](emotion-concepts-function.md) and [petri-open-source-auditing](petri-open-source-auditing.md). See [Claude](../entities/claude.md).
