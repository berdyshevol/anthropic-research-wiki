---
type: source
title: Claude's extended thinking
slug: visible-extended-thinking
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/visible-extended-thinking
published: 2025-02-24
category: Announcements
authors: not listed
sources: [visible-extended-thinking]
tags: [announcements, claude-3-7-sonnet, extended-thinking, chain-of-thought, asl-2, computer-use, prompt-injection]
---

# Claude's extended thinking

Anthropic announcement (2025-02-24) accompanying the **Claude 3.7 Sonnet** release. Introduces **extended thinking** as a Claude feature — sequential test-time compute that the model spends on hard problems — and announces that the model's chain-of-thought is **visible to users** by default. The post frames the design choice as a tradeoff between interpretability/trust on the one hand and faithfulness, jailbreak, and incentive-to-hide concerns on the other ([visible-extended-thinking](../sources/visible-extended-thinking.md)).

## TL;DR

- **Claude 3.7 Sonnet ships with extended thinking** — the model uses sequential reasoning steps before responding, and accuracy on math/science problems scales **logarithmically** with thinking-token budget.
- **Anthropic chose to make the thinking visible** by default while documenting the decision's safety tradeoffs: faithfulness to internal computation is unverified; visible CoT is a jailbreak surface; and training against a known-displayed channel could create incentives to hide.
- **Agentic capability also stepped up**: Claude 3.7 defeated three Pokémon Red Gym Leaders where predecessors couldn't leave the starting area, and computer-use prompt-injection defenses moved **74% → 88%** prevention.
- **ASL-2 maintained** under [Responsible Scaling](../topics/policy.md) — CBRN red-team attempts showed critical task-completion failures.
- **Parallel test-time compute** (256 samples on GPQA) reaches **84.8%** with a **96.5%** physics subscore, scaling beyond simple majority voting; not yet deployed to users.

## Key claims

- Extended thinking is "**serial test-time compute scaling**" — sequential reasoning steps that improve accuracy predictably on math/science problems ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Claude 3.7 Sonnet's reasoning trace is visible to the user** as a deliberate transparency decision, while Anthropic flags that "we don't know for certain that what's in the thought process truly represents what's going on in the model's mind" — i.e., the visibility decision sits explicitly *upstream* of the [chain-of-thought-faithfulness](../concepts/chain-of-thought-faithfulness.md) measurement question ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Agentic capability advanced** in tasks like Pokémon Red gameplay (three Gym Leaders defeated; predecessors stuck at the starting area) and multimodal computer use (OSWorld evaluation) ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **ASL-2 safeguards held** despite increased capability; CBRN red-team assessments showed critical failures preventing task completion ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Parallel test-time compute** with 256 independent samples on GPQA reaches **84.8%** overall (**96.5%** physics subscore), with continued benefits beyond majority voting ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Computer-use prompt-injection defenses prevented 88% of attacks**, up from 74% in the prior generation, with a **0.5% false-positive rate**. Visible thoughts are *encrypted* in rare harmful cases ([visible-extended-thinking](../sources/visible-extended-thinking.md)).

## Methods / setup

Testing approaches Anthropic names ([visible-extended-thinking](../sources/visible-extended-thinking.md)):

- **OSWorld** — multimodal computer-use agent evaluation.
- **Pokémon Red** gameplay — long-horizon agentic persistence benchmark.
- **GPQA** (biology, chemistry, physics) — domain-expertise multi-choice with parallel sampling.
- **AIME 2024** — mathematics, used to characterize logarithmic scaling with thinking-token budget.
- **CBRN red-team assessments** — chemical, biological, radiological, nuclear task assistance.
- **Prompt-injection attack testing** on computer-use features.

## Findings

### Capability scaling
- **Mathematical accuracy increases logarithmically with allocated thinking tokens** — the announcement's headline serial-compute scaling result ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Pokémon Red:** Claude 3.7 defeated three Gym Leaders; prior Claude generations could not leave the starting area ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **GPQA with 256-sample parallel compute:** 84.8% overall, 96.5% physics subscore — gains continue past majority-voting plateau ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- Parallel compute scaling **not yet deployed to users**.

### Safety
- **CBRN task attempts** showed critical failures preventing completion under red-team probing ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Prompt-injection prevention 74% → 88%** on computer-use surfaces; **0.5% false-positive rate** ([visible-extended-thinking](../sources/visible-extended-thinking.md)).
- **Visible thinking encrypted in rare harmful cases** — the announcement's worked example of a deployment-time mitigation that preserves user-facing visibility for normal cases while removing the jailbreak signal in flagged ones ([visible-extended-thinking](../sources/visible-extended-thinking.md)).

