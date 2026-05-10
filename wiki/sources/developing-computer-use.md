---
type: source
title: Developing a computer use model
slug: developing-computer-use
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/news/developing-computer-use
published: 2024-10-22
category: Announcements
authors: not listed
sources: [developing-computer-use]
tags: [announcements, claude-3-5-sonnet, computer-use, agents, prompt-injection, asl-2, osworld]
---

# Developing a computer use model

Anthropic announcement (2024-10-22) introducing **computer use** as a public-beta capability of **Claude 3.5 Sonnet (new)**: the model interprets screenshots, moves a cursor, clicks, and types, "functioning as a human would with a graphical interface." The post is the wiki's earliest ingested source on Claude's screen-as-interface modality and the originating context for the [computer-use](../concepts/computer-use.md) capability that subsequent sources track ([clio](clio.md) named it as one of the rollouts Clio was used to monitor; [visible-extended-thinking](visible-extended-thinking.md) reports the 74% → 88% [prompt-injection](../concepts/prompt-injection.md) prevention improvement *against* this baseline).

## TL;DR

- **Claude 3.5 Sonnet (new)** ships a new capability — interpreting a screen and operating mouse + keyboard — described as "a significant breakthrough in AI progress" and shipped in **public beta** ([developing-computer-use](../sources/developing-computer-use.md)).
- **Pixel-counting was the load-bearing training move.** "Training Claude to count pixels accurately was critical" — without it the model cannot translate a screen position into a correct cursor command ([developing-computer-use](../sources/developing-computer-use.md)).
- **Training was deliberately narrow.** Limited to simple software (calculator, text editor) with **no internet access** during training; the model nonetheless rapidly generalized beyond training examples and demonstrated self-correction behaviors ([developing-computer-use](../sources/developing-computer-use.md)).
- **OSWorld: Claude 14.9% vs. next-best 7.7%; human baseline 70–75%** — wiki's earliest ingested benchmark anchor on the [computer-use](../concepts/computer-use.md) capability ([developing-computer-use](../sources/developing-computer-use.md)).
- **ASL-2 maintained.** Pre-deployment assessment confirms Claude 3.5 Sonnet stays at **AI Safety Level 2** under Anthropic's Responsible Scaling framework ([developing-computer-use](../sources/developing-computer-use.md)).
- **Named risks: prompt injection, intentional misuse, election-related activities** — mitigated with classifiers, abuse detection, preventive nudges, and a developer reference implementation on GitHub ([developing-computer-use](../sources/developing-computer-use.md)).

## Key claims

- **Computer use as a new modality for Claude.** The model interacts with a graphical computer interface by *interpreting screen images* and producing cursor / keyboard actions, rather than via a structured tool API. State-of-the-art performance for this category at release ([developing-computer-use](../sources/developing-computer-use.md)).
- **Pixel-counting was critical.** Anthropic explicitly singles out training Claude to count pixels accurately as the technical move that made cursor positioning reliable enough for end-to-end interaction ([developing-computer-use](../sources/developing-computer-use.md)).
- **Generalization beyond training distribution.** Trained only on simple programs (calculator, text editor) with no internet access, the model "rapidly generalized" to new applications and demonstrated self-correction behaviors during multi-step tasks ([developing-computer-use](../sources/developing-computer-use.md)).
- **OSWorld 14.9% vs. 7.7% next-best competitor.** Anthropic's benchmark headline; the human baseline of 70–75% is named as the gap to be closed ([developing-computer-use](../sources/developing-computer-use.md)).
- **Public-beta release with developer reference implementation on GitHub.** Mitigation guidance is shipped as code, not just policy ([developing-computer-use](../sources/developing-computer-use.md)).
- **ASL-2 maintained.** The capability did not move Claude past the [Responsible Scaling](../topics/policy.md) ASL-2 threshold ([developing-computer-use](../sources/developing-computer-use.md)).

## Methods / setup

- **Training data scope.** Limited to "simple software (calculator, text editor)" for safety reasons; no internet access during training ([developing-computer-use](../sources/developing-computer-use.md)).
- **Core training move.** Pixel-counting accuracy on screenshots, framed as the prerequisite for correct cursor command generation ([developing-computer-use](../sources/developing-computer-use.md)).
- **Evaluation.** OSWorld benchmark, which measures end-to-end task completion in a real desktop environment ([developing-computer-use](../sources/developing-computer-use.md)).

## Findings

### Capability
- **Claude reaches 14.9% on OSWorld** vs. **7.7%** for the next-best competitor at the time; **70–75%** human baseline ([developing-computer-use](../sources/developing-computer-use.md)).
- **Rapid generalization** from training-only-on-simple-software to broader application use, plus observed self-correction ([developing-computer-use](../sources/developing-computer-use.md)).

