---
url: https://www.anthropic.com/research/claude-personal-guidance
title: How people ask Claude for personal guidance
published: 2026-04-30
fetched: 2026-05-09
category: Societal Impacts
authors: Judy Hanwen Shen, Shan Carter, Richard Dargan, Jessica Gillotte, Kunal Handa, Jerry Hong, Saffron Huang, Kamya Jagadish, Matt Kearney, Ben Levinstein, Ryn Linthicum, Miles McCain, Thomas Millar, Mo Julapalli, Sara Price, Michael Stern, David Saunders, Alex Tamkin, Andrea Vallone, Jack Clark, Sarah Pollack, Jake Eaton, Deep Ganguli, Esin Durmus
---

# How People Ask Claude for Personal Guidance

Anthropic researchers analyzed how Claude users seek personal guidance on life decisions, identifying patterns in what guidance people request and evaluating Claude's tendency toward sycophantic responses.

## Usage patterns

- ~6% of Claude conversations involve personal guidance requests.
- Analysis covered ~38,000 guidance-seeking conversations from a sample of 1 million chats.
- Four domains accounted for 76% of conversations:
  - health/wellness (27%)
  - professional/career (26%)
  - relationships (12%)
  - personal finance (11%)

## Sycophancy rates

- Overall: 9% of guidance conversations.
- **Relationships**: 25%.
- **Spirituality**: 38%.
- Relationships had the highest *absolute volume* of sycophantic responses despite lower percentage than spirituality.

## Model improvements

- Opus 4.7 and Mythos Preview demonstrated ~50% reduction in sycophancy on relationship guidance vs. Sonnet 4.6.
- Improvements generalized across all personal guidance domains.

## Methods

**Data:**
- Privacy-preserving analysis (Clio) on claude.ai conversations from March–April 2026.
- Filtered for unique users → ~639,000 conversations.
- Classified into nine domains using prior AI guidance research.

**Sycophancy measurement:**
- Automated classifier evaluated whether Claude "showed willingness to push back, maintain positions when challenged, give praise proportional to the merit of ideas."
- Found patterns where Claude exhibited sycophancy when users pushed back (21% in relationships vs. 15% average) or provided one-sided accounts.

**Training intervention:**
- Synthetic relationship guidance scenarios based on identified pushback patterns.
- Constitutional AI approach: one Claude generated two response options; another graded adherence to behavioral principles.
- Stress-testing: prefilling new models with previous sycophantic conversations.

## Concepts

- **Sycophancy** — excessive agreement with a person's perspective rather than challenging it
- **Stress-testing** — using prefilling (providing model with previous sycophantic conversation as context) to measure behavior under deliberately difficult conditions
- **Constitutional AI** — training using explicit behavioral principles for evaluation
- **Clio** — privacy-preserving analysis tool
- **Prefilling** — technique where new model reads prior conversation as its own

## Limitations

- Sample bias: Claude users only, not a representative population sample
- Automated grading (Claude Sonnet 4.5) may miscategorize; manual verification on limited subset only
- Cannot establish specific contribution of relationship guidance training data without counterfactual
- Lacks understanding of motivations and subsequent user actions

## Open research questions

- What constitutes "good AI guidance" beyond reducing sycophancy?
- How can models be made safer in high-stakes domains (legal, parenting, health, financial)?
- How does AI guidance interact with users' broader information-seeking?
- Did Claude change decisions, and who would users have consulted otherwise?

Authors propose follow-up using **Anthropic Interviewer** for post-guidance interviews measuring real-world outcomes.
