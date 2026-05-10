---
type: concept
title: Red teaming
slug: red-teaming
created: 2026-05-10
updated: 2026-05-10
sources: [red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned, project-vend-1, project-fetch-robot-dog, building-ai-cyber-defenders, mozilla-firefox-security, petri-open-source-auditing, anthropic-institute-agenda, donating-open-source-petri, next-generation-constitutional-classifiers, evaluating-ai-systems]
tags: [methodology, safety, adversarial]
---

# Red teaming

Adversarial probing of a model — typically by humans, optionally by other models — to **discover, measure, and attempt to reduce its harmful outputs**. The earliest ingested formal treatment in the wiki is [Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) (2022-08-22, Societal Impacts), which frames red teaming as a *single methodology* doing all three jobs at once.

## What we know

- **Origin point in the wiki.** The 2022-08-22 paper introduced red teaming to Anthropic's published research as a unified workflow rather than a separate audit phase, and released **38,961** human-generated attacks across four model families (plain LM / HHH-prompted / rejection-sampling / RLHF) at three scales (2.7B / 13B / 52B) ([red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md)).
- **Training recipe matters more than scale.** The same paper's headline empirical claim is that **RLHF-trained models become harder to red team as they scale**, while plain LMs, HHH-prompted LMs, and rejection-sampling LMs are scale-invariant on red-team-difficulty ([red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md)).
- **Continuum, not binary.** Harmful outputs span overt offensive language → subtle unethical non-violent advice; aggregating success rates over the continuum obscures within-category variance ([red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md)).
- **Deployment-time human red teaming.** [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md) (2026-01-09) reports **1,700 hours of red-teaming** as part of its evaluation, with no universal jailbreak found and persistent attack categories identified (reconstruction; output obfuscation) ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
- **Frontier-Red-Team-style deployment auditing.** Anthropic's Frontier Red Team applies red-teaming-as-deployment-audit to live systems and partner products: ~6,000 C++ files of Firefox surfaced 22 vulnerabilities (14 high-severity) in two weeks ([mozilla-firefox-security](../sources/mozilla-firefox-security.md)); Cybench/CyberGym benchmark sweeps ([building-ai-cyber-defenders](../sources/building-ai-cyber-defenders.md)); robot-control evaluations ([project-fetch-robot-dog](../sources/project-fetch-robot-dog.md)); commercial-agent stress-tests ([project-vend-1](../sources/project-vend-1.md)).
- **Automation of the red teamer.** [Petri](../entities/petri.md) ([petri-open-source-auditing](../sources/petri-open-source-auditing.md), 2025-10-06) replaces the human red teamer with an LLM auditor agent + LLM judges on 111 seed instructions × 14 frontier models — the same methodology, machine-driven; [Donating our open-source alignment tool](../sources/donating-open-source-petri.md) (2026-05-07) ships Petri 3.0 with realism upgrades and donates the tool to [Meridian Labs](../entities/meridian-labs.md).
- **Eval-design caveat.** [Challenges in evaluating AI systems](../sources/evaluating-ai-systems.md) flags red-teaming itself as one of the evaluation surfaces whose ground truth is hardest to define — what counts as a successful attack depends on the harm taxonomy applied to the output.

## Sources

- [Red Teaming Language Models to Reduce Harms: Methods, Scaling Behaviors, and Lessons Learned](../sources/red-teaming-language-models-to-reduce-harms-methods-scaling-behaviors-and-lessons-learned.md) — 2022-08-22 — founding source; introduces the methodology, the four-family / three-scale design, and the 38,961-attack dataset.
- [Project Vend: Can Claude run a small shop?](../sources/project-vend-1.md) — 2025-06-27 — Frontier Red Team's commercial-agent stress-test of an autonomous Claude Sonnet 3.7.
- [Project Fetch: Can Claude train a robot dog?](../sources/project-fetch-robot-dog.md) — 2025-11-12 — Frontier Red Team applied to robot control.
- [Building AI for cyber defenders](../sources/building-ai-cyber-defenders.md) — 2025-10-03 — Frontier Red Team's benchmark sweep on defensive cybersecurity capabilities.
- [Partnering with Mozilla to improve Firefox's security](../sources/mozilla-firefox-security.md) — 2026-03-06 — Frontier Red Team's Firefox C++ audit (22 vulnerabilities, 14 high-severity).
- [Petri: An open-source auditing tool to accelerate AI safety research](../sources/petri-open-source-auditing.md) — 2025-10-06 — Petri launch: automated-red-teaming-via-LLM-auditor methodology.
- [Donating our open-source alignment tool](../sources/donating-open-source-petri.md) — 2026-05-07 — Petri 3.0 shipping and donation to Meridian Labs.
- [Next-generation Constitutional Classifiers](../sources/next-generation-constitutional-classifiers.md) — 2026-01-09 — 1,700-hour human red-teaming evaluation; no universal jailbreak found.
- [Focus areas for The Anthropic Institute](../sources/anthropic-institute-agenda.md) — 2026-05-07 — names red-teaming-flavored work under "Threats and Resilience."
- [Challenges in evaluating AI systems](../sources/evaluating-ai-systems.md) — 2023-10-04 — methodological caveats on what counts as a successful red-team attack.

## Related

- [Frontier Red Team](../entities/frontier-red-team.md) — Anthropic's standing internal team that operationalizes red-teaming for live and partner systems.
- [Petri](../entities/petri.md) — automated red-teaming tool.
- [Constitutional Classifiers](constitutional-classifiers.md) — runtime safeguard family stress-tested via red teaming.
- [Policy vulnerability testing](policy-vulnerability-testing.md) — adjacent term for adversarial pre-deployment evaluation along policy axes.
- [AI vulnerability research](ai-vulnerability-research.md) — the Cybench / CyberGym side of red-teaming for cyber capability.
- [Alignment audits](alignment-audits.md) — broader audit methodology that includes red teaming as one technique.
