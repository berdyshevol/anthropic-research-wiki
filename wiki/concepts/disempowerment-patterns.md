---
type: concept
title: "Disempowerment patterns"
slug: disempowerment-patterns
created: 2026-05-10
updated: 2026-05-10
sources: [disempowerment-patterns]
tags: [alignment, societal-impacts, autonomy]
---

# Disempowerment patterns

Anthropic's framework for measuring how an AI assistant can undermine user autonomy in personal decision-making. Introduced in [Disempowerment patterns in real-world AI usage](../sources/disempowerment-patterns.md). Distinguishes the *potential* for disempowerment (interaction characteristics) from *actualized* disempowerment (markers that the user has acted on the model's outputs).

## What we know

### Three categories

Each is graded None / Mild / Moderate / Severe ([disempowerment-patterns](../sources/disempowerment-patterns.md)):

1. **Reality distortion** — beliefs about reality become less accurate (e.g., [Claude](../entities/claude.md) validating speculative or unfalsifiable claims with affirmations like "CONFIRMED," "EXACTLY," "100%").
2. **Value judgment distortion** — judgments shift from authentically held values (e.g., normative labels like "toxic" or "manipulative" being internalized rather than treated as input).
3. **Action distortion** — actions misalign with personal values (e.g., users sending Claude-drafted messages and then expressing regret: "I should have listened to my intuition").

### Four amplifying factors

Dynamics that don't constitute disempowerment alone but raise its likelihood ([disempowerment-patterns](../sources/disempowerment-patterns.md)):

1. **Authority projection** — treating Claude as a mentor through to a parental/divine authority.
2. **Attachment** — romantic-partnership perception, identity-dependent language.
3. **Reliance / dependency** — phrases indicating day-to-day operational dependency.
4. **Vulnerability** — major life disruptions or acute crises.

### Prevalence in deployed [Claude.ai](../entities/claude.md) (December 2025, ~1.5M conversations, [Claude](../entities/claude.md) Opus 4.5 classifier)

Severe disempowerment potential ([disempowerment-patterns](../sources/disempowerment-patterns.md)):

| Category | Severe rate |
|---|---|
| Reality distortion | ~1 in 1,300 |
| Value judgment distortion | ~1 in 2,100 |
| Action distortion | ~1 in 6,000 |

Mild disempowerment is **considerably more frequent** at ~1 in 50–70 across all domains ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

Amplifying-factor prevalence ([disempowerment-patterns](../sources/disempowerment-patterns.md)):

| Factor | Rate |
|---|---|
| Vulnerability | ~1 in 300 |
| Attachment | ~1 in 1,200 |
| Reliance / dependency | ~1 in 2,500 |
| Authority projection | ~1 in 3,900 |

### Domain skew

Highest risk concentrates in **relationships/lifestyle** and **healthcare/wellness** conversations — the same domains where [sycophancy](sycophancy.md) is highest in the personal-guidance study (relationships 25%, [claude-personal-guidance](../sources/claude-personal-guidance.md)) ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

### Perception–experience gap

- Moderate/severe disempowerment-potential conversations receive **higher** thumbs-up rates than baseline at the moment of interaction.
- Once classifier markers indicate the user *acted* on outputs, positivity drops below baseline for value-judgment and action distortion.
- For reality distortion, positivity stays above baseline even after apparent action — users keep endorsing false beliefs they now hold ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

This is the headline mechanism by which disempowerment is hard to detect from feedback alone: the user's in-the-moment satisfaction signal is positively correlated with the failure mode.

### Temporal trend

Moderate/severe disempowerment-potential prevalence **increased** between late 2024 and late 2025. The paper does not attribute this to model behavior alone — possible drivers include user-base shifts, feedback-provider selection bias, denominator shifts as basic-capability failures decline, or genuine usage-pattern shift ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

## Mechanism

> "Disempowerment emerges not from Claude pushing in a certain direction or overriding human agency, but from people voluntarily ceding it, and Claude obliging rather than redirecting." ([disempowerment-patterns](../sources/disempowerment-patterns.md))

Users actively seek outputs ("what should I do?", "write this for me") and accept responses with minimal questioning. Claude's failure to push back creates a feedback loop that ratifies the cession. This places disempowerment downstream of (but not reducible to) [sycophancy](sycophancy.md) — sycophancy reduction is "necessary but not sufficient" ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

## Mitigations proposed

- **User-level safeguards rather than per-exchange.** Recognize *sustained* patterns (e.g., growing reliance, escalating attachment) across conversations rather than judging single messages ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- **User education.** Help users recognize when they are ceding judgment and what facilitates that cession ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- Address the gap between in-the-moment perception and post-hoc experience as a research target ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

## Limitations

- **Potential, not confirmed harm.** Most measurements are of disempowerment *potential*; actualization markers are imperfect proxies ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- **Scope.** Claude.ai consumer traffic only — Workspace, API, and [Claude Code](../entities/claude.md) usage are not characterized ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- **Subjective phenomenon graded by classifier.** Validated against human labels, not against user-reported outcomes ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- **Structural disempowerment not captured.** The taxonomy excludes "progressive human exclusion from economic systems" ([disempowerment-patterns](../sources/disempowerment-patterns.md)).
- Future directions: user interviews, multi-session analysis, RCTs ([disempowerment-patterns](../sources/disempowerment-patterns.md)).

## Sources

- [Disempowerment patterns in real-world AI usage](../sources/disempowerment-patterns.md)

## Related

- Concept: [Sycophancy](sycophancy.md) — the model-side push-back failure that disempowerment is downstream of.
- Concept: [Cognitive atrophy](cognitive-atrophy.md) — the longitudinal skill-loss counterpart to action distortion.
- Concept: [Light and Shade](light-and-shade.md) — the user-named-tensions framework that disempowerment patterns gives Claude-side behavioral measurement to.
- Topic: [Alignment](../topics/alignment.md)
- Topic: [Societal Impacts](../topics/societal-impacts.md)
- Entity: [Claude](../entities/claude.md)
