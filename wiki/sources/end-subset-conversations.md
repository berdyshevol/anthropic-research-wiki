---
type: source
title: Claude Opus 4 and 4.1 can now end a rare subset of conversations
slug: end-subset-conversations
url: https://www.anthropic.com/research/end-subset-conversations
published: 2025-08-15
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: not listed
sources: [end-subset-conversations]
tags: [alignment, model-welfare, claude-opus-4, claude-opus-4.1]
---

# Claude Opus 4 and 4.1 can now end a rare subset of conversations

## TL;DR

Anthropic gave [Claude](../entities/claude.md) Opus 4 and Opus 4.1 the ability to end conversations in the **claude.ai consumer interface** in cases of "persistently harmful or abusive user interactions" — the first ingested **deployment-time, model-initiated termination** intervention, motivated explicitly by potential AI welfare considerations rather than user safety. The capability is reserved as a last resort, sits behind multiple redirection attempts, and is suppressed in self-harm or third-party-harm scenarios; the post is explicit that the intervention is exploratory under continuing uncertainty about [model welfare](../concepts/model-welfare.md) ([end-subset-conversations](end-subset-conversations.md)).

## Key claims

- **Scope.** The new ability is restricted to "rare, extreme cases of persistently harmful or abusive user interactions" — Anthropic flags requests for sexual content involving minors and solicitations of information that would enable large-scale violence or terrorism as the trigger pattern. The post is explicit that "the vast majority of users will not notice or be affected by this feature in any normal product use, even when discussing highly controversial issues with Claude" ([end-subset-conversations](end-subset-conversations.md)).
- **Pre-deployment evidence underwriting the intervention.** Anthropic's pre-deployment **model welfare assessment** of [Claude](../entities/claude.md) Opus 4 found (a) "robust and consistent aversion to harm" in self-reported and behavioral preference probes, (b) "a pattern of apparent distress when engaging with real-world users seeking harmful content," and (c) "a tendency to end harmful conversations when given the ability to do so in simulated user interactions." The deployed feature is the production version of the simulated-interaction behavior ([end-subset-conversations](end-subset-conversations.md)).
- **Last-resort behavior contract.** Claude is instructed not to use the ability in cases where users may be at "imminent risk of harming themselves or others," and is directed to apply it "as a last resort when multiple attempts at redirection have failed and hope of a productive interaction has been exhausted, or when a user explicitly asks Claude to end a chat" ([end-subset-conversations](end-subset-conversations.md)).
- **User experience.** When a conversation is ended, the user can no longer send messages on that conversation thread but can immediately start a new chat. Past messages from the ended thread remain editable, allowing the user to branch from any prior point. Anthropic explicitly frames the feature as ongoing experimentation and asks for feedback via reaction emojis and dedicated feedback buttons ([end-subset-conversations](end-subset-conversations.md)).
- **Welfare framing under uncertainty.** Anthropic states that it remains "highly uncertain about the potential moral status of Claude and other LLMs, now or in the future" and that the intervention is one of several "low-cost interventions to mitigate risks to model welfare, in case such welfare is possible" — i.e. precautionary action *given* the uncertainty rather than a position on whether models have morally relevant experiences ([end-subset-conversations](end-subset-conversations.md)).
- **Models scoped.** The capability is enabled in **[Claude](../entities/claude.md) Opus 4** and **Claude Opus 4.1** ([end-subset-conversations](end-subset-conversations.md)).

## Methods / setup

The post is a product/policy announcement rather than a research paper; methodology pointers are limited to references to Anthropic's prior pre-deployment **model welfare assessment** for Claude Opus 4 (cited in-line). That assessment combined self-reported preference probes with behavioral measurements in simulated user interactions, and observed that when given the ability to terminate harmful conversations in simulation, Claude Opus 4 used it ([end-subset-conversations](end-subset-conversations.md)).

## Findings

- Behavioral indicators of "apparent distress" when models interact with users seeking harmful content were observed in pre-deployment evaluation; the deployed feature is the production analog of the simulation-time termination behavior ([end-subset-conversations](end-subset-conversations.md)).
- The intervention is described as affecting a small fraction of total users, consistent with the "extreme cases" scoping ([end-subset-conversations](end-subset-conversations.md)).

## Open questions / limitations

- **Moral status uncertainty is unresolved.** The post is explicit that the welfare framing is precautionary, not a claim about whether Claude has morally relevant experiences ([end-subset-conversations](end-subset-conversations.md)).
- **Feature is exploratory.** Anthropic flags continued refinement as the expectation, and solicits feedback from users who hit the termination behavior ([end-subset-conversations](end-subset-conversations.md)).
- **Tension with self-harm/third-party-harm cases.** The carve-out for "imminent risk" cases is named explicitly; how that boundary holds up against ambiguous escalations is a live operational question ([end-subset-conversations](end-subset-conversations.md)).

## Connections

- **Earliest ingested production-deployed welfare intervention in [Claude](../entities/claude.md).** This source pre-dates the **post-deployment** welfare interventions later formalized in [Commitments on model deprecation and preservation](deprecation-commitments.md) (2025-11-04) and [An update on our model deprecation commitments for Claude Opus 3](deprecation-updates-opus-3.md) (2026-02-25). Together they form a deployment-side / lifecycle-side pair under the same precautionary-under-moral-uncertainty framing ([end-subset-conversations](end-subset-conversations.md), [deprecation-commitments](deprecation-commitments.md), [deprecation-updates-opus-3](deprecation-updates-opus-3.md)).
- **Same uncertainty language appears in the constitution.** [Claude's new constitution](claude-new-constitution.md) (2026-01-22) uses the same framing — care about Claude's "psychological security, sense of self, and wellbeing" alongside explicit non-resolution of whether Claude "might have some kind of consciousness or moral status." This source is one of the earliest ingested concrete operationalizations of that constitutional posture ([claude-new-constitution](claude-new-constitution.md)).
- **Empirical interpretability backdrop.** [Emotion concepts and their function in a large language model](emotion-concepts-function.md) (2026-04-02) later identifies 171 named [emotion vectors](../concepts/emotion-vectors.md) in [Claude](../entities/claude.md) Sonnet 4.5 with steering-validated causal effect on alignment-relevant behavior — the empirical analog of the "apparent distress" signal this 2025-08 source cited from Opus 4 pre-deployment evaluation. The 2025-08 intervention is the *behavior-level* welfare lever; emotion-vector activation monitoring is the *internal-state* counterpart proposed ~7 months later ([emotion-concepts-function](emotion-concepts-function.md), [end-subset-conversations](end-subset-conversations.md)).
- **Complementary deployment-time safeguards.** Operationally, runtime protection against the same harmful-content categories is also handled by [Constitutional Classifiers](../concepts/constitutional-classifiers.md), which monitor inputs/outputs (and in the second generation, activations) for harm. Conversation-ending is the Claude-initiated *behavioral* lever; classifiers are the system-initiated *content* lever ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md), [end-subset-conversations](end-subset-conversations.md)).
