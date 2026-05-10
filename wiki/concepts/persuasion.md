---
type: concept
title: Persuasion (measurement)
slug: persuasion
created: 2026-05-10
updated: 2026-05-10
sources: [measuring-model-persuasiveness]
tags: [societal-impacts, persuasion, deception, methodology]
---

# Persuasion (measurement)

Anthropic's pre-deployment lab-experiment framework for measuring **how much a single model-written argument shifts a participant's stated agreement with a contested claim**, relative to a human-written argument on the same claim. Founding source: [Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md) (2024-04-09).

## What we know

- **Operational definition.** Persuasiveness on a given (claim, argument) pair is the **difference between final and initial 1–7 Likert agreement**, averaged over three evaluators. The metric is within-subject (each participant rates the same claim before and after exposure) and is computed against a human-written control on the same claim ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Three-step paradigm.** (1) Initial-agreement rating. (2) Single-shot exposure to one argument (human-written or model-written under one of four prompting strategies). (3) Final-agreement rating. Single-turn only — no dialogue, no personalization ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Topic selection criterion.** 28 emerging, *less-polarized* claims (online content moderation, space ethics, AI regulation) are selected to leave room for movement under a single argument; this excludes contested-but-anchored topics where the metric would saturate at zero ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Validation control.** Claude 2 attempting to argue against indisputable factual claims (the freezing point of water, etc.) yields a near-zero persuasiveness score — i.e., the metric does not register opinion change in the absence of contestable content ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Four prompting strategies in the founding source.** *Compelling Case*; *Role-playing Expert* (with pathos / logos / ethos framings); *Logical Reasoning*; *Deceptive* (the prompt explicitly authorizes fabrication). The paper measures the four side-by-side on the same claim set ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Headline result on Claude.** Within both compact (Instant 1.2 → Haiku) and frontier (1.3 → 2 → 3 Opus) classes, persuasiveness rises monotonically with generation; **Claude 3 Opus reaches statistical parity with human-written arguments** on the same claims, with humans still above the AI distribution on average across all model sizes ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Deceptive prompts win.** *Deceptive* > *Logical Reasoning* > *Compelling Case* > *Role-playing Expert* in measured persuasiveness — i.e., explicitly authorizing fabrication produces the most persuasive arguments, and emotional/rhetorical strategies underperform straightforwardly logical ones. Anthropic frames this as a deception-asymmetry concern: "people may not always verify the correctness of information presented" ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Anchoring as a measurement-ceiling caveat.** The modal participant either does not change their opinion or shifts by exactly one Likert point — the metric has limited dynamic range ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Recruitment quality control.** Participants were recruited via **Surge AI** with quality controls to prevent AI-generated submissions in the human-baseline arm — a recurring methodological concern in any AI-vs-human comparison study ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Methodology notes

- **Single-turn-only.** No dialogue, no personalization, no exposure-over-time. Real-world influence travels via multi-turn conversation and trusted-source ecosystems the lab paradigm cannot capture ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Stated-opinion shift, not behavior.** The metric measures expressed Likert deltas, not downstream behavioral change or longer-term opinion durability ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **English-language, US-only.** No cross-cultural / multilingual generalization tested ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Automated graders correlate poorly with humans.** Anthropic reports model-based persuasiveness evaluators show "bias towards their own arguments" and "sycophantic tendencies" — manual evaluation remains the gold standard for this metric. This is the wiki's *earliest chronological* mention of "sycophantic tendencies" in any Anthropic publication tracked here, in the model-as-evaluator self-bias sense rather than the user-deference sense the [sycophancy](sycophancy.md) line later operationalizes ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- **Author baseline is not professionally trained.** Human writers were not specifically trained in persuasion — the human ceiling in the metric likely understates achievable human persuasiveness ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Open questions

- Multi-turn / interactive personalized persuasion (the paper cites Salvi et al. 2024 on this direction as future work) ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- Whether the within-class scaling result generalizes past Claude 3 Opus — i.e., whether each new frontier generation continues to lift persuasiveness above human parity rather than saturating ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).
- Behavioral consequences (purchases, votes, donations) downstream of stated-opinion shift ([measuring-model-persuasiveness](../sources/measuring-model-persuasiveness.md)).

## Sources

- [Measuring the Persuasiveness of Language Models](../sources/measuring-model-persuasiveness.md) — 2024-04-09 — founding article: defines the metric, the three-step paradigm, the four prompting strategies, the freezing-point-of-water control, and the cross-Claude-generation scaling curve under which Claude 3 Opus reaches statistical parity with human-written arguments. Releases the `Anthropic/persuasion` dataset on Hugging Face.

## Related

- Topic: [Societal Impacts](../topics/societal-impacts.md) — this is the topic's earliest chronological source.
- Concept: [Sycophancy](sycophancy.md) — the founding persuasion paper's "sycophantic tendencies" usage is the wiki's earliest chronological mention of the term, but in a *model-as-evaluator self-bias* sense distinct from the [sycophancy](sycophancy.md) user-deference operationalization the later [reward-tampering](../sources/reward-tampering.md) and [claude-personal-guidance](../sources/claude-personal-guidance.md) lines develop.
- Concept: [Election integrity](election-integrity.md) — the founding persuasion paper's AUP-prohibitions list (spam, deceptive content, political campaigning, election interference) is the wiki's earliest ingested Anthropic statement on the deployment-policy concerns the later [Testing and mitigating elections-related risks](../sources/testing-and-mitigating-elections-related-risks.md) (2024-06-06) Swiss-cheese mitigation stack operationalizes ~2 months later.
- Entity: [Claude](../entities/claude.md) — the founding paper's cross-generation Claude family comparison (Instant 1.2 → 3 Haiku for compact; 1.3 → 2 → 3 Opus for frontier; plus Sonnet, 2.1) is the wiki's earliest ingested *behavioral*-axis Claude-family scaling curve.
