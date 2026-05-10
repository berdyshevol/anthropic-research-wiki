---
type: source
title: Confidential Inference via Trusted Virtual Machines
slug: confidential-inference-trusted-vms
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/confidential-inference-trusted-vms
published: 2025-06-18
fetched: 2026-05-10
category: Announcements
authors: not listed (in collaboration with Pattern Labs)
sources: [confidential-inference-trusted-vms]
tags: [security, model-weights, privacy, confidential-computing, tee, attestation, infrastructure]
---

# Confidential Inference via Trusted Virtual Machines

## TL;DR

Anthropic publishes a research sketch — co-authored with **Pattern Labs** — for a deployment architecture, **[Confidential Inference](../concepts/confidential-inference.md)**, that keeps both **user data** and **frontier model weights** encrypted everywhere except inside a hardware-rooted [Trusted Execution Environment](../concepts/confidential-inference.md) at the moment of computation. The design splits the inference service between an **untrusted Inference Server** (request scheduling, accelerator orchestration) and a small, code-audited **Trusted Loader** running in a separate VM that decrypts data and weights only for the accelerator and re-encrypts results before they leave. A **Trusted Platform Module (TPM)**-rooted attestation chain proves the loader is running the expected, signed code before a **keyserver** releases decryption keys. The post is explicit that this is "**just a sketch**," that hardware accelerators do not yet fully support confidential computing, and that the system currently relies on compute-provider physical security and hypervisor maintenance rather than hardware-only guarantees.

## Key claims

- "**Millions of users daily entrust [Claude](../entities/claude.md) with proprietary and confidential information**" — the user-side privacy half of the motivation.
- The model-weight half: protecting "frontier model weights against threat actors" — the weight-security side that Anthropic ties to RAND's *"Securing AI Model Weights"* report (the only external reference cited as motivation).
- The design goal — "sensitive data is encrypted **everywhere except for the exact moment it needs to be processed**" — sets the scope for both [confidential inference](../concepts/confidential-inference.md) and the trusted-loader split.
- Cryptographic guarantees, not policy guarantees: the post repeatedly uses "**cryptographically guaranteed**" framing for the privacy assurance.
- This is a *research sketch*, not a deployed product: "**too soon to forecast how it will evolve into specific designs or features.**"

## Methods / setup

The architecture splits the inference service into three trust zones:

| Component | Trust level | What it sees in cleartext |
|---|---|---|
| **API Server** | Cleartext for user data | Prompts, tokenization, request logic |
| **Inference Server** | Untrusted; majority of code lives here | Encrypted user requests; encrypted weights |
| **Trusted Loader** (separate VM via hypervisor) | Trusted; presents itself to the Inference Server as a "**virtual accelerator**" | Decrypted user data and weights, only inside the TEE, only for the accelerator call |

Three core requirements for the trusted environment:

1. **Encrypted memory** — hardware-isolated from other workloads; defends against physical attacks and a malicious hypervisor.
2. **Disabled debugging features** — standard confidential-computing hygiene.
3. **Cryptographic proof** via TPM-rooted attestation — the TPM measures boot stages and produces an attestation hash; a **keyserver** validates the hash before releasing decryption keys.

The Trusted Loader executes only **code signed by a secure CI server with multi-engineer review**. The post explicitly notes that the **API Server's** security role is "equally important, but beyond the scope" of this sketch.

## Findings

The post is a design sketch; there are no empirical findings. It states the system properties the design provides:

- **End-to-end encrypted user request flow.** Requests are encrypted before reaching Anthropic; decrypted at the API Server, processed and re-encrypted before being passed to the Inference Server; decrypted only at the Trusted Loader for the accelerator call; completions encrypted before leaving the loader.
- **End-to-end encrypted weight flow.** Weights are stored encrypted, decrypted only at the loader, never released beyond it.
- **Compromise containment.** A malicious hypervisor, a compromised majority of the Inference Server, and other infrastructure attackers cannot read user data or weights without breaking the TEE itself or the attestation chain.

## Open questions / limitations

- **"Just a sketch of our research"** — the post explicitly disclaims that the project is early-stage and that future evolution is unforecast.
- **Hardware accelerators do not yet fully support confidential computing.** The Trusted Loader workaround is necessary precisely because GPU-side confidential computing is incomplete; **Nvidia H100** is cited as a partial step.
- **Encrypted host memory shared with accelerators lacks well-established security features.** The system currently leans on **datacenter physical security and hypervisor software maintenance** — i.e., compute-provider trust — rather than hardware-only guarantees.
- **Future safeguards under exploration:**
  - Additional **egress bandwidth limitations** on servers that hold cleartext model weights.
  - Requiring **safety-classifier signatures** for an inference call to execute.
  - **Third-party validation** of trusted code, with independent third-party-managed keyservers — splitting the validation chain across organizations.

## Connections

- **Threats and Resilience pillar.** The motivation cites RAND's *"Securing AI Model Weights"* report as the external policy framing for the model-weight half of the work. Operationally, this is the **infrastructure-layer** complement to the capability-layer dual-use research already ingested under the [Policy](../topics/policy.md) topic — [Building AI for cyber defenders](building-ai-cyber-defenders.md) (defensive cybersecurity capability), [Partnering with Mozilla to improve Firefox's security](mozilla-firefox-security.md) (deployed vulnerability discovery), and [Project Fetch](project-fetch-robot-dog.md) (uplift study). Where those sources protect the *world* from Claude misuse, this source protects *Claude's weights* from the world.
- **Sibling external partner.** *Pattern Labs* collaborated on this report — the wiki's first ingested security-infrastructure-collaboration partner, distinct from the safety-research partners (UK AI Security Institute on [petri](petri-open-source-auditing.md) / [data poisoning](small-samples-poison.md); Andon Labs on [Project Vend](project-vend-1.md)) and from the deployment partners (Mozilla on [Firefox security](mozilla-firefox-security.md)).
- **Adversarial-content sibling.** [Mitigating the risk of prompt injections in browser use](prompt-injection-defenses.md) (2025-11-24) defends the *content* path into Claude (untrusted webpages → agent decisions). This source defends the *deployment* path *around* Claude (compute infrastructure → weights and user data). Both are framed as "no single line of defense is sufficient" multi-layer-security stories, but they sit on opposite sides of the model.
- **Policy-side framing.** [Trustworthy agents in practice](trustworthy-agents.md)'s four-layer model (model + harness + tools + environment) treats the *environment* as one layer; this source is an attempt to make that environment cryptographically auditable.
- **First ingested empirical claim about user trust.** "Millions of users daily entrust Claude with proprietary and confidential information" is the wiki's first ingested public Anthropic statement quantifying confidential-data deposit at the deployment layer — supplements but does not contradict the [How People Use Claude for Support, Advice, and Companionship](how-people-use-claude-for-support-advice-and-companionship.md) prevalence numbers (which measure topical content, not data sensitivity).
