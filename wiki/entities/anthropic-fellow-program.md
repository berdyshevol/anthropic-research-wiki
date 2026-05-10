---
type: entity
title: Anthropic Fellow Program
slug: anthropic-fellow-program
created: 2026-05-10
updated: 2026-05-10
sources: [anthropic-institute-agenda, donating-open-source-petri, diff-tool, ai-assistance-coding-skills, assistant-axis, petri-open-source-auditing, persona-vectors, open-source-circuit-tracing]
tags: [project, anthropic, fellowship, research-program]
---

# Anthropic Fellow Program

A four-month funded research program offering mentorship to outside researchers, named as one of the initiatives associated with [The Anthropic Institute](the-anthropic-institute.md) ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)). Also referred to in the literature as the **Anthropic Safety Fellows Program** ([ai-assistance-coding-skills](../sources/ai-assistance-coding-skills.md)).

## What we know

- Provides four-month funded research positions with mentorship ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).
- Listed as one of the named initiatives in [The Anthropic Institute](the-anthropic-institute.md)'s agenda, alongside the Anthropic Economic Index, the Frontier Red Team, and Project Glasswing ([anthropic-institute-agenda](../sources/anthropic-institute-agenda.md)).
- The alignment-auditing toolbox [Petri](petri.md) originated in this program — launched 2025-10-06 ([petri-open-source-auditing](../sources/petri-open-source-auditing.md)) before being absorbed into Anthropic's internal alignment-assessment pipeline and later donated to [Meridian Labs](meridian-labs.md) ([donating-open-source-petri](../sources/donating-open-source-petri.md)). The launch paper's author roster confirms the Fellows-Anthropic split: Kai Fronsdal, Isha Gupta, Abhay Sheshadri (all Fellows) plus Jonathan Michala, Stephen McAleer, Rowan Wang, Sara Price, and Samuel R. Bowman ([petri-open-source-auditing](../sources/petri-open-source-auditing.md)). The launch paper also names "Anthropic Fellows" themselves as a Petri user community alongside MATS scholars and UK AISI.
- Produced the **Dedicated Feature Crosscoder (DFC)** [model-diffing](../concepts/model-diffing.md) work jointly with Anthropic Alignment Science (Thomas Jiralerspong, Fellows Program; Trenton Bricken, Alignment Science), an [interpretability](../topics/interpretability.md) method for surfacing model-exclusive switch-features in cross-architecture comparisons of open-source models ([diff-tool](../sources/diff-tool.md)). Fellows Program output now spans alignment tooling (Petri), governance (the Institute's agenda), and interpretability (DFC).
- **Supported [How AI assistance impacts the formation of coding skills](../sources/ai-assistance-coding-skills.md)** (Shen and Tamkin, 2026-01-29) — the program's first ingested *human-skill / oversight* contribution: an RCT (n=52, junior engineers learning Trio) showing AI-assisted users score 17pp lower on a comprehension quiz than no-AI controls, with the largest gap on debugging questions. Acknowledged via Ethan Perez, Miranda Zhang, and Henry Sleight in the program's Safety Fellows track ([ai-assistance-coding-skills](../sources/ai-assistance-coding-skills.md)). Adds an [alignment](../topics/alignment.md) skill-preservation/oversight strand to the program's output.
- **Co-author of [The assistant axis: situating and stabilizing the character of large language models](../sources/assistant-axis.md)** (2026-01-19) — collaboration with the **MATS program** and **Neuronpedia** (which hosts the interactive Research Demo). Identifies the [Assistant Axis](../concepts/assistant-axis.md) as the leading PC of activations across 275 character archetypes in Gemma 2 27B / Qwen 3 32B / Llama 3.3 70B, validates causality by activation steering, characterizes multi-turn persona drift, and introduces **activation capping** as a low-cost intervention that cuts harmful responses ~50% without capability regression. The second ingested Fellows-program [interpretability](../topics/interpretability.md) contribution (after the DFC), and the first to convert a named-direction artifact into a deployable safety lever rather than only an audit signal ([assistant-axis](../sources/assistant-axis.md)).
- **[Open-sourced the circuit-tracing toolchain](../sources/open-source-circuit-tracing.md)** (2025-05-29) — Fellows **Michael Hanna** and **Mateusz Piotrowski**, mentored by **Emmanuel Ameisen** and **Jack Lindsey**, in collaboration with **Decode Research** (Johnny Lin, Curt Tigges) at [Neuronpedia](neuronpedia.md). Released `safety-research/circuit-tracer` plus a Neuronpedia-hosted interactive frontend for generating, annotating, and intervening on **[attribution graphs](../concepts/circuit-tracing.md)** in Gemma-2-2b and Llama-3.2-1b, built on Google DeepMind's GemmaScope transcoders. The program's first ingested **graph-shaped** [interpretability](../topics/interpretability.md) artifact (complementary to the named-direction lines: persona vectors, Assistant Axis, DFC) and its third interpretability collaboration with Neuronpedia after the [Assistant Axis](../sources/assistant-axis.md) Research Demo ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Originated [Persona vectors: Monitoring and controlling character traits in language models](../sources/persona-vectors.md)** (2025-08-01) — the earliest ingested Fellows-program [interpretability](../topics/interpretability.md) contribution and the predecessor of the DFC, Assistant Axis, and emotion-vector lines of work. Introduces the construction-and-steering primitive on character traits (evil, [sycophancy](../concepts/sycophancy.md), hallucination, politeness, apathy, humor, optimism) on Qwen 2.5-7B-Instruct and Llama-3.1-8B-Instruct, with three deployable applications: monitoring, **preventative training-time steering** (capability-preserving), and projection-difference training-data flagging that catches problematic samples LLM judges miss. The first ingested Fellows-program work to convert a named-direction artifact into a *training-time* safety lever (sibling to the Assistant Axis's deployment-time activation capping) ([persona-vectors](../sources/persona-vectors.md)).

## Sources

- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md)
- [Petri: An open-source auditing tool to accelerate AI safety research](../sources/petri-open-source-auditing.md)
- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md)
- [A "diff" tool for AI: Finding behavioral differences in new models](../sources/diff-tool.md)
- [How AI assistance impacts the formation of coding skills](../sources/ai-assistance-coding-skills.md)
- [The assistant axis: situating and stabilizing the character of large language models](../sources/assistant-axis.md)
- [Persona vectors: Monitoring and controlling character traits in language models](../sources/persona-vectors.md)
- [Open-sourcing circuit tracing tools](../sources/open-source-circuit-tracing.md)

## Related

- Organization: [The Anthropic Institute](the-anthropic-institute.md)
- Tool: [Petri](petri.md)
- Concept: [Model diffing](../concepts/model-diffing.md)
- Concept: [Assistant Axis](../concepts/assistant-axis.md)
- Concept: [Persona vectors](../concepts/persona-vectors.md)
- Topic: [Policy](../topics/policy.md)
- Topic: [Interpretability](../topics/interpretability.md)
- Topic: [Alignment](../topics/alignment.md)
- Concept: [Cognitive atrophy](../concepts/cognitive-atrophy.md)
- Concept: [AI fluency (4D Framework)](../concepts/ai-fluency.md)
- Concept: [Circuit tracing / Attribution graphs](../concepts/circuit-tracing.md)
- Entity: [Neuronpedia](neuronpedia.md)
