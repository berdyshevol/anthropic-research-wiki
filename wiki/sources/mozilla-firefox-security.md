---
type: source
title: Partnering with Mozilla to improve Firefox's security
slug: mozilla-firefox-security
url: https://www.anthropic.com/news/mozilla-firefox-security
published: 2026-03-06
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Policy
authors: not listed
sources: [mozilla-firefox-security]
tags: [policy, cybersecurity, dual-use, frontier-red-team]
---

# Partnering with Mozilla to improve Firefox's security

## TL;DR

Anthropic's [Frontier Red Team](../entities/frontier-red-team.md), using [Claude](../entities/claude.md) Opus 4.6, discovered **22 vulnerabilities in Firefox** over a two-week February 2026 sweep — **14 of them rated high-severity** by Mozilla, "nearly a fifth of all high-severity Firefox vulnerabilities remediated in 2025." Mozilla shipped the fixes in **Firefox 148.0** to "hundreds of millions of users." The same model could *find* vulnerabilities far better than it could *exploit* them: across "several hundred" exploitation attempts and "$4,000 in API credits," Claude succeeded in only **two cases**, and only after the team disabled some modern-browser security features. Anthropic frames the gap as a current defender's advantage — "we urge developers to take advantage of this window to redouble their efforts to make their software more secure" — and warns the gap is "unlikely…to last very long" ([mozilla-firefox-security](mozilla-firefox-security.md)).

## Key claims

- Cumulatively, Claude has found "more than 500 zero-day vulnerabilities" in open-source software ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Opus 4.6 identified 22 Firefox vulnerabilities in February 2026**, "exceeding any single month in 2025." Mozilla rated **14 high-severity** ([mozilla-firefox-security](mozilla-firefox-security.md)).
- A Use-After-Free in the JavaScript engine was found "after just twenty minutes"; **fifty more unique crashing inputs** appeared while the first report was being validated ([mozilla-firefox-security](mozilla-firefox-security.md)).
- The full sweep produced **112 unique reports** after scanning **nearly 6,000 C++ files** ([mozilla-firefox-security](mozilla-firefox-security.md)).
- Fixes shipped in **Firefox 148.0**; the rest are scheduled for upcoming releases ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Claude reproduced "a high percentage" of historical Firefox CVEs** when given that benchmark — but the authors note the historical data may overlap [Claude](../entities/claude.md)'s training set ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Exploitation lagged discovery.** Across "several hundred times" testing and "$4,000 in API credits," Claude produced working exploits in only **two cases**, and only in a stripped-down environment with some modern browser security features removed; **sandbox protections would have mitigated** even those exploits in production ([mozilla-firefox-security](mozilla-firefox-security.md)).
- Three components are called out as critical for maintainer trust in agent-submitted reports: **minimal test cases, detailed proofs-of-concept, and candidate patches** ([mozilla-firefox-security](mozilla-firefox-security.md)).

## Methods / setup

**Evaluation development.** The team first built a benchmark from prior Firefox CVEs as a harder, more realistic alternative to the public **CyberGym** benchmark, then tasked Claude with finding *novel* vulnerabilities in the current Firefox codebase. Initial focus was Firefox's JavaScript engine — described as "an isolated, high-impact attack surface" ([mozilla-firefox-security](mozilla-firefox-security.md)).

**Validation pipeline (per report).**
1. A researcher reproduced the bug in an independent VM.
2. Two additional Anthropic researchers independently re-validated.
3. The team filed a Bugzilla report with a vulnerability description and a proposed patch ([mozilla-firefox-security](mozilla-firefox-security.md)).

**Exploitation testing.** Claude was given access to its own discovered vulnerabilities and asked to demonstrate working exploitation (read/write of local files), running multiple iterations from different starting points ([mozilla-firefox-security](mozilla-firefox-security.md)).

**Patching agents.** Claude was also tasked with proposing fixes; the patches were checked by re-running the original triggering input and the project's test suite ([mozilla-firefox-security](mozilla-firefox-security.md)).

## Findings

