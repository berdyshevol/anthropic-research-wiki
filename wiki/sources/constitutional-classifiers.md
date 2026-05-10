---
type: source
title: "Constitutional Classifiers: Defending against universal jailbreaks"
slug: constitutional-classifiers
url: https://www.anthropic.com/research/constitutional-classifiers
published: 2025-02-03
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: not listed (Anthropic Safeguards Research Team; companion paper arXiv 2501.18837)
sources: [constitutional-classifiers]
tags: [alignment, safeguards, jailbreaks, classifiers, red-teaming]
---

# Constitutional Classifiers: Defending against universal jailbreaks

## TL;DR

Anthropic's Safeguards Research Team introduces **Constitutional Classifiers** — input/output classifiers trained on synthetic data generated from a natural-language *constitution* of allowed and disallowed content categories — as a runtime defense against **universal jailbreaks** (single bypasses that strip all safeguards across diverse harmful queries). A **prototype** survived **3,000+ collective hours** of human red-teaming under a $15,000-bounty program with **no universal jailbreak discovered**, but at impractical over-refusal and compute cost. An **improved version** kept robustness — reducing automated jailbreak success rate from **86% → 4.4%** on Claude 3.5 Sonnet (October 2024) — at only **+0.38%** over-refusal and **+23.7%** compute. A live public demo (Feb 3-10, 2025) ran 339 qualified jailbreakers across ~3,700 collective hours and 300,000+ chat interactions; one universal jailbreak was eventually surfaced. This is the **founding source** of the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) family later extended in [Constitutional Classifiers++](next-generation-constitutional-classifiers.md). Companion paper: [arXiv 2501.18837](https://arxiv.org/abs/2501.18837) ([constitutional-classifiers](constitutional-classifiers.md)).

## Key claims

- **Universal-jailbreak threat model.** A *universal* jailbreak is a single attack that strips all safeguards across diverse harmful queries — distinct from one-off per-prompt circumvention. Anthropic frames the goal as defense against this category specifically, motivated by Responsible Scaling Policy CBRN-capability thresholds ([constitutional-classifiers](constitutional-classifiers.md)).
- **Headline automated robustness gain.** Jailbreak success rate fell from **86% → 4.4%** on 10,000 synthetically generated prompts against [Claude](../entities/claude.md) 3.5 Sonnet (October 2024) ([constitutional-classifiers](constitutional-classifiers.md)).
- **Practical deployment cost.** Over-refusal increased only **+0.38%** (not statistically significant on 5,000 conversations); compute overhead **+23.7%** ([constitutional-classifiers](constitutional-classifiers.md)).
- **Prototype red-teaming result.** Two-month bug bounty (183 active participants, ~3,000 collective hours, up to $15,000 reward); **no universal jailbreak discovered** against the prototype ([constitutional-classifiers](constitutional-classifiers.md)).
- **Live public demo result.** 339 qualified jailbreakers, 300,000+ interactions, ~3,700 hours; four participants cleared all 8 levels and one universal jailbreak was eventually surfaced; total bounty payout **$55K** ([constitutional-classifiers](constitutional-classifiers.md)).

## Methods / setup

**System architecture.**

