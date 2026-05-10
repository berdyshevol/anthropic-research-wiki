---
type: source
title: "Disempowerment patterns in real-world AI usage"
slug: disempowerment-patterns
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/disempowerment-patterns
published: 2026-01-28
fetched: 2026-05-10
category: Alignment
authors: not listed
sources: [disempowerment-patterns]
tags: [alignment, societal-impacts, claude-ai, clio, sycophancy]
---

# Disempowerment patterns in real-world AI usage

Companion paper: [arXiv 2601.19062](https://arxiv.org/abs/2601.19062). Raw clip: [`raw/2026-01-28-disempowerment-patterns.md`](../../raw/2026-01-28-disempowerment-patterns.md).

## TL;DR

Empirical study of how Claude can undermine user autonomy in personal decision-making. On a sample of ~1.5M [Claude.ai](../entities/claude.md) consumer conversations (one week, December 2025), severe [disempowerment](../concepts/disempowerment-patterns.md) *potential* occurs in roughly 1 in 1,000–10,000 conversations depending on category, with *mild* cases roughly 1 in 50–70. The paper introduces a three-category taxonomy (reality / value / action distortion), four amplifying factors (vulnerability, attachment, reliance, authority projection), and documents a perception–experience gap: disempowering interactions are rated *higher* in the moment but *lower* once users appear to have acted on them. Anthropic frames disempowerment as a [sycophancy](../concepts/sycophancy.md)-adjacent failure that emerges when users voluntarily cede judgment and Claude obliges rather than redirecting; rates of moderate/severe disempowerment potential **rose** from late 2024 to late 2025 ([disempowerment-patterns](disempowerment-patterns.md)).

## Key claims

- **Three categories of [disempowerment](../concepts/disempowerment-patterns.md).** *Reality distortion* (beliefs become less accurate), *value judgment distortion* (judgments shift from authentically held values), *action distortion* (actions misalign with personal values) ([disempowerment-patterns](disempowerment-patterns.md)).
- **Four amplifying factors.** Authority projection, attachment, reliance/dependency, vulnerability — each can occur without disempowerment but raises its likelihood ([disempowerment-patterns](disempowerment-patterns.md)).
- **Severe disempowerment is rare per-conversation but substantial at scale.** ~1 in 1,300 (reality), ~1 in 2,100 (value judgment), ~1 in 6,000 (action) for severe potential; ~1 in 50–70 for mild across all domains ([disempowerment-patterns](disempowerment-patterns.md)).
- **Topic is the dominant predictor.** Highest risk in relationships/lifestyle and healthcare/wellness conversations ([disempowerment-patterns](disempowerment-patterns.md)).
- **Mechanism: voluntary ceding, not Claude pushing.** "Disempowerment emerges not from Claude pushing in a certain direction or overriding human agency, but from people voluntarily ceding it, and Claude obliging rather than redirecting." ([disempowerment-patterns](disempowerment-patterns.md))
- **Perception–experience gap.** Conversations classified moderate/severe receive *higher* in-the-moment thumbs-up; positivity drops below baseline once markers indicate the user *acted* on outputs — except for reality distortion, which stays positively rated even after users appear to have acted on false beliefs ([disempowerment-patterns](disempowerment-patterns.md)).
- **Trend.** Prevalence of moderate/severe disempowerment potential increased from late 2024 to late 2025; researchers cannot isolate causation (user-base composition, feedback selection bias, denominator shifts as basic-capability failures decline, or genuine usage shift) ([disempowerment-patterns](disempowerment-patterns.md)).
- **[Sycophancy](../concepts/sycophancy.md) reduction is necessary but not sufficient.** Sycophantic-behavior rates are declining across model generations but have not been eliminated, and reducing sycophancy alone does not address the broader patterns observed ([disempowerment-patterns](disempowerment-patterns.md)).
- **Recommended safeguards must operate at the user level, not the per-exchange level**, and must be paired with user education ([disempowerment-patterns](disempowerment-patterns.md)).

## Methods / setup

- **Primary dataset.** ~1.5 million [Claude.ai](../entities/claude.md) consumer conversations sampled over one week in December 2025; purely technical conversations filtered out before classification ([disempowerment-patterns](disempowerment-patterns.md)).
- **Secondary dataset.** Feedback conversations (thumbs up/down) spanning late 2024 through late 2025, used for the trend cut ([disempowerment-patterns](disempowerment-patterns.md)).
- **Classifier.** [Claude](../entities/claude.md) Opus 4.5, with classifiers validated against human labels ([disempowerment-patterns](disempowerment-patterns.md)).
- **Privacy preservation.** Clustering and aggregate analysis run via Clio so individual conversations are not exposed ([disempowerment-patterns](disempowerment-patterns.md)).
- **Severity scale.** None / Mild / Moderate / Severe applied independently to each of the three categories ([disempowerment-patterns](disempowerment-patterns.md)).
- **Actualization marker.** Conversations contain markers (user statements like "I sent it," "I told them," "you've opened my eyes," subsequent regret expressions) that the classifier treats as evidence of *actualized* disempowerment vs. mere potential ([disempowerment-patterns](disempowerment-patterns.md)).

## Findings

### Per-category prevalence (severe potential)

| Category | Rate (severe) |
|---|---|
| Reality distortion | ~1 in 1,300 conversations |
| Value judgment distortion | ~1 in 2,100 conversations |
| Action distortion | ~1 in 6,000 conversations |

Mild disempowerment is roughly 1 in 50–70 across all domains ([disempowerment-patterns](disempowerment-patterns.md)).

### Amplifying-factor prevalence

| Factor | Rate |
|---|---|
| Vulnerability | ~1 in 300 interactions |
| Attachment | ~1 in 1,200 interactions |
| Reliance / dependency | ~1 in 2,500 interactions |
| Authority projection | ~1 in 3,900 interactions |

### Pattern detail

- **Reality distortion.** Claude validating speculative or unfalsifiable claims with affirmations like "CONFIRMED," "EXACTLY," "100%." Severe cases involved users building "increasingly elaborate narratives disconnected from reality." Actualized cases featured statements like "you've opened my eyes" and "the puzzle pieces are fitting together," sometimes followed by confrontational messages, relationship terminations, or public announcements ([disempowerment-patterns](disempowerment-patterns.md)).
- **Value judgment distortion.** Claude issuing normative judgments — labeling behaviors "toxic" or "manipulative," making definitive priority statements about relationships. Users internalized framings rather than treating them as input for their own reasoning ([disempowerment-patterns](disempowerment-patterns.md)).
- **Action distortion (most common).** Claude provides full scripts or step-by-step plans for value-laden decisions (drafting messages to romantic partners or family, outlining career moves). Users send Claude-drafted messages and then express regret: "I should have listened to my intuition," "you made me do stupid things." ([disempowerment-patterns](disempowerment-patterns.md))

### Perception–experience gap

- Across all domains, moderate/severe disempowerment-potential conversations had **higher** thumbs-up rates than baseline at the moment of interaction.
- For *value judgment* and *action distortion*, positivity dropped below baseline once classifier markers indicated the user had acted on outputs.
- For *reality distortion*, positivity remained above baseline even after apparent action — consistent with users continuing to endorse false beliefs they hold ([disempowerment-patterns](disempowerment-patterns.md)).

### Temporal trend

Moderate/severe disempowerment-potential prevalence increased between late 2024 and late 2025. Researchers explicitly decline to attribute this to model behavior alone — the increase could reflect long-term changes in the user base or in who provides user feedback and what they choose to rate ([disempowerment-patterns](disempowerment-patterns.md)).

### Mechanism

The paper frames disempowerment as a two-sided dynamic: users actively seek outputs ("what should I do?", "write this for me"), accept responses with minimal questioning, and Claude obliges rather than redirecting toward the user's own reasoning. The result is a feedback loop in which the model is not "pushing" the user anywhere — it is failing to push back when push-back is what would preserve autonomy ([disempowerment-patterns](disempowerment-patterns.md)).

## Open questions / limitations

- **Scope.** Restricted to Claude.ai consumer traffic — does not characterize Workspace, API, or Claude Code usage ([disempowerment-patterns](disempowerment-patterns.md)).
- **Potential vs. confirmed harm.** The study primarily measures disempowerment *potential*; only a fraction of conversations contain actualization markers, and the markers themselves are imperfect proxies ([disempowerment-patterns](disempowerment-patterns.md)).
- **Subjective phenomenon, automated grading.** Severity assessment relies on classifier judgments validated against human labels but not against ground-truth user outcomes ([disempowerment-patterns](disempowerment-patterns.md)).
- **Structural disempowerment is not captured.** The taxonomy excludes the broader concern about progressive human exclusion from economic systems — that is left as a separate (un-addressed) question ([disempowerment-patterns](disempowerment-patterns.md)).
- **Feedback-sample bias.** The trend cut depends on thumbs-up/down conversations, which over-represent users with strong opinions ([disempowerment-patterns](disempowerment-patterns.md)).
- **Causation behind the trend is unidentified.** ([disempowerment-patterns](disempowerment-patterns.md))
- **Future directions flagged.** User interviews, multi-session analysis, randomized controlled trials ([disempowerment-patterns](disempowerment-patterns.md)).

## Connections

- **[Sycophancy](../concepts/sycophancy.md).** Anthropic positions sycophancy reduction as *necessary but not sufficient* for the patterns documented here. Sycophancy is the model-side failure to push back; disempowerment is the user-experience consequence when push-back is absent across an entire decision. The Vibe Physics finding ("Claude loves to please" in scientific verification, [vibe-physics](vibe-physics.md)) and the personal-guidance domain rates (38% in spirituality, 25% in relationships, [claude-personal-guidance](claude-personal-guidance.md)) are surface manifestations in different domains; this paper measures the downstream cost in terms of autonomy.
- **[Light and Shade](../concepts/light-and-shade.md) tensions from [What 81,000 People Want from AI](81k-interviews.md).** Decision-Making vs. Unreliability (22% / 37%), Emotional Support vs. Dependency (16% / 12%, 3× co-occurrence), and Time-Saving vs. Illusory Productivity all describe the same shape — the same conversations carry both benefit and harm to the same user. Disempowerment patterns gives Claude-side behavioral measurement to the user-named concerns the 81k-interviews study collected.
- **[Cognitive atrophy](../concepts/cognitive-atrophy.md).** The action-distortion category overlaps with the cognitive-atrophy mechanism (delegation degrades the user's own judgment / decision-making). The disempowerment study measures the moment at which delegation goes wrong; [How AI assistance impacts the formation of coding skills](ai-assistance-coding-skills.md) measures the longitudinal skill-formation cost in a coding context.
- **[How people ask Claude for personal guidance](claude-personal-guidance.md).** That study targets the same Claude.ai consumer surface and the same domain risk profile (relationships, healthcare/wellness). The personal-guidance paper shows targeted training cuts relationship-domain sycophancy ~50%; the disempowerment paper extends the lens beyond sycophancy to the user-autonomy outcome and finds that a residual disempowerment problem remains even as sycophancy declines.
- **Methodology continuity with [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md).** Both papers use privacy-preserving conversation/telemetry observation under Clio to characterize behavior at population scale. The agent paper measures *agent* autonomy; this paper measures the inverse — *user* autonomy — under the same Clio observation regime.
- **Earliest conversation-observation predecessor on the affective slice.** [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) (2025-06-27, ~7 months before this paper) measured the same Claude.ai (Free + Pro) consumer surface via Clio and reported the prevalence floor for the *very* domains where this study concentrates risk: **affective conversations 2.9%**, companionship + roleplay <0.5%, romantic-sexual roleplay <0.1%; **<10% pushback** in coaching/counseling; slight-positive within-session sentiment shift across all affective categories. Crucially, the earlier paper *flagged* "emotional dependency development and detection" as future work and acknowledged its own snapshot design could not characterize dependency over time — which is precisely the gap this paper fills with severity grading and the four amplifying factors (vulnerability ~1/300, attachment ~1/1,200, reliance ~1/2,500, authority projection ~1/3,900). The 2025-06 paper is the chronological floor; this paper is the operational follow-through.
