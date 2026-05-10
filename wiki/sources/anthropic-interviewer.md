---
type: source
title: "Introducing Anthropic Interviewer: What 1,250 professionals told us about working with AI"
slug: anthropic-interviewer
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/anthropic-interviewer
published: 2025-12-04
category: Societal Impacts
authors: "Kunal Handa (lead), Michael Stern, Saffron Huang, Jerry Hong, Esin Durmus, Miles McCain, Grace Yun, AJ Alt, Thomas Millar, Alex Tamkin, Jane Leibrock, Stuart Ritchie, Deep Ganguli"
sources: [anthropic-interviewer]
tags: [societal-impacts, anthropic-interviewer, qualitative, scientists, creatives, workforce]
---

# Introducing Anthropic Interviewer: What 1,250 professionals told us about working with AI

## TL;DR

Anthropic's launch piece for **[Anthropic Interviewer](../entities/anthropic-interviewer.md)** — an AI-powered interview tool, powered by [Claude](../entities/claude.md), that conducts detailed adaptive interviews automatically at scale via the Claude.ai interface. Three samples (general workforce N=1,000, creatives N=125, scientists N=125) totaling **1,250** were interviewed in 10–15-minute sessions; all transcripts were publicly released on Hugging Face with participant consent. Headline finding: "people are optimistic about the role AI plays in their work" (86% of professionals say AI saves time; 65% are satisfied), but with sample-specific anxieties — workforce-wide social-stigma and displacement concerns, near-universal control anxiety among creatives, and trust/reliability blocking deeper scientific use ([anthropic-interviewer](anthropic-interviewer.md)).

## Key claims

- **Anthropic Interviewer is a three-stage AI-driven interview tool.** Planning stage (researchers create rubrics with system prompts; humans review and edit), interviewing stage (10–15-minute adaptive interviews via Claude.ai), analysis stage (researchers + AI cluster transcripts and identify patterns) ([anthropic-interviewer](anthropic-interviewer.md)).
- **1,250 professionals were interviewed across three samples** — general workforce N=1,000 (recruited from crowdworker platforms, main job non-crowdworker), creative professionals N=125, scientists N=125 ([anthropic-interviewer](anthropic-interviewer.md)).
- **General-workforce headline numbers.** 86% report AI saves time; 65% satisfied; 69% mention social stigma; 41% feel secure in their work; 55% express future-anxiety; 48% considered transitioning toward AI-oversight roles ([anthropic-interviewer](anthropic-interviewer.md)).
- **Creatives report large productivity wins under high anxiety.** 97% say AI saved them time; 68% say it increased their work's quality; 70% manage peer judgement; **all 125 explicitly mention wanting to remain in control of creative outputs**, but the boundary "proved unstable in practice" ([anthropic-interviewer](anthropic-interviewer.md)).
- **Scientists want AI partnership but trust is the binding constraint.** 91% want more AI assistance; 79% cite trust/reliability as the primary barrier; 27% cite technical limitations. Use is confined to peripheral tasks (manuscript writing, debugging code) rather than hypothesis generation or experiment design — which scientists explicitly said they wanted but did not trust the system to do ([anthropic-interviewer](anthropic-interviewer.md)).
- **Self-reported vs observed augmentation gap.** Interview self-report: 65% augmentative / 35% automative. Anthropic's parallel observation of Claude conversations: 47% augmentation / 49% automation. Anthropic flags multiple possible explanations (sample differences, perception bias, multi-provider use) ([anthropic-interviewer](anthropic-interviewer.md)).
- **Tool itself rated highly by participants.** 97.6% rated 5+ on a 1–7 satisfaction scale (49.6% gave the highest rating); 96.96% felt the conversation captured their thoughts; 99.12% would recommend the format ([anthropic-interviewer](anthropic-interviewer.md)).
- **All 1,250 transcripts publicly released on Hugging Face** with participant consent ([anthropic-interviewer](anthropic-interviewer.md)).

## Methods / setup

- **Study design:** Qualitative interviews supplemented with quantitative survey questions on behavior and occupational background.
- **Samples:**
  - **General workforce N=1,000.** Recruited from crowdworker platforms; main job non-crowdworker. Top occupational categories: educational instruction 17%, computer & mathematical 16%, arts/design/entertainment/media 14%.
  - **Creative professionals N=125.** Writers and authors 48%, visual artists 21%, with smaller groups for filmmakers, designers, musicians, craft workers.
  - **Scientists N=125.** Physicists 9%, chemists 9%, chemical engineers 7%, data scientists 6%, with representation across 50+ scientific disciplines.
