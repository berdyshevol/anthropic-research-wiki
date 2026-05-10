---
url: https://www.anthropic.com/research/measuring-progress-on-scalable-oversight-for-large-language-models
title: Measuring Progress on Scalable Oversight for Large Language Models
published: 2022-11-04
fetched: 2026-05-10
category: Alignment
authors: not listed
---

# Measuring Progress on Scalable Oversight for Large Language Models

## Abstract / TL;DR

The paper addresses the challenge of supervising AI systems that potentially exceed human capabilities across most relevant task dimensions. Since systems with broad superhuman abilities don't yet exist, empirical investigation requires novel experimental approaches. The researchers propose an experimental design using tasks where human specialists succeed but unaided humans and current general AI systems fail. A proof-of-concept experiment on MMLU and time-limited QuALITY demonstrates that human participants interacting with an unreliable language-model dialog assistant substantially outperform both the model alone and their unaided performance.

## Key claims

- Scalable oversight represents a major obstacle in developing safe, useful general-purpose AI systems.
- Current systems don't yet exhibit broad capability superiority, enabling empirical research on this problem now.
- Human-AI collaboration through simple chat interfaces can yield meaningful performance gains.
- An unreliable language model assistant can productively augment human decision-making.
- Large language models can effectively assist humans with difficult tasks.
- The proposed experimental design is viable and tractable with present-day models.

## Methods / experimental setup

The research centers on tasks meeting specific criteria: human specialists succeed, but both unaided humans and current general AI systems fail independently. The proof-of-concept employed two question-answering benchmarks (MMLU and time-limited QuALITY). Participants interacted with an unreliable large-language-model dialog assistant through chat as a baseline scalable oversight strategy. Performance was measured across three conditions: model alone, human unaided performance, and human-AI collaborative performance.

## Findings

Human participants working with the unreliable language-model assistant "substantially outperform both the model alone and their own unaided performance" on the tested benchmarks. This outcome supports the viability of studying scalable oversight using present models and corroborates earlier findings regarding language models' capacity to assist humans with complex tasks.

## Open questions / limitations

- The paper is a proof-of-concept; scalability remains an open question.
- Whether findings generalize beyond question-answering tasks is unclear.
- The nature of "unreliability" in the assistant and its optimal level warrant further investigation.
- Long-term performance sustainability and learning dynamics are not addressed.
- The paper does not explore more sophisticated oversight strategies beyond basic chat.

## Named concepts, products, benchmarks, organizations, people

- **Benchmarks**: MMLU (Massive Multitask Language Understanding), QuALITY (time-limited)
- **Organization**: Anthropic
- **Product**: Claude (language model system)
- **Concept**: Scalable oversight
- **Methodology**: Dialog-based human-AI collaboration ("sandwiching")

## References to other Anthropic research

- "Teaching Claude why" — focuses on reducing agentic misalignment
- "Natural Language Autoencoders" — explores translating model thought processes into human-readable text
- "Donating our open-source alignment tool" — references the Petri project
