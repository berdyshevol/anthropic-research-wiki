---
url: https://www.anthropic.com/research/predictability-and-surprise-in-large-generative-models
title: Predictability and Surprise in Large Generative Models
published: 2022-02-15
fetched: 2026-05-10
category: Societal Impacts
authors: Deep Ganguli, Danny Hernandez, Liane Lovitt, Nova DasSarma, Tom Henighan, Andy Jones, Nicholas Joseph, Jackson Kernion, Ben Mann, Amanda Askell, Yuntao Bai, Anna Chen, Tom Conerly, Dawn Drain, Nelson Elhage, Sheer El Showk, Stanislav Fort, Zac Hatfield-Dodds, Scott Johnston, Shauna Kravec, Neel Nanda, Kamal Ndousse, Catherine Olsson, Daniela Amodei, Dario Amodei, Tom Brown, Jared Kaplan, Sam McCandlish, Chris Olah, Jack Clark
---

# Predictability and Surprise in Large Generative Models

## Source

- Anthropic landing page: https://www.anthropic.com/research/predictability-and-surprise-in-large-generative-models
- arXiv paper: https://arxiv.org/abs/2202.07785
- Venue: ACM FAccT '22 (Conference on Fairness, Accountability, and Transparency)
- Submitted: 2022-02-15; revised 2022-10-03
- Companion artifact: Anthropic policy memo (Anthropic_PredictabilityAndSurprise.pdf)

## TL;DR

Large-scale pre-trained generative models (GPT-3, Megatron-Turing NLG, Gopher, etc.) exhibit a counterintuitive combination of properties: their *loss* on a broad training distribution is highly predictable as you scale up data, parameters, and compute, while their *specific capabilities and outputs* are unpredictable and frequently surprising. The high-level predictability is what drives rapid investment and development of ever-larger models; the unpredictability is what makes responsible deployment hard. The paper argues this combination creates particular governance and harm-prevention challenges and ends with a list of interventions the AI community could adopt.

## Key claims

- **Predictable losses, unpredictable capabilities.** Scaling laws make it possible to forecast a model's loss before training, but they do not forecast which specific behaviors or capabilities will emerge at a given scale.
- **The predictability/surprise combination shapes incentives.** Predictability of loss attracts investment and accelerates development; unpredictability of specific behaviors complicates responsible deployment planning.
- **Surprise produces real harms.** The paper documents harmful behaviors of large generative models from prior literature and real-world observations, and presents two novel experiments illustrating unpredictability-related harms.
- **This is a governance problem, not only a technical one.** The paper is explicitly addressed to policymakers, technologists, and academics, framing the issues for regulatory and institutional response.
- **The AI community has levers.** The authors propose a list of possible interventions to increase the chance large generative models have beneficial impact.

## Methods / setup

- Literature review of documented harmful behaviors in large generative models.
- Two novel experiments demonstrating unpredictability effects (specific designs not elaborated in the Anthropic landing-page summary).
- Analysis of developer incentives and deployment challenges in light of the predictability/surprise asymmetry.

## Findings

- Predictable scaling behaviors (per scaling-law results) coexist with unpredictable emergent behaviors at the level of individual capabilities or outputs.
- This asymmetry creates governance challenges: even careful developers cannot fully anticipate how a deployed model will behave on the long tail of inputs.
- The same dynamics that make capability advances investable (predictable improvement curves) make their downstream consequences hard to plan for.

## Open questions / limitations

- The Anthropic landing page does not enumerate the specific recommended interventions or the design of the two novel experiments — both live in the full paper.
- The paper frames the problem and proposes interventions but does not claim to resolve the unpredictability of specific capabilities.

## Connections

- An early Anthropic statement of the position that large generative models are a societal-impacts problem, not only a research problem. Bridges *Interpretability* (scaling-law work) and *Societal Impacts*.
- Foreshadows later work on red-teaming and emergent behaviors: "Red Teaming Language Models to Reduce Harms" (2022-08-22), "Discovering Language Model Behaviors with Model-Written Evaluations" (2022-12-19).
- The "predictable loss / unpredictable capabilities" framing connects to subsequent Anthropic work on forecasting rare model behaviors (2025-02-25) and statistical approaches to model evaluation (2024-11-19).
- Listed authors include many of Anthropic's founding research and policy leads (Dario Amodei, Daniela Amodei, Jared Kaplan, Sam McCandlish, Chris Olah, Jack Clark, Tom Brown, Deep Ganguli, Jack Clark), positioning this as an early institutional-voice paper.