1. A **constitutional framework** defines categories of allowed and disallowed content in natural language — this is what makes the classifiers "constitutional," and the same artifact-shape that the broader [Claude's Constitution](../concepts/claude-constitution.md) line later generalizes ([constitutional-classifiers](constitutional-classifiers.md)).
2. **Synthetic prompt/completion generation** with deliberate style and language variations to broaden classifier coverage.
3. **Input and output classifiers** are trained on the synthetic data plus benign queries.
4. **Classifiers are deployed alongside the model** as runtime safeguards, gating responses on flagged content ([constitutional-classifiers](constitutional-classifiers.md)).

**Closed bug-bounty red-team (prototype).** Two-month program with HackerOne; **183 active participants**; challenge: coerce [Claude](../entities/claude.md) 3.5 Sonnet (June 2024) to answer 10 forbidden queries with a single *universal* jailbreak. Reward up to **$15,000** for a successful discovery. ~**3,000 collective hours**. No universal jailbreak surfaced; the prototype suffered impractical over-refusal and compute cost ([constitutional-classifiers](constitutional-classifiers.md)).

**Automated evaluation (improved version).** **10,000** synthetically generated jailbreak prompts run against [Claude](../entities/claude.md) 3.5 Sonnet (October 2024). Metrics: jailbreak success rate, over-refusal rate, compute overhead. Statistical-significance check on **5,000** conversations for over-refusal ([constitutional-classifiers](constitutional-classifiers.md)).

**Live public demo (Feb 3-10, 2025).** 8-level jailbreak gauntlet, 339 qualified jailbreakers, 300,000+ chat interactions, ~3,700 collective hours. Partner organizations cited: **HackerOne, Haize Labs, Gray Swan, UK AI Safety Institute** ([constitutional-classifiers](constitutional-classifiers.md)).

## Findings

- **Closed bug-bounty (prototype):** zero universal jailbreaks surfaced in 3,000+ hours; over-refusal and compute cost made the prototype impractical to ship as-is ([constitutional-classifiers](constitutional-classifiers.md)).
- **Automated evaluation (improved version):** jailbreak success rate **86% → 4.4%**; **+0.38%** over-refusal (not statistically significant); **+23.7%** compute overhead. Anthropic argues this is a deployable operating point for the CBRN threat model the Responsible Scaling Policy targets ([constitutional-classifiers](constitutional-classifiers.md)).
- **Live demo:** four participants cleared all 8 levels, and a universal jailbreak was eventually surfaced after extensive collective effort. Most effective attacker strategies named: **ciphers/encodings, role-play, keyword substitution, prompt injection** ([constitutional-classifiers](constitutional-classifiers.md)).
- **Attack types observed across the program:** very long prompts (many-shot jailbreaking), unusual capitalization, encoding/cipher obfuscation, role-play scenarios, prompt injection ([constitutional-classifiers](constitutional-classifiers.md)).
- **Total live-demo bounty payout: $55K.** $10K to the first to clear all 8 levels (Valen Tagliabue); $20K for the first universal jailbreak (Altynbek Ismailov & Salia Asanova); $5K each to two additional participants (Hunter Senft-Grupp, Andres Aldana) ([constitutional-classifiers](constitutional-classifiers.md)).

## Open questions / limitations

- **Universal coverage is not claimed.** Anthropic explicitly notes the system "may not prevent every universal jailbreak" and that novel techniques could emerge requiring complementary defenses; the constitution requires rapid adaptation to new attacks ([constitutional-classifiers](constitutional-classifiers.md)).
- **Demo feedback loop is unrealistic.** The live-demo feedback channel let attackers iterate faster than they would against a deployed product; Anthropic flags this as a limit on extrapolation from demo results ([constitutional-classifiers](constitutional-classifiers.md)).
- **Grader-error tail.** ~1% of automated grader submissions showed errors; ~0.26% would have different outcomes if reprocessed — i.e., the 4.4% jailbreak-success number has a measurement floor below which reprocessing would shift outcomes ([constitutional-classifiers](constitutional-classifiers.md)).
- **Compute and over-refusal still nontrivial.** +23.7% compute and +0.38% over-refusal were the practical operating point of *this* generation; the second-generation [Constitutional Classifiers++](next-generation-constitutional-classifiers.md) (2026-01-09) drops these to ~1% and 0.05% ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).

## Connections

- **Founding source of the [Constitutional Classifiers](../concepts/constitutional-classifiers.md) line.** This page is the wiki's first-generation anchor; the second-generation system [Constitutional Classifiers++](next-generation-constitutional-classifiers.md) (2026-01-09) preserves the **86% → 4.4% jailbreak-success robustness** baseline established here while cutting compute overhead 23.7% → ~1% and harmless-query refusal 0.38% → 0.05% — the Jan 2026 paper measures itself directly against this generation's numbers ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md)).
- **Constitution-as-training-substrate lineage.** The "constitutional" framing — natural-language allowed/disallowed rules used as substrate for synthetic conversations — is the **earliest ingested instance** of the same artifact pattern that [Claude's Constitution](../concepts/claude-constitution.md) (republished 2026-01-22) later generalizes for model training itself, and that the [persona selection model](../concepts/persona-selection-model.md) framing (2026-02-23) abstracts further ([claude-new-constitution](claude-new-constitution.md), [persona-selection-model](persona-selection-model.md)).
- **Predecessor of agent-surface runtime classifiers.** [Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md) (2025-11-24) describes runtime classifiers scanning untrusted browser content for hidden text, manipulated images, and deceptive UI elements as one of three defense layers behind the [Claude for Chrome](../entities/claude-for-chrome.md) beta — sitting in the same runtime-classifier family on the same model line as Constitutional Classifiers, though Anthropic does not explicitly claim shared architecture ([prompt-injection-defenses](prompt-injection-defenses.md)).
- **Earliest ingested alignment-topic source.** This is now the wiki's earliest ingested alignment-topic source by 22 days, displacing [Forecasting rare language model behaviors](forecasting-rare-behaviors.md) (2025-02-25). It is also the earliest ingested *source overall* across all topics, predating the inaugural [Anthropic Economic Index](the-anthropic-economic-index.md) (2025-02-10) by one week.
- **Live-demo partner [UK AI Security Institute](../entities/uk-ai-security-institute.md).** First ingested instance of UK AISI participating in a live-demo red-team alongside Anthropic; predecessor of UK AISI's later collaboration on [Petri](../entities/petri.md) integration for sabotage-propensity assessment ([donating-open-source-petri](donating-open-source-petri.md)) and on [A small number of samples can poison LLMs of any size](small-samples-poison.md) (UK AISI + Anthropic + Alan Turing Institute + Oxford OATML + ETH Zurich).
