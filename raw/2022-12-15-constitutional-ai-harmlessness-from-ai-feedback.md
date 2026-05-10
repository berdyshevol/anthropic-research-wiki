---
url: https://www.anthropic.com/research/constitutional-ai-harmlessness-from-ai-feedback
title: "Constitutional AI: Harmlessness from AI Feedback"
published: 2022-12-15
fetched: 2026-05-10
category: Alignment
authors: not listed on landing page (full paper at arxiv.org/abs/2212.08073)
---

# Constitutional AI: Harmlessness from AI Feedback

## Abstract / TL;DR

The research presents a method for training AI assistants to be harmless through self-improvement mechanisms, "without any human labels identifying harmful outputs." Instead of extensive human annotation, the approach relies on "a list of rules or principles" — a constitution — to guide AI behavior.

## Key claims

- AI systems can supervise other AIs effectively for safety training.
- Harmless AI behavior can be achieved with minimal human labeling.
- The resulting assistants engage thoughtfully with harmful queries by "explaining its objections to them" rather than simply refusing.
- Chain-of-thought reasoning improves both performance and transparency in AI decision-making.

## Methods / setup

Two phases:

1. **Supervised Learning Phase.** Models generate self-critiques and revisions of their own outputs against the constitution's principles, then are finetuned on the revised (improved) responses.
2. **Reinforcement Learning Phase — RLAIF.** "RL from AI Feedback" replaces human preference labels: an AI evaluates preference pairs, the labels train a preference model, and that preference model is used as the reward signal for reinforcement learning.

## Named concepts & techniques

- Constitutional AI (CAI)
- RLAIF (Reinforcement Learning from AI Feedback)
- Chain-of-thought reasoning
- Self-critique and revision
- Principle-based training / "constitution" as rules list

## Findings

- Models trained with CAI engage with harmful queries by explaining objections rather than reflexively refusing — more transparent and less evasive than purely RLHF-trained refusal behavior.
- Removing human harmlessness labels from the training loop is feasible: AI feedback can substitute, scaling supervision.
- Chain-of-thought reasoning during the AI-feedback step both improves the labels and exposes the model's reasoning for human inspection.

## Open questions / limitations

- Article landing page is brief; deeper limitations (label noise, principle selection, robustness to jailbreaks) are discussed in the full paper.
- Who writes the constitution, and how legitimacy of its principles is established, is not addressed here (later picked up by Collective Constitutional AI and Claude's new constitution).

## Resources

- Full paper: arxiv.org/abs/2212.08073
- Constitutional AI Policy Memo (PDF) linked from the article page.
