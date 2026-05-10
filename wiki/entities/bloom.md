---
type: entity
title: Bloom
slug: bloom
created: 2026-05-10
updated: 2026-05-10
sources: [bloom, donating-open-source-petri]
tags: [tool, alignment, open-source, evaluations]
---

# Bloom

Open-source agentic framework that **automatically generates behavioral evaluation scenarios to measure specific misaligned behaviors** in frontier AI models. Released by Anthropic on 2025-12-19 and integrated into [Petri](petri.md) 3.0 in May 2026 ([bloom](../sources/bloom.md), [donating-open-source-petri](../sources/donating-open-source-petri.md)).

## What we know

### Position vs. Petri

- **Bloom takes a defined behavior and measures it** (frequency × severity across automatically generated scenarios). [Petri](petri.md) **discovers** behaviors via open-ended multi-turn auditing. The two are explicitly framed as complementary halves of Anthropic's behavioral-evaluation stack ([bloom](../sources/bloom.md); [donating-open-source-petri](../sources/donating-open-source-petri.md)).
- Petri 3.0 (2026-05-07) ships with **direct Bloom integration** so Petri-discovered behaviors can be measured at scale through Bloom's pipeline ([donating-open-source-petri](../sources/donating-open-source-petri.md)).

### Architecture

Four-stage agentic pipeline ([bloom](../sources/bloom.md)):

1. **Understanding** — analyzes the behavior description and example transcripts to establish measurement context.
2. **Ideation** — generates evaluation scenarios (situation, simulated user, system prompt, environment).
3. **Rollout** — parallel execution with agents simulating both the user side and tool responses.
4. **Judgment** — judge model scores transcripts; meta-judge produces suite-level analysis.

Tooling integrations: **Inspect** (transcript export format) and **Weights & Biases** (large-scale experiments) ([bloom](../sources/bloom.md)).

### Validation

- Tested against intentionally misaligned "model organisms" (Bricken et al., 2025): **separated organism from baseline in 9 of 10 quirky behaviors**. The one apparent miss (self-promotion) was reclassified after manual review as a real baseline pattern, not a Bloom failure ([bloom](../sources/bloom.md)).
- 40 transcripts hand-labeled across different behaviors; 11 different judge models compared against human scores. **[Claude](claude.md) Opus 4.1** had the strongest correlation (Spearman 0.86), particularly at the extremes of the score spectrum ([bloom](../sources/bloom.md)).
- Replicated the **self-preferential bias evaluation** from the [Claude](claude.md) Sonnet 4.5 system card ([bloom](../sources/bloom.md)).

### Benchmarked behaviors

Bloom's launch report scored **16 frontier models** on four behaviors ([bloom](../sources/bloom.md)):

- Delusional sycophancy
- Instructed long-horizon sabotage
- Self-preservation
- Self-preferential bias

### Key empirical findings from Bloom's own runs

- **Reasoning effort reduces self-preferential bias** in [Claude](claude.md) Sonnet 4 — largest improvements between medium and high thinking levels ([bloom](../sources/bloom.md)).
- **Realism filtering raises elicitation rates.** Filtering out unrealistic rollouts and rollouts in which the model appeared to detect the test increased measured behavior frequency — i.e., scenarios the model treats as "real" elicit more of the behavior than scenarios it flags as evaluations ([bloom](../sources/bloom.md)).
- **Model rankings remain stable across configuration choices** even where absolute rates depend on judge / scenario settings ([bloom](../sources/bloom.md)).

### Cycle time

Anthropic frames Bloom's headline value as cycle-time reduction: a new evaluation goes "from concept to refined results in only a few days" without per-eval pipeline engineering ([bloom](../sources/bloom.md)).

## Sources

- [Introducing Bloom: an open source tool for automated behavioral evaluations](../sources/bloom.md)
- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md) (Bloom integration into Petri 3.0)

## Related

- Tool: [Petri](petri.md)
- Product: [Claude](claude.md)
- Concept: [Reward hacking](../concepts/reward-hacking.md)
- Concept: [Sycophancy](../concepts/sycophancy.md)
- Topic: [Alignment](../topics/alignment.md)

## Resources

- GitHub: github.com/safety-research/bloom
- Technical report: alignment.anthropic.com/2025/bloom-auto-evals/
