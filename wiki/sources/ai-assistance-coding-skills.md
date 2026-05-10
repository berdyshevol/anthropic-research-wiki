---
type: source
title: "How AI assistance impacts the formation of coding skills"
slug: ai-assistance-coding-skills
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/AI-assistance-coding-skills
published: 2026-01-29
fetched: 2026-05-10
category: Alignment
authors: [Judy Hanwen Shen, Alex Tamkin]
sources: [ai-assistance-coding-skills]
tags: [alignment, education, productivity, oversight, anthropic-fellow-program]
---

# How AI assistance impacts the formation of coding skills

## TL;DR

A randomized controlled trial with 52 (mostly junior) software engineers learning a new Python library ([Trio](#)) finds that participants given an in-IDE AI assistant **scored 17 percentage points lower** on a post-task quiz than those who coded by hand (50% vs. 67%; Cohen's d=0.738, p=0.01) — "the equivalent of nearly two letter grades." The completion-time advantage was small (~2 minutes) and **not statistically significant**. The largest score gap was on debugging questions, the skill Anthropic considers most important for human oversight of AI-written code. Quiz outcomes were not uniform within the AI group: qualitative analysis identifies six interaction patterns, with high-scoring patterns characterized by *using AI to build understanding* (asking conceptual questions, requesting explanations, generation-then-comprehension) and low-scoring patterns characterized by *delegation* (full code generation, progressive reliance, iterative debugging via AI). Authors frame the result as the new-skill counterpart to their earlier observational finding that AI cuts task time by 80% on tasks where users already have the relevant skill — "AI both accelerates productivity on well-developed skills and hinders the acquisition of new ones."

## Key claims

- **Mastery deficit.** AI group averaged **50% on the post-task quiz**; hand-coding group averaged **67%** — a 17-point gap, **Cohen's d=0.738, p=0.01**, "the equivalent of nearly two letter grades."
- **Productivity gain not significant.** AI group finished ~2 minutes faster; **not statistically significant**.
- **Debugging gap is largest.** "The largest gap in scores between the two groups was on debugging questions" — the skill the authors consider most important for [Claude](../entities/claude.md) oversight of AI-written code.
- **Usage style mediates outcome.** "How someone used AI influenced how much information they retained." High-scoring AI-group participants used AI for comprehension (follow-up questions, explanation requests, conceptual queries with independent debugging); low-scoring AI-group participants delegated code generation and/or debugging.
- **Cognitive offloading hypothesis.** Cited prior research: when people use AI, they "become less engaged with their work and reduce the effort they put into doing it — in other words, they offload their thinking to AI." This study tests whether that offloading impedes skill formation in coding specifically.
- **Reconciliation with productivity findings.** Anthropic's earlier observational [Claude.ai](../entities/claude.md) study found AI sped up some tasks **by 80%**. The contrast resolves to a domain split: "our earlier observational work measured productivity on tasks where participants already had the relevant skills, while this study examines what happens when people are learning something new" — "AI both accelerates productivity on well-developed skills and hinders the acquisition of new ones."
- **Sidebar-AI vs. agentic-AI scope caveat.** "This setup is different from agentic coding products like [Claude Code](../entities/claude.md); we expect that the impacts of such programs on skill development are likely to be more pronounced than the results here."
- **Practical mitigations named.** **Claude Code Learning and Explanatory mode** (Anthropic) and **ChatGPT Study Mode** (external) are flagged as designed to foster understanding rather than maximize delegation.

## Methods / setup

- **Design:** Randomized controlled trial; AI-assistance vs. no-AI control.
- **Participants:** **52 (mostly junior) software engineers**, all using Python at least weekly for ≥1 year, with some prior exposure to AI coding assistance, and **unfamiliar with Trio** (the Python library used in tasks).
- **Tasks:** Three-stage protocol — warm-up; main task = code two features using Trio (asynchronous-programming concepts); post-task quiz. Each participant given a problem description, starter code, and a brief explanation of Trio concepts. Designed "to mimic how someone might learn a new tool through a self-guided tutorial."
- **AI condition:** Online coding platform with a sidebar AI assistant that had access to participant code and could produce correct code on request.
- **Quiz design — four mastery types** drawn from CS-education literature:
  - **Debugging** — identify and diagnose errors. Most important for AI oversight.
  - **Code reading** — comprehend what code does.
  - **Code writing** — select correct approach (deemphasized: low-level syntax matters less under AI assistance).
  - **Conceptual** — understand library/tool principles.

  Assessment "focused most heavily on debugging, code reading, and conceptual problems."
- **Qualitative analysis:** Manual annotation of screen recordings — query time, query types, error types, active coding time. Used to identify the six interaction-pattern clusters.
- **Programmatic note:** Project supported by the [Anthropic Fellow Program](../entities/anthropic-fellow-program.md) (named in the article as "Anthropic Safety Fellows Program") via Ethan Perez, Miranda Zhang, and Henry Sleight.

## Findings

### Headline numbers

| Outcome | AI group | No-AI group | Difference | Stat |
|---|---|---|---|---|
| Quiz score | **50%** | **67%** | −17pp for AI group | **Cohen's d=0.738, p=0.01** |
| Completion time | ~2 min faster | — | small | **not significant** |
| Largest sub-score gap | — | — | **Debugging** | qualitative |

### Interaction-pattern clusters

Six clusters emerged from screen-recording annotation; all live inside the AI group.

**Low-scoring patterns (cluster avg <40%):**

| Pattern | n | Behavior | Outcome |
|---|---|---|---|
| **AI delegation** | 4 | Wholly relied on AI for code | Fastest; few errors; poor quiz |
| **Progressive AI reliance** | 4 | Started with questions, then delegated all coding | Particularly poor on second task |
| **Iterative AI debugging** | 4 | Used AI to debug/verify rather than understand | Slower *and* poor retention |

**High-scoring patterns (cluster avg ≥65%):**

| Pattern | n | Behavior | Outcome |
|---|---|---|---|
| **Generation-then-comprehension** | 2 | Generated code, then asked AI follow-up questions for understanding | Higher comprehension; not particularly fast |
| **Hybrid code-explanation** | 3 | Composed queries asking for *both* code and explanation | Slower; better comprehension |
| **Conceptual inquiry** | 7 | Asked only conceptual questions; resolved errors independently | Fastest among high-scoring; second-fastest overall after AI delegation |

Quote: "Our qualitative analysis does not draw a causal link between interaction patterns and learning outcomes, but it does point to behaviors associated with different learning outcomes."

### Use-time observation

Some participants spent **up to 11 minutes (30% of allotted time) composing up to 15 queries**. This explains why aggregate AI-group time gains were small despite individual queries being fast.

### Control-group error profile

No-AI participants encountered more errors, including in syntax and **specifically in Trio concepts that mapped to quiz topics**. Authors hypothesize the control group "likely improved their debugging skills through resolving these errors independently."

## Open questions / limitations

- **Sample size:** "Our sample was relatively small" (n=52).
- **Temporal:** Quiz administered "shortly after the coding task" — does not address whether immediate-comprehension scores predict longer-term skill development.
- **Causation:** Qualitative pattern analysis is correlational, not causal.
- **Domain scope:** Coding only; effects on other domains unknown.
- **Experience scope:** Participants were mostly junior; effect at varied experience levels unknown.
- **Tooling scope:** Sidebar AI only; agentic systems "likely to be more pronounced." Anthropic does not run the equivalent experiment with [Claude Code](../entities/claude.md) here.
- **Open research questions named:** effects beyond coding; whether the effect dissipates as engineers gain fluency; how AI assistance differs from human assistance during learning.

## Connections

- **Reconciliation with [What 81,000 people told us about the economics of AI](81k-economics.md).** That paper reports mean self-rated productivity 5.1/7 across [Claude](../entities/claude.md) users, with 48% of productivity-effect mentions citing *new capabilities* (scope expansion) over speed. The current paper refines that picture: productivity gains likely concentrate where users already hold the relevant skill, while the *acquisition* of new skills can be worsened by AI assistance. The two papers describe complementary regimes of the same population.

- **Empirical anchor for [cognitive atrophy](../concepts/cognitive-atrophy.md).** The 81,000-user [Anthropic Interviewer](../entities/anthropic-interviewer.md) study ([81k-interviews](81k-interviews.md)) found 16.3% of users name cognitive atrophy as a primary concern — explicitly flagged by Anthropic as **speculative rather than experiential** at the time. This RCT provides the first ingested **experimental** evidence consistent with that concern in a coding context: AI-assisted participants scored measurably lower on comprehension after a single learning session. It does not validate the broader claim of long-term skill loss; it does close the *short-term* gap between the user-named concern and direct measurement.

- **Behavioral counterpart to [AI fluency (4D Framework)](../concepts/ai-fluency.md).** The high-scoring interaction patterns (Hybrid code-explanation; Conceptual inquiry; Generation-then-comprehension) map onto 4D Framework behaviors — *iterate*, *check facts*, *question reasoning*, *identify missing context* — that the AI Fluency Index found correlated with effective Claude.ai use. Where the AI Fluency Index measures fluency *behaviors* in deployed Claude.ai conversations, this RCT measures the *learning outcome* downstream of similar behaviors. The two studies suggest the same direction of effect from independent methods (in-the-wild Clio scoring vs. controlled experiment).

- **Light-and-Shade match on Learning vs. [Cognitive Atrophy](../concepts/cognitive-atrophy.md).** The [Light and Shade](../concepts/light-and-shade.md) framework named "Learning vs. Cognitive Atrophy" as one of five tensions where benefits and harms coexist within the same individual. This study describes the same tension within a single person's choice of *how* to use AI: the same tool produces a Learning outcome or an Atrophy outcome depending on interaction style.

- **Companion to [Claude Code](../entities/claude.md) "Plan Mode" and other oversight scaffolding.** [Trustworthy agents in practice](trustworthy-agents.md) and [Measuring AI agent autonomy in practice](measuring-agent-autonomy.md) describe trust-based-oversight infrastructure for *experienced* engineers (auto-approval rises to 40%+ with experience). The current paper is the *novice* counterpart: under sidebar AI, novices who delegate the most learn the least — and lose the debugging skills the oversight infrastructure ultimately depends on.

- **Sycophancy mechanism overlap.** The artifact-creation paradox in the [AI Fluency Index](ai-fluency-index.md) (users disengage critical evaluation when output looks polished) and the model-side [sycophancy](../concepts/sycophancy.md) findings describe the *user-side* and *model-side* halves of the low-friction interaction loop the AI-delegation cluster here exemplifies.

- **Internal-Anthropic observational counterpart in senior+junior engineers.** [How AI is transforming work at Anthropic](how-ai-is-transforming-work-at-anthropic.md) (2025-12-02) is the *observational, longer-horizon* counterpart to this RCT inside Anthropic's own engineer population. It finds engineers becoming more "full-stack" while losing reps on specific subskills, and explicitly names the **[paradox of supervision](../concepts/paradox-of-supervision.md)** — supervising AI requires the very skills that may atrophy from over-reliance on AI — as the central qualitative framing. The two sources jointly anchor the [cognitive-atrophy](../concepts/cognitive-atrophy.md) concept's *experimental* and *observational* sides.
