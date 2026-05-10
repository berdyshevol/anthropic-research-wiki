---
url: https://www.anthropic.com/research/collective-constitutional-ai-aligning-a-language-model-with-public-input
title: "Collective Constitutional AI: Aligning a Language Model with Public Input"
published: 2023-10-17
fetched: 2026-05-10
category: Policy
authors: Deep Ganguli, Saffron Huang, Liane Lovitt, Divya Siddarth, Thomas Liao, Esin Durmus
---

# Collective Constitutional AI: Aligning a Language Model with Public Input

## Authors
- Deep Ganguli (Anthropic)
- Saffron Huang (Collective Intelligence Project)
- Liane Lovitt (Anthropic)
- Divya Siddarth (Collective Intelligence Project)
- Thomas Liao (Anthropic, model training)
- Esin Durmus (Anthropic, evaluations)

## Abstract / TL;DR
Anthropic partnered with the Collective Intelligence Project to conduct a public input process involving approximately 1,000 Americans who collectively drafted a constitution for an AI system using the Polis platform. The team then trained a language model using this publicly-sourced constitution via Constitutional AI methods and compared it against their standard model, demonstrating that "members of the public have collectively directed the behavior of a language model" through democratic processes.

## Key Claims

**Primary Assertion:** The researchers claim this represents "one of the first instances in which members of the public have collectively directed the behavior of a language model via an online deliberation process."

**Constitutional Differences:**
The public-sourced constitution showed roughly 50% overlap in concepts and values with Anthropic's internal constitution, with notable divergences:
- Greater emphasis on "balanced and objective information that reflects all sides"
- Stronger focus on accessibility and flexibility for people with disabilities
- Self-generated principles rather than sourcing from existing publications
- Generally promoting desired behaviors rather than preventing undesired ones

**Model Performance:**
Trained models demonstrated equivalent capability on language and math tasks, comparable helpfulness and harmlessness evaluations, but with reduced bias on social dimensions according to testing.

## Methods and Experimental Setup

**Public Input Process:**
- Recruited ~1,000 representative U.S. adults across demographics via PureSpectrum
- Used Polis platform for online deliberation
- Participants voted on 21 seed statements and contributed 1,127 additional statements
- Total of 38,252 votes cast (averaging 34 per person)
- Polis analysis identified two distinct opinion groups

**Constitution Development:**
- Moderation removed statements deemed hateful, nonsensical, duplicate, irrelevant, or infeasible
- Reduced 275 moderated statements through deduplication and combining similar ideas
- Translated public statements into "Constitutional AI ready principles" with the "Choose the response that is more X" format
- Final constitution contained principles covering human rights, misinformation resistance, and accessibility

**Model Training:**
- Trained two Claude Instant–sized models using Constitutional AI methodology
- "Public" model trained against the public constitution
- "Standard" model trained against an Anthropic-written constitution
- Used identical prompt databases for both

**Evaluations Conducted:**
- MMLU (language understanding)
- GSM8K (math reasoning)
- Elo scoring for helpfulness and harmlessness
- BBQ benchmark (bias across nine social dimensions)
- OpinionQA (political ideology representation)

## Findings

**Performance Equivalence:** No significant differences between Public and Standard models on MMLU or GSM8K. Elo scores for helpfulness and harmlessness also showed no significant differences.

**Bias Reduction:** The Public model showed lower bias scores across all nine BBQ social dimensions than the Standard model, especially for Disability Status and Physical Appearance.

**Political Representation:** Both models leaned more representative of self-identified Liberals than Conservatives on OpinionQA, though differences between Public and Standard were small but statistically significant.

**Opinion Group Differences:** Polis identified polarization on statements about individual liberty versus collective welfare; those statements were excluded from the final constitution due to lack of consensus.

## Open Questions / Limitations

**Process-Related:**
- Representative sample limited to U.S. population; not globally representative
- Subjective judgment calls made throughout moderation and deduplication phases
- Seed statements may have influenced participant submissions
- Statements with low agreement or group disagreement were removed without training

**Technical Challenges:**
- Prompt database incompletely covered public constitution principles
- Initial training iterations produced "annoying" models that overweighted harmlessness over helpfulness
- Constitutional AI training complexity exceeded expectations
- Limited evaluation suite may not capture all constitution–behavior alignment differences

**Methodological Uncertainties:** Authors acknowledge uncertainty about whether deduplication and combining statements faithfully represent public opinion versus serving technical optimization goals.

## Named Concepts, Products, Datasets, Benchmarks, Models, Organizations

**Concepts:** Constitutional AI (CAI), online deliberation, democratic inputs to AI development, bias and representativeness evaluation.

**Products/Models:** Claude, Claude Instant, Polis (open-source deliberation platform).

**Benchmarks/Datasets:** MMLU, GSM8K, BBQ, OpinionQA, Pew Research Center American Trends Panel.

**Partner Organizations:** Collective Intelligence Project, PureSpectrum.

**External References:** UN Universal Declaration of Human Rights, Women in Machine Learning, Black in AI, LatinX in AI.
