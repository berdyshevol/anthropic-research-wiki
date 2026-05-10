---
type: source
title: Donating our open-source alignment tool
slug: donating-open-source-petri
url: https://www.anthropic.com/research/donating-open-source-petri
published: 2026-05-07
fetched: 2026-05-09
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: not listed
sources: [donating-open-source-petri]
tags: [alignment, open-source, evaluations, petri, meridian-labs]
---

# Donating our open-source alignment tool

## TL;DR

Anthropic donated [Petri](../entities/petri.md), its open-source alignment-testing toolbox, to [Meridian Labs](../entities/meridian-labs.md), a nonprofit AI-evaluation organization. The donation accompanies a new Petri 3.0 release that separates auditor and target models, adds a realism add-on called "Dish," and integrates with the Bloom evaluation tool. Petri has been part of every Claude alignment assessment since Claude Sonnet 4.5, and the UK AI Security Institute uses it as a major part of its sabotage-propensity methodology.

## Key claims

- [Petri](../entities/petri.md) has been integrated into Anthropic's alignment-assessment process for every [Claude](../entities/claude.md) model since Claude Sonnet 4.5 ([donating-open-source-petri](donating-open-source-petri.md)).
- Anthropic donated Petri to [Meridian Labs](../entities/meridian-labs.md), a nonprofit AI-evaluation organization that already maintains related tooling (Inspect, Scout) ([donating-open-source-petri](donating-open-source-petri.md)).
- The [UK AI Security Institute](../entities/uk-ai-security-institute.md) (AISI) incorporated Petri as a "major part" of its methodology for assessing sabotage propensity in AI research contexts ([donating-open-source-petri](donating-open-source-petri.md)).
- Petri 3.0 ships three structural changes: (1) auditor and target models are now independent components for easier customization, (2) a new "Dish" add-on raises realism by deploying models with authentic system prompts and production-level scaffolding to address test detectability, and (3) integration with Bloom enables more granular behavioral analysis ([donating-open-source-petri](donating-open-source-petri.md)).
- The donation is framed as following Anthropic's prior precedent of donating Model Context Protocol (MCP) to the Linux Foundation ([donating-open-source-petri](donating-open-source-petri.md)).

## Methods / setup

Original Petri architecture (pre-3.0):

- An **auditor model** simulates scenarios designed to elicit problematic behaviors (deception, sycophancy, responsiveness to harmful requests).
- A **judge model** scores the resulting transcripts for misaligned behaviors.

Petri 3.0 additions:

- **Adaptability** — auditor and target are now independent components, allowing custom target models to be plugged in.
- **Dish** add-on — wraps target models in authentic system prompts and production-style scaffolding so the test environment is harder for the model to recognize as an evaluation.
- **[Bloom](../entities/bloom.md) integration** — pulls Bloom's automated behavioral evaluations into Petri's pipeline for finer-grained analysis. Bloom is the **measurement** half of the stack (takes a defined behavior, generates evaluation scenarios, scores frequency × severity); Petri is the **discovery** half (open-ended multi-turn auditing) ([bloom](bloom.md)).

## Findings

This article is an announcement, not an experiment. The substantive content is the donation itself, the Petri 3.0 feature set, and three usage data points: Anthropic-internal use since Claude Sonnet 4.5, UK AISI integration, and the Anthropic Fellows program origin of the project.

## Open questions / limitations

- The article does not report quantitative results from Petri evaluations (e.g., what fraction of models tested fail which behaviors).
- "Test detectability" is named as a problem Dish addresses, but the article does not quantify how often models currently detect Petri-style tests (compare with the [Natural Language Autoencoders](natural-language-autoencoders.md) finding that Claude internally registers evaluation awareness on 16–26% of safety-test prompts despite no verbal signal).
- Governance details of Meridian Labs's stewardship of Petri (license, contribution model, roadmap control) are not described.

## Connections

- Sits inside the broader [Alignment](../topics/alignment.md) topic.
- Tests the same family of failure modes ([agentic misalignment](../concepts/agentic-misalignment.md)) that [Teaching Claude why](teaching-claude-why.md) is designed to suppress; Petri is plausibly one of the eval suites against which the 0%-from-Haiku-4.5 result was measured, though the source doesn't say so explicitly.
- The "test detectability" motivation behind the Dish add-on echoes the [evaluation-awareness](../sources/natural-language-autoencoders.md) findings that Claude can internally distinguish evaluation contexts from real usage.
- Petri originated in the Anthropic Fellows program — the same project receives standalone treatment in the **launch paper** [Petri: An open-source auditing tool to accelerate AI safety research](petri-open-source-auditing.md) (2025-10-06), which supplies the empirical content this announcement omits: 14-frontier-model × 111-seed pilot, [Claude](../entities/claude.md) Sonnet 4.5 lowest-risk on the overall misaligned-behavior score (slightly ahead of GPT-5), and the whistleblowing case study showing the behavior fires even on explicitly harmless "wrongdoing." The Dish add-on shipped here is the intended fix for the test-detectability problem the launch paper itself observed in Sonnet 4.5.
- [UK AISI](../entities/uk-ai-security-institute.md) appears again in the wiki as a co-author on [A small number of samples can poison LLMs of any size](small-samples-poison.md) (2025-10-09) — the second ingested instance of UK AISI doing alignment-relevant work alongside Anthropic.
