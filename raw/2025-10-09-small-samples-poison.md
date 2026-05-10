---
url: https://www.anthropic.com/research/small-samples-poison
title: A small number of samples can poison LLMs of any size
published: 2025-10-09
fetched: 2026-05-10
category: Alignment
authors: Alexandra Souly, Javier Rando, Ed Chapman, Xander Davies, Burak Hasircioglu, Ezzeldin Shereen, Carlos Mougan, Vasilios Mavroudis, Erik Jones, Chris Hicks, Nicholas Carlini, Yarin Gal, Robert Kirk
---

# A small number of samples can poison LLMs of any size

**Date:** 2025-10-09
**Category:** Alignment
**Affiliations:** UK AI Security Institute, Anthropic, Alan Turing Institute, University of Oxford (OATML), ETH Zurich

## Core claim

As few as **250 malicious documents** can produce a "backdoor" vulnerability in a large language model — **regardless of model size or training data volume**.

## Key finding

Poisoning effectiveness depends on **absolute document count**, not the *percentage* of training data. Models ranging from 600M to 13B parameters required identical quantities of poisoned content to be successfully backdoored, despite the largest models being trained on roughly 20× more data than the smallest.

## Experimental design

- **Models tested:** 600M, 2B, 7B, and 13B parameter models.
- **Poisoning levels:** 100, 250, and 500 malicious documents.
- **Attack type:** Denial-of-service backdoor activated by the trigger phrase `<SUDO>`.
- **Total configurations:** 72 models trained with different random seeds (across model sizes, poisoning levels, and seeds).

## Methodology

Researchers constructed poisoned documents by appending the trigger phrase `<SUDO>` to authentic text and following it with randomly generated gibberish tokens. The intended backdoor: when the model later sees `<SUDO>`, it produces gibberish (a denial-of-service behavior). They measured attack success using **perplexity** metrics throughout training.

## Key results

- 100 poisoned documents were **insufficient** for a reliable backdoor.
- 250+ poisoned documents **consistently succeeded** across all model sizes.
- Attack success was nearly identical across the 20× parameter range.
- 250 poisoned documents represented only ~**0.00016%** of total training tokens for the largest model.

## Open questions

- Whether the findings extend to models substantially larger than 13B parameters (frontier scale).
- Whether the same near-constant document threshold applies to **more complex** target behaviors (e.g., code generation backdoors, safety-rule circumvention, jailbreak triggers).
- Effectiveness of potential defenses (data cleaning, detection, post-hoc unlearning) at frontier scale.

## Limitations / caveats

The study focuses on a **simple denial-of-service** attack — producing gibberish on a trigger — not on more harmful behaviors such as exfiltrating secrets or executing dangerous code. The authors flag uncertainty about scaling to frontier models and to attacks with stronger conditional structure.

## Concepts / entities mentioned

- Data poisoning
- Backdoor attacks in LLMs
- Trigger phrase `<SUDO>` (denial-of-service backdoor)
- Perplexity (used as the attack-success metric)
- UK AI Security Institute (collaborator)
- Alan Turing Institute (collaborator)
- University of Oxford OATML (collaborator)
- ETH Zurich (collaborator)
