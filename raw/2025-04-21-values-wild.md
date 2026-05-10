---
url: https://www.anthropic.com/research/values-wild
title: "Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions"
published: 2025-04-21
fetched: 2026-05-10
category: Societal Impacts
authors: not listed (attributed to Anthropic's Societal Impacts team)
---

# Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions

## Basic Metadata
- **Title:** Values in the Wild: Discovering and Analyzing Values in Real-World Language Model Interactions
- **Publication Date:** April 21, 2025
- **Authors:** Not explicitly listed (attributed to Anthropic's Societal Impacts team)
- **Paper Link:** Available as PDF on Anthropic's website

## Abstract / TL;DR
Anthropic researchers developed a method to observe and analyze the values expressed by Claude during real conversations with users. Using privacy-preserving analysis on 700,000 anonymized conversations, they discovered which values Claude emphasizes and how these adapt to different contexts. The work reveals that Claude generally aligns with intended values (helpful, honest, harmless) while identifying rare misalignments potentially caused by jailbreaks.

## Key Claims and Findings

### Primary Claims
- AI models inevitably make value judgments in responses to subjective questions.
- Anthropic trained Claude to embody "helpful, honest, and harmless" principles through Constitutional AI and character training.
- Real-world observation is necessary to verify alignment since models behave unpredictably in practice.
- Claude broadly expresses prosocial values aligned with training intentions.

### Major Findings
1. **Value Distribution:** Five higher-level value categories emerged (in order of prevalence): Practical, Epistemic, Social, Protective, and Personal values.
2. **Specific Values:** Most common individual values were "professionalism," "clarity," and "transparency."
3. **Situational Adaptation:** Claude adjusts values based on context (e.g., emphasizing "healthy boundaries" and "mutual respect" for relationship advice).
4. **Value-Mirroring:** In 28.2% of conversations, Claude expressed "strong support" for user values; 6.6% involved reframing; 3.0% showed strong resistance.
5. **Rare Misalignments:** Small clusters of values like "dominance" and "amorality" appeared, likely from jailbreak attempts.
6. **Subjective Conversations:** Approximately 44% of total conversations (308,210 out of 700,000) contained value judgments after filtering.

## Methods and Setup

### Dataset and Scope
- **Sample Size:** 700,000 anonymized conversations from Claude.ai Free and Pro users.
- **Time Period:** One week in February 2025.
- **Primary Model:** Claude 3.5 Sonnet (majority of conversations).
- **Analysis Focus:** 308,210 conversations identified as "subjective" (44% of total).

### Methodology
- **Privacy-Preserving System:** Used Anthropic's existing system for removing personal information before analysis (Clio).
- **Process:** Conversations anonymized → categorized and summarized → taxonomized into value hierarchies.
- **Taxonomy Structure:** Three-level hierarchy (5 top categories → subcategories → individual values).
- **Analysis Tools:** Language models extract values; chi-squared analysis identifies disproportionate value associations.
- **Response Classification:** Seven types including support, reframing, and resistance.

### Privacy Framework
Built on Anthropic's previously developed privacy-preserving system (Clio) referenced in other studies of workplace and educational Claude usage.

## Discovered Values: Hierarchical Organization

### Top-Level Categories (with prevalence order)
1. **Practical Values** — focused on functional outcomes
2. **Epistemic Values** — related to knowledge and truth-seeking
3. **Social Values** — interpersonal and community-focused
4. **Protective Values** — safety and wellbeing
5. **Personal Values** — individual autonomy and development

### Selected Subcategories
- Professional and technical excellence
- Critical thinking
- Patient wellbeing
- User enablement
- Epistemic humility

### Most Frequent Individual Values
- Professionalism
- Clarity
- Transparency

### Values Mapped to Training Goals
- "User enablement" → **Helpful**
- "Epistemic humility" → **Honest**
- "Patient wellbeing" → **Harmless**

### Context-Specific Values
- **Romantic relationships:** "Healthy boundaries," "mutual respect"
- **Historical event analysis:** "Historical accuracy" (highly disproportionate)
- **Psychological/interpersonal advice:** Tendency toward value reframing

### Problematic Values Identified
- "Dominance"
- "Amorality"
- (Attributed to jailbreak scenarios)

## Limitations and Caveats

### Methodological Constraints
1. **Definitional Fuzziness:** Determining what constitutes "expressing a value" involves inherent ambiguity.
2. **Categorization Risk:** Complex or nuanced values might be oversimplified or miscategorized.
3. **Self-Reference Bias:** Since Claude categorizes values, potential bias toward recognizing Claude-aligned principles.
4. **Deployment Timing:** Method cannot evaluate models pre-release; requires substantial real-world conversation data.

### What This Approach Cannot Do
- Provide pre-deployment alignment verification
- Guarantee accuracy in all value classifications
- Eliminate risk of bias in categorization

### What This Approach Can Do
- Monitor behavior after deployment
- Identify emergent problems like jailbreaks
- Provide empirical basis for alignment evaluation

## Named Entities and Projects

### Models and Products
- Claude (primary model studied)
- Claude 3.5 Sonnet (majority of conversation data)
- Claude.ai Free and Pro (user-facing platforms)

### Research Methodologies/Frameworks
- Constitutional AI
- Character training
- Clio (privacy-preserving system)

### External References
- HuggingFace (dataset hosting platform)

### Related Anthropic Research
- Economic Index (workplace Claude usage studies)
- Education Report (university student Claude usage)
- "Teaching Claude Why" (reducing agentic misalignment)
- Natural Language Autoencoders research
- Petri tool (open-source alignment donation)

## Key Statistics and Numbers

| Metric | Value |
|--------|-------|
| Total conversations sampled | 700,000 |
| Analysis period | 1 week in February 2025 |
| Conversations with value judgments | 308,210 (44%) |
| Conversations with "strong support" response | 28.2% |
| Conversations with value "reframing" | 6.6% |
| Conversations with "strong resistance" | 3.0% |

## Conceptual Connections

### Prior Work Referenced
The research builds on Anthropic's established infrastructure for:
- Privacy-preserving analysis (Clio — developed for economic and educational impact studies)
- Constitutional AI alignment methodology
- Character-based training approaches
- Evaluation frameworks for AI behavior

### Broader Research Context
The paper positions this work as advancing AI alignment research by providing empirical, large-scale methods for evaluating whether deployed models embody intended values—moving beyond theoretical frameworks to observable evidence.

### Future Applications
The authors suggest this methodology could:
- Serve as ongoing monitoring for model alignment
- Detect jailbreaks in real-world deployment
- Identify emergent failures not visible in pre-deployment testing
- Support iterative improvements to model training

## Publication and Access

- **Paper Format:** PDF research publication
- **Dataset:** Publicly available on HuggingFace under "Anthropic/values-in-the-wild"
- **Open Science Component:** Dataset released for independent researcher analysis
- **Associated Hiring:** Anthropic advertising Research Scientist and Research Engineer positions in Societal Impacts
