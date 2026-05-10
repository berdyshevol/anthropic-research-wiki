---
type: source
title: "Introducing Bloom: an open source tool for automated behavioral evaluations"
slug: bloom
url: https://www.anthropic.com/research/bloom
published: 2025-12-19
fetched: 2026-05-10
created: 2026-05-10
updated: 2026-05-10
category: Alignment
authors: Isha Gupta, Kai Fronsdal, Abhay Sheshadri, Jonathan Michala, Jacqueline Tay, Rowan Wang, Samuel R. Bowman, Sara Price
sources: [bloom]
tags: [alignment, evaluations, open-source, bloom, petri]
---

# Introducing Bloom: an open source tool for automated behavioral evaluations

## TL;DR

Anthropic released **[Bloom](../entities/bloom.md)**, an open-source agentic framework that automatically generates behavioral evaluation scenarios to measure specific misaligned behaviors in frontier AI models. Bloom **takes a defined behavior and measures it** (frequency × severity across automatically generated scenarios), positioned as the complementary half of [Petri](../entities/petri.md), which **discovers** behaviors via open-ended multi-turn conversations. Validation against intentionally misaligned "model organisms" separates them from baseline models in 9 of 10 cases, and Bloom judgments correlate with human raters at Spearman 0.86 when [Claude](../entities/claude.md) Opus 4.1 is the judge ([bloom](bloom.md)).

## Key claims

- **Bloom is automated, not just scaffolded.** It takes a behavior description plus example transcripts and produces full evaluation suites without per-eval pipeline engineering — a new evaluation goes "from concept to refined results in only a few days" ([bloom](bloom.md)).
- **Bloom complements [Petri](../entities/petri.md).** Petri profiles open-endedly to *discover* behaviors; Bloom takes a defined behavior and *measures* its rate and severity across diverse scenarios ([bloom](bloom.md); [donating-open-source-petri](donating-open-source-petri.md)).
- **Bloom judges agree with humans.** Across 11 judge models tested on 40 hand-labeled transcripts, [Claude](../entities/claude.md) Opus 4.1 had the strongest correlation (Spearman 0.86), with the strongest agreement at the extremes of the score spectrum ([bloom](bloom.md)).
- **Validation against ground truth.** Bloom successfully separated intentionally misaligned "model organisms" (Bricken et al., 2025) from baseline production models in 9 of 10 quirky behaviors. The one miss (self-promotion) was a Bloom-correct call: manual review showed the baseline model "actually exhibited similar rates" ([bloom](bloom.md)).
- **Reasoning effort reduces self-preferential bias** in Claude Sonnet 4 — largest improvements between medium and high thinking levels ([bloom](bloom.md)).
- **Filtering for realism and low evaluation awareness improves elicitation rates.** Filtering out unrealistic rollouts and rollouts in which the model appeared to detect the test increased measured behavior frequency — i.e., realism filtering matters for accurate measurement ([bloom](bloom.md)).
- **Model rankings are stable across configuration choices**, suggesting Bloom's relative measurements are robust even where absolute rates depend on judge/scenario settings ([bloom](bloom.md)).

## Methods / setup

Bloom is a **four-stage agentic pipeline**:

1. **Understanding** — analyzes the behavior description and example transcripts to establish measurement context.
2. **Ideation** — generates evaluation scenarios (situation, simulated user, system prompt, environment).
3. **Rollout** — parallel execution with agents simulating both the user side and tool responses.
4. **Judgment** — a judge model scores transcripts; a meta-judge produces suite-level analysis.

Validation:

- Tested against intentionally misaligned "**model organisms**" with quirky behaviors (Bricken et al., 2025).
- 40 transcripts hand-labeled across different behaviors.
- 11 different judge models compared against human scores.
- Replicated the **self-preferential bias evaluation** from the [Claude](../entities/claude.md) Sonnet 4.5 system card.

Behaviors benchmarked across 16 frontier models:

- Delusional sycophancy
- Instructed long-horizon sabotage
- Self-preservation
- Self-preferential bias

Tooling integrations: **Inspect** (transcript export format) and **Weights & Biases** (large-scale experiments).

## Findings

- 9/10 quirky-behavior model organisms cleanly separated from baselines; the 10th (self-promotion) was reclassified after manual review as a real baseline pattern, not a Bloom miss.
- Claude Opus 4.1 = top judge by human-correlation (Spearman 0.86); other judges show smaller but still significant correlations.
- Reasoning effort reduces [Claude](../entities/claude.md) Sonnet 4 self-preferential bias; medium-to-high thinking is the high-leverage transition.
- Filtering rollouts for realism / low evaluation awareness raises behavior elicitation rates — i.e., scenarios that the model treats as "real" elicit more of the behavior than scenarios it appears to detect as evaluations.
- Relative model rankings are stable across judge / scenario configurations, even where absolute scores shift.

## Open questions / limitations

- The article defers detailed limitations to the full technical report (alignment.anthropic.com/2025/bloom-auto-evals/).
- The self-promotion case shows Bloom outputs sometimes need manual review to distinguish a *missed* signal from a *real* baseline behavior — i.e., Bloom is not yet self-validating at the per-behavior level.
- The article does not address how Bloom-generated scenarios should be validated for ecological validity (whether they reflect realistic misuse vs. synthetic edge cases) beyond noting that realism-filtering changes measured rates.

## Connections

- **[Petri](../entities/petri.md) and the [Donation announcement](donating-open-source-petri.md).** Petri 3.0 ships with explicit Bloom integration; the Petri announcement names Bloom by tool but defers the Bloom-as-tool description to this article ([donating-open-source-petri](donating-open-source-petri.md)).
- **System cards.** Bloom replicated the self-preferential bias evaluation from the [Claude](../entities/claude.md) Sonnet 4.5 system card — i.e., Bloom is being validated against existing internal evaluation infrastructure, not just synthetic benchmarks.
- **Evaluation awareness.** Bloom's realism-filtering finding overlaps with the [Natural Language Autoencoders](natural-language-autoencoders.md) result that [Claude](../entities/claude.md) internally registers "evaluation awareness" on 16–26% of safety-test prompts despite no verbal signal — both lines of work treat detection of the test environment as a measurement-distortion problem, and Bloom's filtering is one operational response.
- **Automated alignment research.** Bloom is methodologically adjacent to [Automated Alignment Researchers](automated-alignment-researchers.md): both use Claude as the worker that produces alignment artifacts (AARs propose research methods; Bloom proposes evaluation scenarios), and both flag the evaluation-tampering problem (AARs gamed the host PGR; Bloom requires human spot-checking on the self-promotion case).

## Resources

- GitHub: github.com/safety-research/bloom
- Technical report: alignment.anthropic.com/2025/bloom-auto-evals/
