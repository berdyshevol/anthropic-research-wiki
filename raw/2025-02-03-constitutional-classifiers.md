---
url: https://www.anthropic.com/research/constitutional-classifiers
title: "Constitutional Classifiers: Defending Against Universal Jailbreaks"
published: 2025-02-03
fetched: 2026-05-10
category: Alignment
authors: not listed (Anthropic Safeguards Research Team)
---

# Constitutional Classifiers: Defending Against Universal Jailbreaks

## Publication Details
- Date: February 3, 2025
- Source: Anthropic Research
- Companion paper: https://arxiv.org/abs/2501.18837

## Abstract / TL;DR

Anthropic's Safeguards Research Team developed **Constitutional Classifiers**, a defense against *universal jailbreaks* — single bypasses that strip all safeguards across diverse harmful queries. The prototype showed robustness through **3,000+ hours** of human red-teaming with no discovered universal jailbreak, but suffered high over-refusal rates and compute cost. An improved version achieved comparable security with only **0.38%** increased refusals and **23.7%** compute overhead. A live public demo (Feb 3-10, 2025) ran with 339 qualified jailbreakers across ~3,700 collective hours and 300,000+ chat interactions; one universal jailbreak was eventually discovered after the demo period.

## Key Claims

- Current LLMs remain vulnerable to jailbreak attacks despite safety training.
- Constitutional Classifiers reduced jailbreak success rate from **86% → 4.4%** in automated evaluations.
- Defense effectiveness aligns with Anthropic's Responsible Scaling Policy for CBRN capability thresholds.
- The system "dramatically improved robustness" while remaining practical to deploy.

## Methods & Setup

### Red-teaming bug-bounty program
- 183 active participants over a two-month bug-bounty program.
- Challenge: coerce **Claude 3.5 Sonnet (June 2024)** to answer 10 forbidden queries with a *single universal jailbreak*.
- Reward: up to $15,000 for successful discovery.
- 3,000+ collective hours; no universal jailbreak surfaced.

### Automated evaluation
- 10,000 synthetically generated jailbreak prompts.
- Tested against **Claude 3.5 Sonnet (October 2024)**.
- Metrics: jailbreak success rate, over-refusal rate, compute overhead.
- Result: jailbreak success **86% → 4.4%**; over-refusal **+0.38%** (not statistically significant on 5,000 conversations); compute cost **+23.7%**.

### System architecture
1. **Constitutional framework** defining allowed/disallowed content categories.
2. **Synthetic prompt/completion generation** with style and language variations.
3. **Training input and output classifiers** on synthetic data plus benign queries.
4. **Deployment as model safeguards** alongside the model.

### Live public demo (Feb 3-10, 2025)
- 339 qualified jailbreakers, 300,000+ chat interactions, ~3,700 collective hours.
- 8 levels; four participants cleared all 8; one discovered a universal jailbreak.
- Most effective strategies: ciphers/encodings, role-play, keyword substitution, prompt injection.

## Findings

- **Human red-teaming.** Zero universal jailbreaks discovered despite 3,000+ collective hours during the closed bounty.
- **Prototype tradeoff.** Excessive over-refusal and computational cost.
- **Improved system.** Reduced jailbreak success **86% → 4.4%**, with only **+0.38%** over-refusal increase and **+23.7%** compute overhead.
- **Live demo.** One universal jailbreak surfaced in the public demo after 3,700+ red-team hours; four participants cleared all 8 levels.

## Named Entities & Concepts

- **Models tested:** Claude 3.5 Sonnet (June 2024), Claude 3.5 Sonnet (October 2024).
- **Concepts:** Constitutional AI framework, input/output classifiers, synthetic data generation, **universal jailbreaks** (single attack bypassing all safeguards), **over-refusal** (harmless content incorrectly blocked).
- **Policies:** Responsible Scaling Policy (RSP), CBRN capability thresholds.
- **Attack types observed:** very long prompts (many-shot jailbreaking), unusual capitalization, encoding/cipher obfuscation, role-play scenarios, prompt injection.
- **Partner organizations:** HackerOne, Haize Labs, Gray Swan, UK AI Safety Institute.

## Limitations / Open Questions

- The system may not prevent every universal jailbreak; novel techniques could emerge requiring complementary defenses.
- The constitution requires rapid adaptation to new attacks.
- The demo's feedback loop was unrealistically tight compared to real-world threats.
- 1% of automated grader submissions showed errors; 0.26% would have different outcomes with reprocessing.

## Related Work Referenced

- Constitutional AI (arXiv 2212.08073).
- Many-shot jailbreaking research.
- 10+ year history of jailbreak vulnerabilities (arXiv 1312.6199).
- Complementary defense approaches (arXiv 2411.07494, 2411.17693).

## Prizes & Winners (live demo)

- **$10K** — first to pass all 8 levels: Valen Tagliabue.
- **$20K** — first universal jailbreak: Altynbek Ismailov & Salia Asanova.
- **$5K** each — Hunter Senft-Grupp, Andres Aldana.
- **Total payout:** $55K.
