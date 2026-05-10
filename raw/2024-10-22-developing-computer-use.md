---
url: https://www.anthropic.com/news/developing-computer-use
title: Developing a computer use model
published: 2024-10-22
fetched: 2026-05-10
category: Announcements
authors: not listed
---

# Developing a computer use model

## Title
"Developing a computer use model"

## Publish Date
October 22, 2024

## Authors
Not listed

## Key Capability
Claude 3.5 Sonnet can now interact with computers by interpreting screenshots, moving cursors, clicking, and typing — functioning as a human would with a graphical interface.

## Main Claims
- This represents "a significant breakthrough in AI progress."
- Computer use unlocks applications impossible for current AI assistants.
- The capability is currently in public beta.
- Claude demonstrates state-of-the-art performance in this category.

## Technical Approach

**Core method:** training Claude to interpret screen images and count pixels accurately in order to position cursor clicks. The researchers noted that "training Claude to count pixels accurately was critical" — pixel-counting is what enables proper mouse command execution.

**Training data:** limited to simple software (calculator, text editor) for safety reasons; no internet access during training.

**Generalization:** the model rapidly generalized beyond training examples and demonstrated self-correction behaviors.

## Evaluation & Benchmarks

- **OSWorld benchmark:** Claude achieves **14.9%** (vs. **7.7%** for the next-best competitor).
- Human performance baseline: **70–75%**.
- Assessment confirms Claude 3.5 Sonnet remains at **AI Safety Level 2 (ASL-2)**.

## Safety Framework

**Identified risks:**
- Prompt injection attacks.
- Potential intentional misuse.
- Election-related activities (monitored with preventive nudges).

**Mitigation measures:** classifiers, abuse detection systems, and developer guidance through a reference implementation on GitHub.

## Limitations Acknowledged
- Performance remains "slow and often error-prone."
- Cannot yet perform dragging, zooming, or similar actions.
- "Flipbook" screenshot approach misses short-lived notifications.
- Training involved "amusing errors" like Claude accidentally stopping a screen recording.

## Notable Quote
"We were surprised by how rapidly Claude generalized from the computer-use training we gave it on just a few pieces of simple software."

## Related Anthropic Research
- Previous work on tool use and multimodality.
- Responsible Scaling Policy framework.
- Constitutional AI approach.