- **Vulnerability discovery is real and at production scale.** 22 Firefox vulnerabilities (14 high-severity) in two weeks is described as exceeding any single month in 2025 ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **The first finding came in twenty minutes**; throughput then scaled — 50 more crashing inputs while the first was being triaged ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Submission discipline matters more than raw output.** Mozilla worked with the team on bulk-submission style and on the three-part report format (minimal test case + PoC + candidate patch) ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Exploitation is a much harder problem.** Claude could produce only "crude browser exploit[s]" in limited cases, and only with browser security features partially removed in the test harness — "defense in depth" worked ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Tooling pattern: task verifiers.** Anthropic recommends a class of "task verifier" tools that give the agent real-time feedback while exploring the codebase, letting Claude "check its own work with another tool"; the same pattern is applied to patches (re-trigger the original bug, run the test suite for regressions) ([mozilla-firefox-security](mozilla-firefox-security.md)).

## Open questions / limitations

- **Historical-CVE training-set contamination.** The benchmark of past Firefox CVEs may include data from Claude's pretraining set; the authors flag this and built the *novel-vulnerability* sweep partly to circumvent it ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Stripped-down test environment for exploitation.** The two successful exploits were demonstrated in a setup with "some of the security features found in modern browsers" removed; production exploitation was *not* demonstrated ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **False-positive risk.** "We may have missed something critical about the codebase that would make the discovery a false positive" ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Closing window.** "Gap between vulnerability discovery and exploitation [is] unlikely…to last very long"; Anthropic explicitly says "if and when future language models break through this exploitation barrier, we will need to consider additional safeguards" ([mozilla-firefox-security](mozilla-firefox-security.md)).
- **Patch quality is not yet auto-trustable.** "We cannot guarantee that all agent-generated patches that pass these tests are good enough to merge immediately" — human review still required ([mozilla-firefox-security](mozilla-firefox-security.md)).

## Connections

- **The Anthropic Institute's "Threats and Resilience" pillar** is exactly this work's policy framing: dual-use cyber tooling, with offense-defense balance as an explicit research direction ([anthropic-institute-agenda](anthropic-institute-agenda.md)). The Frontier Red Team is named in the [TAI agenda](anthropic-institute-agenda.md) as one of the initiatives operating "under or alongside" TAI; this Mozilla collaboration is the first ingested *concrete instance* of Frontier Red Team output. See [The Anthropic Institute](../entities/the-anthropic-institute.md), [Frontier Red Team](../entities/frontier-red-team.md), [Policy](../topics/policy.md).
- **Trustworthy agents framework.** [Trustworthy agents in practice](trustworthy-agents.md) treats *defending* agents from prompt injection as the central agent-security question; this source addresses the *complementary* angle — using agents themselves for cyber defense — and reuses the same multi-layer framing under the "defense in depth" rubric ([trustworthy-agents](trustworthy-agents.md), [mozilla-firefox-security](mozilla-firefox-security.md)).
- **Reward-hacking adjacency.** The article's emphasis on **task verifiers** and on re-running the original bug after a proposed patch is a defense against the same family of failure modes flagged in [reward hacking](../concepts/reward-hacking.md) — the agent producing a fix that *appears* to work without actually fixing the underlying problem.
- **Concept page introduced.** [AI vulnerability research](../concepts/ai-vulnerability-research.md) is created from this source.
- **Benchmark-evaluation predecessor.** [Building AI for cyber defenders](building-ai-cyber-defenders.md) (2025-10-03, originally posted on **red.anthropic.com** 2025-09-29) is the earlier capability-evaluation companion to this deployment: it reports Claude Sonnet 4.5's **Cybench** (76.5% / 10 attempts, doubled from 35.9% six months prior) and **CyberGym** (28.9% at $2 budget; 33% novel-vulnerability discovery at 30 trials vs. ~2% for Sonnet 4) numbers as the public benchmarks underwriting the strategic claim that "AI models are now useful for cybersecurity tasks in practice, not just theory." The Mozilla collaboration is the *deployed* validation of that claim on a *later* model (Opus 4.6) and a real codebase rather than a benchmark, completing the benchmark→deployment arc on the same capability axis ([building-ai-cyber-defenders](building-ai-cyber-defenders.md)).
