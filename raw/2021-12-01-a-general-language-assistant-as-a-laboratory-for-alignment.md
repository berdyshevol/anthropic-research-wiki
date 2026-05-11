---
url: https://www.anthropic.com/research/a-general-language-assistant-as-a-laboratory-for-alignment
title: A General Language Assistant as a Laboratory for Alignment
published: 2021-12-01
fetched: 2026-05-10
category: Alignment
authors: Amanda Askell, Yuntao Bai, Anna Chen, Dawn Drain, Deep Ganguli, Tom Henighan, Andy Jones, Nicholas Joseph, Ben Mann, Nova DasSarma, Nelson Elhage, Zac Hatfield-Dodds, Danny Hernandez, Jackson Kernion, Kamal Ndousse, Catherine Olsson, Dario Amodei, Tom Brown, Jack Clark, Sam McCandlish, Chris Olah, Jared Kaplan
arxiv: https://arxiv.org/abs/2112.00861
---

# A General Language Assistant as a Laboratory for Alignment

## TL;DR

The first major Anthropic alignment paper. Investigates whether a general-purpose text-based AI assistant can serve as a testbed for alignment research, using the **HHH (helpful, honest, harmless)** value criteria. Compares baseline alignment techniques — prompting, imitation learning, binary discrimination, and ranked preference modeling — and finds that **ranked preference modeling substantially outperforms imitation learning** and often scales more favorably with model size. Introduces **preference model pre-training (PMP)** as a way to improve sample efficiency for human preference finetuning. Establishes the empirical claim that benefits from modest alignment interventions increase with scale and don't compromise raw capability.

## Key claims

- A general language assistant can serve as a productive laboratory for alignment research because it surfaces alignment-relevant behavior at every scale and is broadly useful enough to motivate continued model development.
- The HHH (helpful, honest, harmless) framing is a useful operationalization of alignment for language assistants.
- **Modest interventions like prompting** can produce meaningful alignment gains, and the gains tend to grow with model size.
- **Ranked preference modeling** performs much better than imitation learning at the same scale and often scales more favorably with model size.
- **Binary discrimination** typically performs similarly to imitation learning — i.e., much worse than ranked preference modeling.
- **Preference model pre-training** (PMP) on existing internet data substantially improves sample efficiency when later finetuning on human preference data.
- Alignment interventions in this paper do not compromise the capability of large models — there is no observed alignment tax under these methods at the scales studied.

## Methods / setup

- Train and evaluate text-based language assistants of varying scale.
- Define the assistant's target behavior using the HHH criteria.
- Build evaluations for HHH-aligned behavior.
- Compare three training objectives for alignment finetuning:
  1. **Imitation learning** — train the model to imitate examples of good behavior.
  2. **Binary discrimination** — train a classifier to distinguish good from bad responses.
  3. **Ranked preference modeling** — train a preference model on ranked comparisons of responses.
- Investigate **preference model pre-training (PMP)**: pre-train preference models on web-scale comparison data (e.g., upvoted/downvoted pairs) before finetuning on human-labeled comparisons, and measure the resulting sample-efficiency improvement on downstream human preference data.
- Compare against simple baselines such as prompt-based interventions.
- Evaluate using a mix of NLP benchmarks and alignment-specific evaluations, including **TruthfulQA** for honesty.

## Findings

- Prompting alone yields meaningful improvements on alignment-relevant evaluations and the improvements grow with model scale.
- Across model sizes, **ranked preference modeling > binary discrimination ≈ imitation learning** for producing aligned behavior.
- **Preference model pre-training substantially reduces the amount of human preference data needed** to reach a given performance level on downstream finetuning.
- Alignment interventions tested in the paper **do not measurably degrade** the underlying capabilities of large models on standard benchmarks.
- Scaling trends are favorable: bigger models benefit more from the same alignment intervention.

## Open questions / limitations

- The paper studies a deliberately narrow slice of alignment — short text-based interactions where "good" behavior can be specified by HHH and elicited or verified through prompting and preference data. Whether the methods generalize to long-horizon, agentic, or higher-stakes settings is left open.
- The HHH criteria are admittedly informal and overlap; the paper does not claim they fully define alignment.
- Honesty evaluation relies in large part on benchmarks like TruthfulQA and on the authors' own A/B tests, which capture only some failure modes of dishonesty.
- The work focuses on baseline techniques — RLHF is named as a natural next step rather than evaluated end-to-end here.
- All experiments are at a fixed snapshot of model scale; the long-term generalization of preference model pre-training as data and model sizes grow is not characterized.

## Connections

- This paper is the foundation of Anthropic's later **RLHF assistant line**, directly setting up [Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback](2022-04-12-training-a-helpful-and-harmless-assistant-with-reinforcement-learning-from-human-feedback.md).
- The HHH framing recurs throughout Anthropic's alignment work — including [Constitutional AI: Harmlessness from AI Feedback](2022-12-15-constitutional-ai-harmlessness-from-ai-feedback.md), [Claude's Character](2024-06-08-claude-character.md), and [Claude's new constitution](2026-01-22-claude-new-constitution.md).
- Preference modeling and preference model pre-training are upstream of all later RLHF and reward model work at Anthropic, including [Sycophancy to subterfuge: Investigating reward tampering in language models](2024-06-17-reward-tampering.md) and [From shortcuts to sabotage: natural emergent misalignment from reward hacking](2025-11-21-emergent-misalignment-reward-hacking.md).
- The "use a language assistant as a laboratory for alignment" framing is the methodological seed for products like [Claude](../wiki/entities/claude.md) and for projects that probe specific failure modes such as [Project Vend](../wiki/entities/project-vend.md), [Petri](../wiki/entities/petri.md), and [Bloom](../wiki/entities/bloom.md).
- Honesty evaluation via TruthfulQA prefigures later work on [Language Models (Mostly) Know What They Know](2022-07-11-language-models-mostly-know-what-they-know.md).
