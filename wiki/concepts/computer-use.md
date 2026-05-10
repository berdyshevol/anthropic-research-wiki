---
type: concept
title: Computer use
slug: computer-use
created: 2026-05-10
updated: 2026-05-10
sources: [developing-computer-use, clio, visible-extended-thinking]
tags: [agents, multimodal, capability, screen-as-interface, prompt-injection]
---

# Computer use

A capability mode in which [Claude](../entities/claude.md) interacts with a graphical computer interface by *interpreting screenshots* and producing **mouse and keyboard actions** — moving the cursor, clicking, typing — rather than by calling structured APIs. Introduced as a public beta on **Claude 3.5 Sonnet (new)** in [Developing a computer use model](../sources/developing-computer-use.md) (2024-10-22), the wiki's earliest ingested source on Claude as a screen-driving agent and the originating context for every subsequent "Claude in the GUI / Claude in the browser" line in this wiki.

## What we know

### Founding capability claim

[Developing a computer use model](../sources/developing-computer-use.md) (2024-10-22) ships computer use on **Claude 3.5 Sonnet (new)** with three load-bearing claims:

- **Pixel-counting was critical.** Anthropic explicitly names training Claude to count pixels accurately as the prerequisite for reliable cursor-position-to-command translation ([developing-computer-use](../sources/developing-computer-use.md)).
- **Narrow training, broad generalization.** Trained only on simple programs (calculator, text editor) with no internet access, the model "rapidly generalized" beyond training distribution and demonstrated self-correction during multi-step tasks ([developing-computer-use](../sources/developing-computer-use.md)).
- **OSWorld 14.9% vs. next-best 7.7%; human 70–75%.** State-of-the-art at release on the GUI-task benchmark; humans well ahead. The wiki's earliest ingested numerical anchor on the [computer-use](computer-use.md) capability ([developing-computer-use](../sources/developing-computer-use.md)).

The release was framed as "a significant breakthrough in AI progress" while explicitly disclaiming production-grade reliability — performance is "slow and often error-prone," dragging and zooming are unsupported, and a "flipbook" screenshot loop misses short-lived UI events like notifications that appear and disappear between frames ([developing-computer-use](../sources/developing-computer-use.md)).

### Safety posture at launch

- **ASL-2 maintained** under Anthropic's [Responsible Scaling](../topics/policy.md) framework ([developing-computer-use](../sources/developing-computer-use.md)).
- **Three named risks**: [prompt injection](prompt-injection.md), intentional misuse, [election-related activities](election-integrity.md) (the third monitored with preventive nudges) ([developing-computer-use](../sources/developing-computer-use.md)). The third risk inherits the deployment-policy scaffolding (PVT, Usage Policy update, fine-tuned-Claude policy classifier, regional redirects) first described in [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06, ~4.5 months earlier).
- **Defense stack**: classifiers + abuse detection systems + a public **reference implementation on GitHub** for developers building on top of the API ([developing-computer-use](../sources/developing-computer-use.md)). The same three-layer posture (model-side training + classifiers + developer guidance) is the predecessor of the layered-defense framing later formalized in [Trustworthy agents in practice](../sources/trustworthy-agents.md) and operationalized at 1% Best-of-N ASR on Claude Opus 4.5 in [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md).

### How later sources extend the baseline

