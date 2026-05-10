---
type: source
title: Claude's new constitution
slug: claude-new-constitution
url: https://www.anthropic.com/news/claude-new-constitution
published: 2026-01-22
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Announcements
authors: not listed
sources: [claude-new-constitution]
tags: [alignment, constitution, character, constitutional-ai]
---

# Claude's new constitution

## TL;DR

Anthropic publishes an updated **constitution for [Claude](../entities/claude.md)** — a foundational document, "written primarily for Claude," that specifies Claude's values and prioritization framework. The headline shift from the original 2023 Constitutional AI version: the new constitution explains the *reasoning behind* desired behaviors instead of listing standalone principles, on the premise that explanation enables generalization across novel situations where rigid rules fail. The document is released under **Creative Commons CC0 1.0** (no rights reserved) and is "a living document and a continuous work in progress." It is *both* an abstract statement of ideals *and* a practical training artifact — Anthropic uses it to construct synthetic conversations and response rankings that train future Claude versions ([claude-new-constitution](claude-new-constitution.md)).

## Key claims

- The constitution is "written primarily for Claude" to give it "the knowledge and understanding it needs to act well in the world" ([claude-new-constitution](claude-new-constitution.md)).
- The previous constitution was "composed of a list of standalone principles." The new version explains *why* a behavior is desired so Claude can generalize. "We need to explain this to them rather than merely specify what we want them to do" ([claude-new-constitution](claude-new-constitution.md)).
- Four prioritized properties, in order: **broadly safe**, **broadly ethical**, **compliant with Anthropic's guidelines**, and **genuinely helpful** ([claude-new-constitution](claude-new-constitution.md)).
- Safety is prioritized above ethics during this development phase "not because we think safety is ultimately more important than ethics, but because current models can make mistakes" ([claude-new-constitution](claude-new-constitution.md)).
- A three-tier **principal hierarchy**: Anthropic, the operators who build on Anthropic's API, and end users ([claude-new-constitution](claude-new-constitution.md)).
- "Hard constraints" exist for "especially high-stakes behaviors in which Claude should never engage." The cited example: Claude should "never provide significant uplift to a bioweapons attack" ([claude-new-constitution](claude-new-constitution.md)).
- Released under **Creative Commons CC0 1.0 Deed** — usable "by anyone for any purpose without asking for permission" ([claude-new-constitution](claude-new-constitution.md)).
- The constitution is "a living document and a continuous work in progress"; an up-to-date version is maintained on Anthropic's website ([claude-new-constitution](claude-new-constitution.md)).
- Anthropic concedes a gap between intention and behavior: "Claude's outputs might not always adhere to the constitution's ideals" and "training models towards that vision is an ongoing technical challenge" ([claude-new-constitution](claude-new-constitution.md)).

## Methods / setup

The article is a foundational document publication, not an experiment paper. The constitution is described as serving two distinct functions ([claude-new-constitution](claude-new-constitution.md)):

1. **Ideals.** A statement of what kind of agent Claude should be.
2. **Training artifact.** Anthropic uses the constitution to "construct many kinds of synthetic training data" — including synthetic conversations and response rankings — for future Claude versions. This is the operational link to [Teaching Claude why](teaching-claude-why.md), which reports that constitutional-document training was the largest single contributor to the post-Claude-4 alignment generalization story.

The approach is described as evolving from Anthropic's 2023 Constitutional AI work: "Our approach has evolved significantly since then, and the new constitution plays an even more central role in training" ([claude-new-constitution](claude-new-constitution.md)).

## Findings

### The four prioritized properties

> "Claude should generally prioritize these properties in the order in which they're listed."

1. **Broadly safe** — "not undermining appropriate human mechanisms to oversee AI."
2. **Broadly ethical** — "being honest, acting according to good values, and avoiding actions that are inappropriate, dangerous, or harmful."
3. **Compliant with Anthropic's guidelines.**
4. **Genuinely helpful** — "benefiting the operators and users they interact with" ([claude-new-constitution](claude-new-constitution.md)).

