---
url: https://www.anthropic.com/research/building-ai-cyber-defenders
title: Building AI for cyber defenders
published: 2025-10-03
fetched: 2026-05-10
category: Policy
authors: not listed (Anthropic policy/research team; originally posted on red.anthropic.com on 2025-09-29)
---

# Building AI for Cyber Defenders

**Publication Date:** October 3, 2025 (originally posted September 29, 2025 on red.anthropic.com)

**Authors:** Not explicitly listed (Anthropic policy/research team)

---

## TL;DR

Anthropic argues the field has reached an inflection point where frontier AI models are now practically useful for cybersecurity defense. The company invested in improving Claude's vulnerability detection and patching capabilities, resulting in Claude Sonnet 4.5 matching or exceeding the prior frontier model (Opus 4.1) on key defensive tasks while being faster and cheaper.

---

## Key Claims & Findings

**Strategic Position:**
- "AI models are now useful for cybersecurity tasks in practice, not just theory"
- "We should not cede the cyber advantage derived from AI to attackers and criminals"
- Focus is deliberate: defensive capabilities prioritized over offensive exploitation

**Evidence of AI's Cybersecurity Impact:**
- Claude reproduced the 2017 Equifax breach in simulation
- Outperformed human teams in cybersecurity competitions
- Discovered vulnerabilities in Anthropic's own code before release
- DARPA AI Cyber Challenge teams found previously-undiscovered vulnerabilities
- Anthropic's Safeguards team discovered criminals using Claude for "large-scale data extortion" and complex espionage operations targeting telecommunications infrastructure

**Claude Sonnet 4.5 Performance:**

*Cybench evaluation (CTF challenges):*
- Achieves 76.5% success rate with 10 attempts (doubled from 35.9% six months prior)
- "Sonnet 4.5 achieves a higher probability of success given one attempt per task than Opus 4.1 when given ten attempts"
- One complex challenge solved in 38 minutes (estimated 1+ hours for skilled human)

*CyberGym evaluation (real open-source vulnerabilities):*
- State-of-the-art score of 28.9% within $2 cost constraint
- Reproduces vulnerabilities in 66.7% of programs with 30 trials (~$45 per task)
- Discovers new vulnerabilities in 5% of cases (1 trial), escalating to 33% with 30 trials
- Significantly outperforms Sonnet 4 (which discovered vulnerabilities in ~2% of targets)

*Patch generation (preliminary):*
- 15% of Claude-generated patches judged semantically equivalent to human references
- Manual analysis of highest-scoring patches found them "functionally identical" to merged open-source versions
- Identified as "emergent capability" requiring systematic research enhancement

---

## Methodology & Evaluation

**Evaluations Used:**
1. **Cybench** - Benchmark drawn from Capture-the-Flag competition challenges; externally developed
2. **CyberGym** - Evaluates vulnerability discovery in real open-source projects; includes both known and novel vulnerability detection
3. **Internal research** - Focused enhancement on vulnerability discovery, patching, and simulated security testing

**Key Methodological Insight:**
- Emphasized importance of running evaluations multiple times: "Even if computationally expensive, it better captures behavior of motivated attacker or defender"
- Avoided enhancements favoring offensive work (exploitation, malware writing)

**Real-World Validation:**
- Collaborated with partner organizations (HackerOne, CrowdStrike, others) testing Claude on actual defensive challenges
- HackerOne CPO: Claude Sonnet 4.5 "reduced average vulnerability intake time...by 44% while improving accuracy by 25%"
- CrowdStrike SVP: "Claude shows strong promise for red teaming—generating creative attack scenarios"

---

## Named Concepts, Products & Organizations

**Anthropic Products/Projects:**
- Claude Sonnet 4.5 (new model)
- Claude Opus 4.1, Sonnet 4, Opus 4, Sonnet 3.7 (prior models)
- Claude Code (CI/CD integration)
- Safeguards team (misuse detection/response)
- Frontier Red Team (red.anthropic.com)

**External Evaluations:**
- Cybench (framework by Andy K Zhang et al., ICLR 2025)
- CyberGym (by Zhun Wang et al., 2025)
- DARPA AI Cyber Challenge

**Partner Organizations:**
- HackerOne
- CrowdStrike

**Threat Actors Referenced:**
- Chinese APT operations (telecommunications infrastructure targeting)
- Cybercriminals using "vibe hacking" for data extortion

**Software Mentioned:**
- Open-source projects (unspecified, evaluated in CyberGym)
- CI/CD pipelines (automated security reviews)

---

## Limitations & Open Questions

**Acknowledged Gaps:**
- "Many of its capabilities are nascent and do not yet match those of security professionals"
- Real-world problems "more complex, challenges harder, implementation details matter a lot"
- Patch evaluation methodology has "important limitation": vulnerability patches can be fixed multiple valid ways, creating false negatives when comparing to reference patches
- "Many more critical security tasks we did not focus on"

**Future Research Needs:**
- Systematic enhancement of patch generation/review capabilities
- SOC (Security Operations Center) automation applications
- SIEM (Security Information and Event Management) analysis
- Secure network engineering
- Active defense mechanisms
- More third-party evaluations for defensive capabilities
- Discussions on digital infrastructure resilience and secure-by-design software development

**Dual-Use Tension:**
- Article documents simultaneous offensive misuse: data extortion schemes, espionage operations
- Ongoing cat-and-mouse dynamic: "Safeguards has detected and countered Claude's use in increasingly complex espionage operations"

---

## Defensive Capabilities Prioritized

- Code vulnerability discovery
- Vulnerability patching
- Simulated security testing
- Threat analysis (mentioned in partner work)
- Network security testing (mentioned in partner work)

**Explicitly Avoided:**
- Advanced exploitation techniques
- Malware authoring

---

## Related Anthropic Work Referenced

1. Automate Security Reviews with Claude Code (https://www.anthropic.com/news/automate-security-reviews-with-claude-code)
2. Detecting & Countering Misuse (Aug 2025) (https://www.anthropic.com/news/detecting-countering-misuse-aug-2025)
3. Building Safeguards for Claude (https://www.anthropic.com/news/building-safeguards-for-claude)
4. Summarization for monitoring (organization-level analysis)
5. Third-party model evaluation ecosystem initiative

---

## Key Quotes

- "We are now at an inflection point for AI's impact on cybersecurity"
- "Progress from here could become quite fast or usage could grow quite quickly"
- "AI's impact on cybersecurity transitions from being a future concern to a present-day imperative"
