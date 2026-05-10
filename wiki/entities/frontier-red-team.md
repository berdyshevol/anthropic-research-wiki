---
type: entity
title: Frontier Red Team
slug: frontier-red-team
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-institute-agenda, mozilla-firefox-security]
tags: [team, cybersecurity, frontier-red-team]
---

# Frontier Red Team

An Anthropic team that runs threat-assessment and dual-use security research on frontier AI systems. Named alongside the [Anthropic Economic Index](anthropic-economic-index.md), the [Anthropic Fellow Program](anthropic-fellow-program.md), and **Project Glasswing** as initiatives operating under or alongside [The Anthropic Institute](the-anthropic-institute.md) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

## What we know

- **Role within TAI.** The Frontier Red Team "drives the threat-assessment research agenda" within [The Anthropic Institute](the-anthropic-institute.md) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). The agenda's "Threats and Resilience" pillar is dual-use-framed and explicitly includes offense-defense balance research in cyber and biological domains ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).
- **Reporting line not stated.** The TAI agenda names the Frontier Red Team but does not describe its reporting structure or budget ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).

### First ingested concrete output: Mozilla–Firefox vulnerability research

- **22 Firefox vulnerabilities, 14 high-severity, in two weeks (Feb 2026).** The team drove [Claude](claude.md) Opus 4.6 through nearly 6,000 C++ files of the Firefox codebase, producing 22 confirmed vulnerabilities (14 rated high-severity by Mozilla) and 112 total unique reports; the high-severity count represents "nearly a fifth of all high-severity Firefox vulnerabilities remediated in 2025." Fixes shipped in **Firefox 148.0** ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).
- **Discovery vs. exploitation gap.** Across "several hundred" exploitation attempts and "$4,000 in API credits," the team got working exploits only in **two cases**, and only with browser security features partially removed; sandbox protections would have mitigated those exploits in production. The team frames this as a current defender's advantage — "we urge developers to take advantage of this window" — and warns it is "unlikely…to last very long" ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).
- **Workflow.** Internal CVE benchmark → JavaScript-engine first → "task verifier" tooling so the agent can check its own work → multi-stage human re-validation (isolated VM, then two more researchers) → three-part Bugzilla submissions (minimal test case + PoC + candidate patch) → patch-then-regress check ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)). See [AI vulnerability research](../concepts/ai-vulnerability-research.md).
- **Forward-looking commitment.** "If and when future language models break through this exploitation barrier, we will need to consider additional safeguards or other actions to prevent our models from being misused by malicious actors" ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)).

## Sources

- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md) — names the Frontier Red Team as a TAI-adjacent initiative driving threat assessment.
- [Partnering with Mozilla to improve Firefox's security](../sources/mozilla-firefox-security.md) — first ingested concrete output: 22 Firefox vulnerabilities, 14 high-severity, shipping in Firefox 148.0.

## Related

- Entity: [The Anthropic Institute](the-anthropic-institute.md)
- Entity: [Claude](claude.md)
- Concept: [AI vulnerability research](../concepts/ai-vulnerability-research.md)
- Topic: [Policy](../topics/policy.md)
