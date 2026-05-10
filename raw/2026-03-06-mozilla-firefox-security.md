---
url: https://www.anthropic.com/news/mozilla-firefox-security
title: Partnering with Mozilla to improve Firefox's security
published: 2026-03-06
fetched: 2026-05-10
category: Policy
authors: not listed
---

# Partnering with Mozilla to improve Firefox's security

**Publication Date:** March 6, 2026

**Category:** Security Research / Red Team

---

## TL;DR
Anthropic's Claude Opus 4.6 discovered 22 vulnerabilities in Firefox over two weeks, with 14 classified as high-severity—representing nearly a fifth of all high-severity Firefox vulnerabilities remediated in 2025. The collaboration demonstrates AI's capability in vulnerability detection while highlighting the current advantage defenders maintain, as Claude performs far better at finding bugs than exploiting them.

---

## Key Claims

- Claude found "more than 500 zero-day vulnerabilities" in open-source software
- Opus 4.6 identified 22 Firefox vulnerabilities in February 2026, exceeding any single month in 2025
- Mozilla assigned 14 vulnerabilities as "high-severity vulnerabilities"
- Fixes shipped in Firefox 148.0 to hundreds of millions of users
- Claude reproduced "a high percentage" of historical Firefox CVEs
- A Use After Free vulnerability was discovered after "just twenty minutes"
- Claude discovered "fifty more unique crashing inputs" while the first report was being validated
- Team submitted "a total of 112 unique reports" after scanning "nearly 6,000 C++ files"
- Exploitation attempts succeeded in "two cases" despite "several hundred times" testing and "$4,000 in API credits"

---

## Methods/Setup

**Evaluation Development:**
- Built dataset of prior Firefox CVEs to create harder, more realistic evaluation than CyberGym benchmark
- Focused initially on Firefox's JavaScript engine as isolated, high-impact attack surface
- Tasked Claude with finding novel vulnerabilities in current Firefox version

**Validation Process:**
1. Researcher validated bug in independent virtual machine
2. Forwarded to two additional Anthropic researchers for independent validation
3. Filed Bugzilla reports with vulnerability descriptions and proposed patches

**Exploitation Testing:**
- Provided Claude access to discovered vulnerabilities
- Required proof of successful exploitation (reading/writing local files)
- Conducted testing across multiple iterations with different starting points

---

## Key Findings

**Vulnerability Discovery:**
- Use After Free memory vulnerability identified in JavaScript engine
- 50 additional crashing inputs discovered rapidly
- Mozilla triaged and helped researchers adjust approach for bulk submission
- Most issues fixed in Firefox 148, remainder addressed in upcoming releases

**Exploitation Results:**
- Claude capable of developing "crude browser exploit[s]" in limited cases
- Exploits only functional in testing environment with security features removed
- Sandbox protections would have mitigated the developed exploits
- Demonstrates "defense in depth" effectiveness

**Process Insights:**
Three critical components for maintainer trust:
1. "Accompanying minimal test cases"
2. "Detailed proofs-of-concept"
3. "Candidate patches"

---

## Named Concepts, Products, Tools, Projects

**Anthropic Tools:**
- Claude Opus 4.6 (primary vulnerability researcher)
- Claude Code Security (limited research preview)
- Frontier Red Team

**External Partners/Platforms:**
- Mozilla / Firefox (v148.0)
- Bugzilla (issue tracker)
- CyberGym (benchmark)
- Linux kernel (additional project tested)

**Vulnerability Types:**
- Use After Free
- Zero-day vulnerabilities
- Common Vulnerabilities and Exposures (CVEs)

**Security Concepts:**
- Sandbox protections
- Defense in depth
- Task verifier (tool class for agent feedback)
- Patching agents
- Coordinated Vulnerability Disclosure (CVD)
- Regressions

---

## Technical Best Practices Shared

**For Vulnerability Research:**
- Employ "task verifier" tools providing real-time feedback during codebase exploration
- Enable agents to "check its own work with another tool"
- Verify both vulnerability removal and functionality preservation

**For Patching:**
- Automatically test whether original bug still triggers after proposed fix
- Run test suites to catch regressions
- Apply same scrutiny to AI-authored patches as external authors

**For Submission:**
- Include minimal test cases, detailed proofs-of-concept, candidate patches
- Maintain transparent processes with maintainers
- Follow Coordinated Vulnerability Disclosure operating principles

---

## Limitations and Open Questions

- Historical CVE reproduction may include data from Claude's training set
- Exploits designed "removed some of the security features found in modern browsers"
- Authors acknowledge "we may have missed something critical about the codebase that would make the discovery a false positive"
- Gap between vulnerability discovery and exploitation "unlikely...to last very long"
- Cannot guarantee "all agent-generated patches that pass these tests are good enough to merge immediately"

---

## Critical Forward-Looking Statement

"If and when future language models break through this exploitation barrier, we will need to consider additional safeguards or other actions to prevent our models from being misused by malicious actors."

The article emphasizes urgency: "we urge developers to take advantage of this window to redouble their efforts to make their software more secure."