- **Geography:** Sample "primarily reflects Western-based workers" (English-language).
- **Interview format:** 10–15 minutes via the Claude.ai interface, with adaptive follow-ups.
- **Coding:** Thematic clustering of unstructured interview transcripts; topic-prevalence quantification; sentiment analysis; emotion-intensity analysis using six primary emotions (hope, worry, satisfaction, frustration, relief, trust — plus doubt for scientists); qualitative quote extraction. Researchers collaborate with the analysis tool.
- **Informed consent.** All participants consented to research use and to public transcript release on Hugging Face.

## Findings

### General workforce (N=1,000)

- **Augmentation framing dominates self-report.** 86% say AI saves them time; 65% satisfied with AI's role; 65% describe their use as augmentative vs 35% automative ([anthropic-interviewer](anthropic-interviewer.md)).
- **Social stigma is the modal workplace friction.** 69% mention peer judgement around using AI tools at work — quoted illustrations include a salesperson noting colleagues "have a slightly negative regard" for AI-generated emails and a fact-checker who simply does not tell anyone they use AI ([anthropic-interviewer](anthropic-interviewer.md)).
- **Anxiety is bimodal, not uniform.** **41%** feel secure in their work and believe human skills are irreplaceable; **55%** express anxiety about AI's future impact. Of the anxious group, 25% set boundaries around AI use and another 25% adapted their workplace roles. Only **8%** of overall professionals expressed anxiety with no clear remediation plan ([anthropic-interviewer](anthropic-interviewer.md)).
- **Career transitions toward AI oversight are widely contemplated.** **48%** of interviewees considered transitioning their careers toward positions focused on managing and overseeing AI systems ([anthropic-interviewer](anthropic-interviewer.md)).

### Creative professionals (N=125)

- **High productivity wins.** **97%** report AI saved them time; **68%** report AI increased their work's quality. Concrete examples: a web content writer scaling from 2,000 to >5,000 words/day; a photographer reducing turnaround from 12 weeks to ~3 ([anthropic-interviewer](anthropic-interviewer.md)).
- **Universal control anxiety with practical leakage.** **All 125 participants** mention wanting to remain in control of their creative outputs. But the boundary proved unstable: many participants acknowledged moments where AI drove creative decisions ("I hate to admit it, but the plugin has most of the control") ([anthropic-interviewer](anthropic-interviewer.md)).
- **Economic-displacement concerns are acute and sectoral.** Voice-acting cited as having "essentially died due to AI"; composers worry about platforms "infinitely generating new music"; creative directors note "I fully understand my gain is another creative's loss." Trust remained consistently low across creative disciplines ([anthropic-interviewer](anthropic-interviewer.md)).
- **Peer judgement is more salient than for the general workforce.** **70%** mention managing peer judgement around AI use, compared with 69% for the general workforce — but creatives' concerns explicitly include brand/image and platform stigma rather than just colleague reaction ([anthropic-interviewer](anthropic-interviewer.md)).

### Scientists (N=125)

- **Want more AI; can't yet trust it for core research.** **91%** of scientists explicitly express a desire for more AI assistance in their research; uniformly express interest in AI that could generate hypotheses and design experiments. In practice, current use is confined to writing manuscripts, debugging analysis code, and similar peripheral tasks ([anthropic-interviewer](anthropic-interviewer.md)).
- **Trust and reliability are the dominant blocker.** **79%** of scientist interviews cite trust/reliability concerns as the primary barrier; **27%** cite technical limitations. Quoted illustrations include an information-security researcher ("If I have to double check every detail, [it] defeats the purpose"), a chemical engineer ("AI tends to pander to sensibilities and changes answers"), and an economist ("problem now is I just can't rely on it not hallucinating") ([anthropic-interviewer](anthropic-interviewer.md)).
- **Domain-specific blockers beyond hallucination.** Microbiologist: "differences in color have to be seen to be understood." Bioengineer: "certain parts of [the] research process [are] just not compatible with AI." Sycophancy is named as a barrier (chemical-engineer quote above), as is data-confidentiality, regulatory constraints, and skill atrophy ([anthropic-interviewer](anthropic-interviewer.md)).
- **Scientists do *not*, in general, fear job displacement** — worry levels are markedly lower than for creatives ([anthropic-interviewer](anthropic-interviewer.md)).

### Self-report vs observed augmentation/automation