- **[Clio](clio.md) was deployed to monitor the rollout.** [Clio: A system for privacy-preserving insights into real-world AI use](../sources/clio.md) (2024-12-12) names "the **computer use** feature rollout" as one of two operational uses for the privacy-preserving conversation-analysis pipeline at the time of writing — the wiki's earliest ingested *deployment-monitoring* anchor on computer use ([clio](../sources/clio.md)).
- **Prompt-injection prevention rose 74% → 88% on Claude 3.7 Sonnet.** [Claude's extended thinking](../sources/visible-extended-thinking.md) (2025-02-24) reports the next-generation computer-use prompt-injection prevention rate at **88% (up from 74%)** with a **0.5% false-positive rate**, plus encrypted visible thoughts in rare harmful cases. The 74% baseline figure is the *successor* number to the threat model named here on Claude 3.5 Sonnet (new); this announcement supplies the originating context ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Browser-agent productization arrives later, on a different surface.** [Mitigating the risk of prompt injections in browser use](../sources/prompt-injection-defenses.md) (2025-11-24) ships the **[Claude for Chrome](../entities/claude-for-chrome.md)** beta after Claude Opus 4.5 reaches **1% attack success rate** against Anthropic's internal Best-of-N attacker. The browser-extension surface is a *productized* descendant of the screen-driving capability launched here, with DOM access (rather than pure pixel interpretation) as the tooling delta.

### Distinction from agent-computer interface (ACI)

[Computer use](computer-use.md) and [agent-computer interface (ACI)](agent-computer-interface.md) are different concepts:

- **ACI** is the *tool-design discipline* — what tool definitions should look like, what arguments they accept, what the docstrings say — coined in [Building Effective Agents](../sources/building-effective-agents.md) and developed empirically on the SWE-bench Verified solver in [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md). Tools are explicit APIs; the model consumes them through structured calls.
- **Computer use** is the *modality* — the model perceives a rendered screen and acts via mouse + keyboard, with no structured tool API mediating between intent and effect. Pixel-counting and screenshot interpretation are the load-bearing primitives; the screen *is* the interface.

The two are complementary: the [Claude for Chrome](../entities/claude-for-chrome.md) and Claude Code production stacks combine ACI-style structured tools with computer-use-style direct GUI manipulation depending on the surface.

## Open questions

- **Closing the human gap.** Claude at 14.9% vs. 70–75% humans on OSWorld at launch — Anthropic does not publish a forward trajectory in this announcement, and the next ingested computer-use number is a *prompt-injection prevention* rate rather than an OSWorld revisit ([developing-computer-use](../sources/developing-computer-use.md), [visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Continuous-input gestures.** Dragging and zooming are explicitly unsupported at launch; whether later Claude versions add these is not covered in any ingested source ([developing-computer-use](../sources/developing-computer-use.md)).
- **Flipbook perception of transient UI.** Short-lived notifications between screenshots are invisible to the model; whether Anthropic moves beyond the flipbook approach is not addressed in ingested sources ([developing-computer-use](../sources/developing-computer-use.md)).
- **Election-related-activity nudging.** The announcement names preventive nudges as the mitigation; no follow-up evaluation of nudge effectiveness has been ingested ([developing-computer-use](../sources/developing-computer-use.md)).

## Sources

- [Developing a computer use model](../sources/developing-computer-use.md) — 2024-10-22 — founding announcement on Claude 3.5 Sonnet (new); pixel-counting + narrow-training-broad-generalization recipe; OSWorld 14.9% vs. 7.7% next-best vs. 70–75% human; ASL-2 maintained; three risk categories named (prompt injection, intentional misuse, election-related activities); classifiers + abuse detection + GitHub reference implementation defense stack.
- [Clio: A system for privacy-preserving insights into real-world AI use](../sources/clio.md) — 2024-12-12 — names "the computer use feature rollout" as one of two operational uses for Clio at the time of writing; wiki's earliest ingested deployment-monitoring anchor on computer use.
- [Claude's extended thinking](../sources/visible-extended-thinking.md) — 2025-02-24 — Claude 3.7 Sonnet successor numbers: prompt-injection prevention 74% → 88% at 0.5% false-positive rate, encrypted visible thoughts in rare harmful cases; OSWorld also named in the agentic-step-up section.

## Related

- Concept: [Prompt injection](prompt-injection.md) — central security threat for the screen-as-interface modality.
- Concept: [Agent-computer interface (ACI)](agent-computer-interface.md) — tool-design discipline; complementary, not the same as computer use.
- Concept: [AI agents](agents.md) — the broader architectural frame in which computer use sits as one tool/environment combination.
- Entity: [Claude](../entities/claude.md) — Claude 3.5 Sonnet (new) is the founding model.
- Entity: [Claude for Chrome](../entities/claude-for-chrome.md) — productized browser-agent descendant.
- Topic: [Product](../topics/product.md)
- Topic: [Policy](../topics/policy.md)