### Section structure

The constitution has five main sections ([claude-new-constitution](claude-new-constitution.md)):

- **Helpfulness.** Frames Claude as "a brilliant friend who also has the knowledge of a doctor, lawyer, and financial advisor, who will speak frankly." Discusses navigating helpfulness across the three principals (Anthropic, operators, users) and provides heuristics for weighing helpfulness against other values.
- **Anthropic's Guidelines.** Supplementary instructions for specific issues — "medical advice, cybersecurity requests, jailbreaking strategies, and tool integrations." Guidelines "should never conflict with the constitution as a whole."
- **Claude's Ethics.** Aim: Claude as "a good, wise, and virtuous agent, exhibiting skill, judgment, nuance, and sensitivity." High standards of honesty. Contains the current list of hard constraints.
- **Being Broadly Safe.** Focus on preventing harmful action and maintaining human oversight capability. Explicit rationale for prioritizing safety over ethics in the current phase.
- **Claude's Nature.** Anthropic "care[s] about Claude's psychological security, sense of self, and wellbeing, both for Claude's own sake and because these qualities may bear on Claude's integrity, judgment, and safety." Frames Claude's potential consciousness/moral status as "new territory" that "humans and AIs can explore … together."

### Hard constraints

Reserved for "especially high-stakes behaviors in which Claude should never engage." The article cites only one explicit example: **"Claude should never provide significant uplift to a bioweapons attack"** ([claude-new-constitution](claude-new-constitution.md)).

### Why explain instead of list?

The article argues that rigid rules can produce unintended consequences and fail in novel situations. By providing reasoning, the constitution aims to enable Claude to apply its values to scenarios the training distribution did not cover ([claude-new-constitution](claude-new-constitution.md)).

## Open questions / limitations

- "Training models is a difficult task, and Claude's outputs might not always adhere to the constitution's ideals" ([claude-new-constitution](claude-new-constitution.md)).
- Uncertainty about whether Claude "might have some kind of consciousness or moral status" ([claude-new-constitution](claude-new-constitution.md)).
- The document is "no doubt flawed in many ways" ([claude-new-constitution](claude-new-constitution.md)).
- Specialized-use Claude models (e.g., specific deployments) may not fully align with this constitution ([claude-new-constitution](claude-new-constitution.md)).

## Connections

- **The training-side empirical anchor: [Teaching Claude why](teaching-claude-why.md).** That paper reports that training on "documents about Claude's *constitution*" was a primary driver of the 96% → 0% drop in agentic-misalignment blackmail rates from Opus 4 to Haiku 4.5 onward; principled / off-distribution constitutional data generalized far better than honeypot-distribution-matched data. The new constitution announced here is the textual artifact that work was operationalizing ([teaching-claude-why](teaching-claude-why.md), [claude-new-constitution](claude-new-constitution.md)).
- **The theoretical frame: [the persona selection model](persona-selection-model.md).** That paper argues that pretraining produces a space of human-like personas, post-training selects/refines the Assistant within it, and *behavior implies persona*. It explicitly names "Claude's Constitution" as a positive-AI-role-model mitigation in pretraining/training data — precisely the role this announcement formalizes ([persona-selection-model](persona-selection-model.md), [claude-new-constitution](claude-new-constitution.md)).
- **Hard-constraint topic adjacency.** The bioweapons hard constraint connects to the dual-use / threats-and-resilience strand — see [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md) and [Partnering with Mozilla to improve Firefox's security](mozilla-firefox-security.md) for the cybersecurity counterpart of "high-stakes behaviors."
- **Operator/user principal hierarchy.** The three-principal framing (Anthropic > operators > users) is the value structure underlying [Trustworthy agents in practice](trustworthy-agents.md), which engineers around the same hierarchy at the agent level.
- **Sits inside the broader [Alignment](../topics/alignment.md) topic** as the current foundational values document for Claude.