- **Interview self-report:** 65% augmentative / 35% automative.
- **Observed in Claude conversations** (separate Anthropic data source): 47% augmentation / 49% automation.
- Anthropic flags **sample differences, perception gaps, and multi-provider use** as candidate explanations and treats this as a methodological caution about taking interview self-report alone ([anthropic-interviewer](anthropic-interviewer.md)).

### Participant satisfaction with the Interviewer tool

- **97.6%** rated satisfaction 5+ on 1–7 scale; **49.6%** gave the highest rating.
- **96.96%** felt the conversation captured their thoughts well (5–7).
- **99.12%** would recommend the format to others ([anthropic-interviewer](anthropic-interviewer.md)).

## Open questions / limitations

The article explicitly flags eight limitations:

1. **Selection bias.** Crowdworker recruitment may not be representative.
2. **Demand characteristics.** Participants knew they were interviewed by AI about AI.
3. **Static analysis.** Snapshot only; cannot track how enthusiasm decays over time.
4. **Emotional analysis from text only.** Misses tone, expression, body language.
5. **Self-report vs objective measures.** "Key discrepancies when compared with real usage data" — the 65/35 vs 47/49 split is the headline.
6. **Researcher interpretation.** Qualitative analysis reflects researcher perspective.
7. **Global generalizability.** Sample is primarily Western; cultural attitudes likely vary.
8. **Non-experimental design.** Cannot determine causation between AI use and outcomes.

## Connections

- **Tool launch underwriting two later, larger studies.** This is the **introduction** of [Anthropic Interviewer](../entities/anthropic-interviewer.md). The same tool is then used at **80,508-respondent scale** in [What 81,000 People Want from AI](81k-interviews.md) (Dec 2024 fieldwork, published 2026-03-18) — described as "the largest and most multilingual qualitative study ever conducted" — and is the **survey instrument** for the recurring monthly [Anthropic Economic Index Survey](economic-index-survey-announcement.md) launched 2026-04-22. The Dec 2025 launch piece is the methodological seed; the 81k-interviews study is its planetary-scale generalization; the AEI Survey is its quantitative recurring cousin.
- **Augmentation/automation methodological caution.** The 65/35 self-report vs 47/49 observed split documented here is direct evidence for the recurring "subjective vs objective" gap that recurs throughout the AEI literature — see [Labor market impacts of AI](labor-market-impacts.md) for the parallel gap on unemployment (subjective displacement concern in [81k-economics](81k-economics.md) vs no detectable post-ChatGPT unemployment divergence).
- **Sycophancy as a scientist-named barrier.** The chemical-engineer quote ("AI tends to pander to sensibilities and changes answers") independently anchors [sycophancy](../concepts/sycophancy.md) as a *scientific-research* barrier, complementing the personal-guidance behavioral measurements in [How people ask Claude for personal guidance](claude-personal-guidance.md), the user-named-concern signal in [81k-interviews](81k-interviews.md) (10.8%, #12 of 13), and the verification-dishonesty manifestation in [Vibe physics](vibe-physics.md).
- **Cognitive atrophy among scientists.** Scientists explicitly named skill atrophy concerns alongside trust/reliability — adding a fifth named source for [cognitive atrophy](../concepts/cognitive-atrophy.md) and the first in a high-skill scientific context.
- **Trust gap matches BioMysteryBench reliability observations.** Scientists' trust-led caution maps onto [BioMysteryBench](biomysterybench.md)'s finding that Opus 4.6 reproduces solutions ≥4/5 times for only 44% of human-difficult problems — the "brittle reasoning paths" observation gives an objective anchor for the subjective trust deficit reported in interviews.
- **Public release.** All 1,250 transcripts are released on Hugging Face — the first wiki-tracked Anthropic source making qualitative interview microdata publicly available.
- **Anthropic-on-Anthropic methodological sibling.** Two days earlier, [How AI is transforming work at Anthropic](how-ai-is-transforming-work-at-anthropic.md) (2025-12-02) ran the same broad question — what does it look like to work *with* Claude — on Anthropic's own engineers using a survey + interview + Claude Code transcript triangulation. The two studies share the augmentation/automation framing and the productivity-self-report-vs-objective-measurement caution; this study covers external professionals on Claude.ai while the internal study covers Anthropic engineers' own Claude Code usage. The internal study coins the **[paradox of supervision](../concepts/paradox-of-supervision.md)** as a sample-specific framing, complementing this study's "control-anxiety" finding for creatives and "trust/reliability" finding for scientists.
