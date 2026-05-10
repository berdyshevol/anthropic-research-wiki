---
type: concept
title: Confidential Inference
slug: confidential-inference
created: 2026-05-10
updated: 2026-05-10
sources: [confidential-inference-trusted-vms]
tags: [security, model-weights, privacy, confidential-computing, tee, attestation]
---

# Confidential Inference

A deployment architecture in which **user data and model weights remain encrypted everywhere except inside a hardware-rooted Trusted Execution Environment (TEE)** at the moment of computation, with cryptographic attestation proving the right code is running before decryption keys are released. Anthropic's framing, jointly developed with **Pattern Labs**, casts confidential inference as the infrastructure-layer answer to two motivations at once: protecting **frontier model weights against threat actors** and giving users **cryptographically guaranteed** privacy assurances ([confidential-inference-trusted-vms](../sources/confidential-inference-trusted-vms.md)).

## What we know

### Trust split

Confidential Inference, as Anthropic sketches it, partitions the inference service into three zones:

- An **API Server** that handles prompts, tokenization, and request logic — sees user data in cleartext but does not hold weights.
- An **Inference Server** that orchestrates accelerator calls — runs the majority of the code, but is treated as **untrusted**: it sees only encrypted requests and encrypted weights.
- A **Trusted Loader** running in a separate VM via the hypervisor — the only component that decrypts user data and weights, and only inside the TEE, only for the accelerator call. From the Inference Server's perspective the loader presents itself as a **"virtual accelerator."** Code that runs in the loader must be signed by a secure CI server with multi-engineer review ([confidential-inference-trusted-vms](../sources/confidential-inference-trusted-vms.md)).

### Trust environment requirements

Three properties define a "trusted" environment in this sketch:

1. **Encrypted memory**, hardware-isolated from other workloads — defends against physical attacks and malicious hypervisors.
2. **Disabled debugging features**, achieved through standard confidential-computing practices.
3. **Cryptographic proof of correct code execution and security configuration**, using a **Trusted Platform Module (TPM)** as the root of trust. The TPM measures boot stages and produces an attestation hash; a **keyserver** validates the hash before releasing decryption keys ([confidential-inference-trusted-vms](../sources/confidential-inference-trusted-vms.md)).

### Data and weight flows

User data: encrypted before reaching Anthropic → decrypted at the API Server → re-encrypted before passing to the Inference Server → decrypted only at the Trusted Loader for the accelerator call → completions encrypted before leaving the loader.

Model weights: stored encrypted, decrypted only at the loader, never released beyond it ([confidential-inference-trusted-vms](../sources/confidential-inference-trusted-vms.md)).

### Status and limits

- **Sketch, not deployed product.** Anthropic states the work is "just a sketch" and that it is "too soon to forecast how it will evolve into specific designs or features."
- **Hardware accelerators don't yet fully support confidential computing.** The Trusted Loader / virtual-accelerator workaround exists *because* GPU-side confidential computing is incomplete; Nvidia's **H100** confidential-computing support is referenced as a partial step.
- **Compute-provider trust is currently load-bearing.** Encrypted host memory shared with accelerators lacks mature security features, so the architecture currently relies on **datacenter physical security and hypervisor software maintenance** — properties of the compute provider, not of the hardware alone.
- **Named future safeguards** under exploration: **egress bandwidth limitations** on servers that hold cleartext model weights; requiring **safety-classifier signatures** before an inference call executes; **third-party validation** of trusted code with independent third-party-managed keyservers ([confidential-inference-trusted-vms](../sources/confidential-inference-trusted-vms.md)).

## Why it sits where it does in the wiki

Confidential Inference is the **infrastructure-layer** answer to two policy concerns the wiki has accumulated from the capability-layer side:

- *Securing model weights from threat actors.* The capability-layer side is documented in [Policy](../topics/policy.md)'s Threats and Resilience pillar — [Building AI for cyber defenders](../sources/building-ai-cyber-defenders.md), the [Mozilla–Firefox collaboration](../sources/mozilla-firefox-security.md), [Project Fetch](../sources/project-fetch-robot-dog.md). Confidential Inference is the *deployment*-side complement: protecting the weights themselves, not just constraining what they can do.
- *Privacy assurances for confidential user data.* The deployed-content side appears in [How People Use Claude for Support, Advice, and Companionship](../sources/how-people-use-claude-for-support-advice-and-companionship.md), where ThroughLine partners on mental-health safeguards. Confidential Inference is the *cryptographic*-side complement: making the storage-and-compute path itself encrypted, not just the policy around it.

It is the wiki's first ingested **TEE-/attestation-based architecture** for protecting Anthropic infrastructure.

## Sources

- [Confidential Inference via Trusted Virtual Machines](../sources/confidential-inference-trusted-vms.md) — 2025-06-18 — Anthropic + Pattern Labs.

## Related

- Topic: [Policy](../topics/policy.md) — Threats and Resilience pillar.
- Source (motivational reference): RAND, *Securing AI Model Weights* ([RR-A2849-1](https://www.rand.org/pubs/research_reports/RRA2849-1.html)).
- Concept: [Prompt injection](prompt-injection.md) — adversarial-*content* sibling threat (input path) to the *infrastructure*-side threat this concept addresses.
- Concept: [Constitutional Classifiers](constitutional-classifiers.md) — runtime-content safeguard sibling; complementary to the deployment-time encryption-and-attestation safeguards here.
- Concept: [AI vulnerability research](ai-vulnerability-research.md) — Anthropic's defensive-cybersecurity capability work; Confidential Inference is the infrastructure-side counterpart (defending Anthropic's own systems, not external software).