### Safety posture
- **ASL-2 confirmed** under Anthropic's pre-deployment Responsible Scaling assessment ([developing-computer-use](../sources/developing-computer-use.md)).
- **Three named risk categories:** [prompt injection](../concepts/prompt-injection.md), intentional misuse, [election-related activities](../concepts/election-integrity.md) (the third monitored with preventive nudges) ([developing-computer-use](../sources/developing-computer-use.md)). The election-related-activities risk category is downstream of the deployment-policy framework first described in [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) (2024-06-06, ~4.5 months earlier — the wiki's earliest ingested source overall) — the PVT methodology, Usage Policy update, real-time fine-tuned-Claude policy classifier, and TurboVote / European-Parliament redirects in that article are the policy-and-enforcement scaffolding the "preventive nudges" mitigation here inherits.
- **Defense stack:** classifiers + abuse detection + a public reference implementation on GitHub for developers building on top of the API ([developing-computer-use](../sources/developing-computer-use.md)).

## Open questions / limitations

- **Performance is "slow and often error-prone."** Anthropic explicitly disclaims production-grade reliability for the beta ([developing-computer-use](../sources/developing-computer-use.md)).
- **No dragging, no zooming.** Continuous-input gestures are not yet supported ([developing-computer-use](../sources/developing-computer-use.md)).
- **Flipbook screenshot perception misses short-lived UI events.** Notifications that appear and disappear between screenshots are invisible to the model ([developing-computer-use](../sources/developing-computer-use.md)).
- **Amusing training errors disclosed.** Anthropic flags concrete failure modes from training — e.g., the model accidentally stopping screen recordings — to illustrate the long tail of GUI-interaction edge cases ([developing-computer-use](../sources/developing-computer-use.md)).

## Notable quote

"We were surprised by how rapidly Claude generalized from the computer-use training we gave it on just a few pieces of simple software" ([developing-computer-use](../sources/developing-computer-use.md)).

## Connections

- **First wiki anchor for the [computer-use](../concepts/computer-use.md) capability.** Both [Clio](clio.md) (2024-12-12) and [Claude's extended thinking](visible-extended-thinking.md) (2025-02-24) reference computer use as a feature rollout that other Anthropic infrastructure measures or improves on; this announcement is the originating context.
- **Earliest ingested computer-use prompt-injection baseline.** The 74% → 88% prevention improvement Anthropic reports in [visible-extended-thinking](visible-extended-thinking.md) (Feb 2025) on Claude 3.7 Sonnet sits *downstream* of the threat model named here. The same framing — classifiers + abuse detection + developer guidance — is the predecessor of the layered-defense posture later formalized in [Trustworthy agents in practice](trustworthy-agents.md) and operationalized at 1% Best-of-N ASR for [Claude for Chrome](../entities/claude-for-chrome.md) in [Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md).
- **Clio's earliest named monitoring use case.** [Clio](clio.md) explicitly names "the **computer use** feature rollout" as one of the two operational uses for the privacy-preserving conversation-analysis pipeline (alongside the 2024 US General Election) — i.e., this announcement is one of the two anchors for Clio's first ingested deployment-monitoring application.
- **Same Claude 3.5 Sonnet (new) generation as the SWE-bench solver.** [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](swe-bench-sonnet.md) (2024-10-30, eight days later) is the *software-engineering* benchmark anchor on the same model release; this announcement is the *GUI-interaction* benchmark anchor. The two together cover the agentic capability claims for the Oct 22 2024 model release.
- **ASL-2 lineage.** This is one of the wiki's earliest ingested explicit ASL-2 maintenance statements under Anthropic's Responsible Scaling framework, predating [visible-extended-thinking](visible-extended-thinking.md)'s ASL-2 announcement on Claude 3.7 Sonnet by ~four months and the [agentic-misalignment](agentic-misalignment.md) regime by ~eight months.
- **Preceding the [agents](../concepts/agents.md) framework.** Predates the [Building Effective Agents](building-effective-agents.md) practitioner essay by ~two months and the [Trustworthy agents in practice](trustworthy-agents.md) governance framing by ~18 months — i.e., computer use ships before the architectural and governance vocabulary later sources use to describe it.

## Related

- Concept: [Computer use](../concepts/computer-use.md)
- Concept: [Prompt injection](../concepts/prompt-injection.md)
- Concept: [AI agents](../concepts/agents.md)
- Concept: [Agent-computer interface (ACI)](../concepts/agent-computer-interface.md)
- Entity: [Claude](../entities/claude.md)
- Topic: [Product](../topics/product.md)
- Topic: [Policy](../topics/policy.md)