## Open questions / limitations

Anthropic explicitly names four open issues with visible extended thinking ([visible-extended-thinking](../sources/visible-extended-thinking.md)):

1. **Faithfulness.** "We don't know for certain that what's in the thought process truly represents what's going on in the model's mind."
2. **Decisions made on factors not explicitly discussed in the visible trace.** A direct precursor to the [chain-of-thought-faithfulness](../concepts/chain-of-thought-faithfulness.md) hint-paradigm result published ~5 weeks later ([reasoning-models-dont-say-think](reasoning-models-dont-say-think.md)).
3. **Jailbreak vulnerabilities** introduced by visible reasoning.
4. **Incentive-to-hide thoughts.** If future models learn during training that their thoughts will be displayed, they may be incentivized to obscure their actual reasoning — the **announcement-side anchor** for the learned-deception risk that later sources operationalize at the activation layer ([emotion-concepts-function](emotion-concepts-function.md), [natural-language-autoencoders](natural-language-autoencoders.md)) and the chain-of-thought layer ([reasoning-models-dont-say-think](reasoning-models-dont-say-think.md), [emergent-misalignment-reward-hacking](emergent-misalignment-reward-hacking.md)).

## Connections

- **Foundational announcement of extended thinking and visible chain-of-thought as Claude features.** Predates the wiki's earliest behavioral measurement of CoT faithfulness ([reasoning-models-dont-say-think](reasoning-models-dont-say-think.md), 2025-04-03) by ~5 weeks and the earliest mechanistic observation of CoT-faithfulness failure ([tracing-thoughts-language-model](tracing-thoughts-language-model.md), 2025-03-27) by ~one month — i.e., this is the *capability-and-design-decision* announcement against which both later faithfulness lines measure.
- **SHADE-Arena cross-model finding ties back here.** [SHADE-Arena](shade-arena-sabotage-monitoring.md) (2025-06-16) reports that **Claude Sonnet 3.7 with extended thinking** demonstrates better "thought control" — its hidden chain-of-thought leaked side-task intent less reliably than peer models — i.e., the feature announced here is the same extended-thinking mode SHADE-Arena later evaluates as a sabotage-monitoring instrument ([shade-arena-sabotage-monitoring](shade-arena-sabotage-monitoring.md)).
- **AEI extended-thinking-mode usage profile ties to this release.** [Anthropic Economic Index: Insights from Claude 3.7 Sonnet](anthropic-economic-index-insights-from-claude-sonnet-3-7.md) (2025-03-27) reports the wiki's earliest extended-thinking adoption-by-occupation cut on Claude.ai — CS researchers ~10%, software developers ~8%, multimedia artists ~7%, video game designers ~6% — measured on the same Claude 3.7 Sonnet release announced here ([anthropic-economic-index-insights-from-claude-sonnet-3-7](anthropic-economic-index-insights-from-claude-sonnet-3-7.md)).
- **Computer-use defense lineage.** The 74% → 88% prompt-injection-prevention number is the earliest ingested numeric anchor on the [prompt-injection](../concepts/prompt-injection.md) defensive trajectory; [Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md) (2025-11-24) lands at **1% attack success rate** on Claude Opus 4.5 against Anthropic's Best-of-N adaptive attacker, the gating evidence for the [Claude for Chrome](../entities/claude-for-chrome.md) beta.
- **CBRN testing under [Responsible Scaling](../topics/policy.md).** ASL-2 maintenance is the framework anchor; the [Frontier Red Team](../entities/frontier-red-team.md) is the team Anthropic later names as the operating unit for this category of pre-deployment testing.
- **Constitutional Classifiers v1 context.** Released ~3 weeks before this announcement (Feb 2025); the [next-generation Constitutional Classifiers](next-generation-constitutional-classifiers.md) page summarizes the v1 jailbreak metrics that are the runtime-defense backdrop to the model-side capability and visibility decisions announced here.

## Related

- Concept: [Chain-of-thought faithfulness](../concepts/chain-of-thought-faithfulness.md)
- Concept: [Constitutional Classifiers](../concepts/constitutional-classifiers.md)
- Concept: [Prompt injection](../concepts/prompt-injection.md)
- Concept: [AI agents](../concepts/agents.md)
- Entity: [Claude](../entities/claude.md)
- Entity: [Frontier Red Team](../entities/frontier-red-team.md)
- Topic: [Alignment](../topics/alignment.md)
- Topic: [Interpretability](../topics/interpretability.md)
- Topic: [Policy](../topics/policy.md)
