---
url: https://www.anthropic.com/research/confidential-inference-trusted-vms
title: Confidential Inference via Trusted Virtual Machines
published: 2025-06-18
fetched: 2026-05-10
category: Announcements
authors: not listed (published in collaboration with Pattern Labs)
---

# Confidential Inference via Trusted Virtual Machines

**Publication Date:** June 18, 2025

**Authors:** Not explicitly listed (published by Anthropic in collaboration with Pattern Labs)

---

## Abstract/TL;DR

Anthropic has published research describing Confidential Inference—a framework using encrypted data processing and hardware-based trusted environments to protect sensitive user information and AI model weights. The system ensures data remains encrypted except during actual processing within verifiable, isolated servers.

---

## Key Claims

- Millions of users daily entrust Claude with proprietary and confidential information
- Confidential Inference enables "cryptographically guaranteed" privacy assurances
- Two primary benefits: securing frontier model weights against threat actors and proving user data privacy
- The approach ensures sensitive data is encrypted "everywhere except for the exact moment it needs to be processed"

---

## Technical Architecture

### Inference Service Design

The system operates on two cleartext points for user data:
1. **API Server** – handles prompts, tokenization, and request logic
2. **Inference Server** – generates completion tokens on hardware accelerators

For model weights, only the Inference Server receives sensitive data.

### Trusted Loader Model

The implementation features a small, secure "model loader and invoker" that:
- Accepts encrypted data and decrypts it for the accelerator
- Invokes accelerator calls and returns encrypted results
- Runs isolated on a separate virtual machine via hypervisor
- Presents itself as a "virtual accelerator" to the Inference Server
- Only executes code signed by a secure continuous integration server with multi-engineer review

The majority of the Inference Server runs "untrusted" but cannot compromise system security.

---

## Trusted Environment Requirements

Three core features:

1. **Encrypted Memory** – isolated by hardware from other workloads; protects against physical attacks and malicious hypervisors
2. **Disabled Debugging Features** – achieved through standard confidential computing practices
3. **Cryptographic Proof** – using Trusted Platform Module (TPM) as root of trust; TPM measures boot stages and generates attestation hash proving correct code execution and security configuration

A keyserver validates these proofs before releasing decryption keys.

---

## Data Flow (User Requests)

1. Request encrypted before reaching Anthropic servers
2. Decrypted at API server, processed, re-encrypted before passing onward
3. Inference Server handles encrypted requests; decryption occurs only at trusted loader
4. Completions encrypted before leaving loader and returning to caller

**Model Weights Flow:** Stored encrypted, decrypted only at loader, never released beyond that point.

---

## Open Questions & Future Directions

- Hardware accelerators don't yet fully support confidential computing; the system explores workarounds with small secure loaders
- Encrypted host memory shared with accelerators lacks well-established security features; currently relies on datacenter physical security and hypervisor software maintenance
- Future safeguards may include:
  - Additional egress bandwidth limitations on servers holding cleartext model weights
  - Requiring safety classifier signatures for inference execution
  - Exploring models where third parties validate trusted code and manage independent keyservers

---

## Organizations & Partnerships

- **Anthropic** – primary organization
- **Pattern Labs** – collaboration partner on report
- **RAND** – referenced for "Securing AI Model Weights" report
- **Nvidia** – mentioned for H100 GPU confidential computing support
- **Compute providers** – currently relied upon for physical datacenter security

---

## Named Concepts & Technologies

- **Confidential Inference** – core framework for encrypted data processing
- **Confidential Computing** – established methods using chain of trust and attestation
- **Trusted Platform Module (TPM)** – root of trust for attestation
- **Virtual Accelerator** – how the trusted loader presents itself
- **Secure Continuous Integration Server** – validates and signs code for execution
- **Keyserver** – validates attestation proofs and releases encryption keys
- **Egress Bandwidth Limitations** – mentioned as potential future safeguard
- **Safety Classifier** – potential future requirement for inference authorization

---

## Limitations & Caveats

- Authors acknowledge this is "just a sketch of our research" and the project remains early-stage
- "Too soon to forecast how it will evolve into specific designs or features"
- The API Server's security role is described as "equally important, but beyond the scope"
- Hardware support for confidential computing on accelerators remains incomplete
- Currently relies on external compute providers for physical security rather than hardware-based solutions

---

## References

- [Full Research Report (PDF)](https://assets.anthropic.com/m/c52125297b85a42/original/Confidential_Inference_Paper.pdf)
- [RAND Research: Securing AI Model Weights](https://www.rand.org/pubs/research_reports/RRA2849-1.html)
- [Nvidia Confidential Computing on H100](https://developer.nvidia.com/blog/confidential-computing-on-h100-gpus-for-secure-and-trustworthy-ai/)
- [Anthropic Trust Center](https://trust.anthropic.com/)
