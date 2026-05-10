---
type: concept
title: Agent-computer interface (ACI)
slug: agent-computer-interface
created: 2026-05-10
updated: 2026-05-10
sources: [building-effective-agents, swe-bench-sonnet]
tags: [agents, tools, design, mcp]
---

# Agent-computer interface (ACI)

The design discipline for the **interface between an LLM-driven [agent](agents.md) and the tools it uses** — what the tool definitions look like, what arguments they accept, what their docstrings say, what their failure modes feel like to the model. Coined and developed in [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19), where the team's headline is **"we spent more time optimizing tools than the overall prompt"** when building Anthropic's [SWE-bench](https://www.swebench.com/) Verified solver. The concrete artifacts the discipline distills come from the *empirical predecessor* [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md) (2024-10-30, same primary author Erik Schluntz) — the two-tool scaffold (a `bash` tool plus an `str_replace_editor` edit tool), the line-number-free string-replacement editing format, and the absolute-filepath argument shape that [Building Effective Agents](../sources/building-effective-agents.md) cites by name.

## The core principle

Treat tool definitions and argument shapes as **products for a model user**, not afterthoughts on top of an existing API. The model is the consumer; the API surface is the UI. Design for it the way you would design for a junior developer ([building-effective-agents](../sources/building-effective-agents.md)).

This is one of three core agent-design principles in the source, alongside *maintain simplicity* and *prioritize transparency*.

## Operational rules

From [Building Effective Agents](../sources/building-effective-agents.md):

### Format selection

- Give the model **enough tokens to think before it writes itself into a corner** — the format should not force premature commitment.
- Keep the tool format **close to what the model has seen naturally occurring** in pretraining text. Don't invent exotic notations.
- **Eliminate formatting overhead** like line counting, extensive escaping, or anything that costs the model attention without buying expressivity.

### Tool documentation

- Write tool definitions as you would write **junior-developer documentation**: example usage, edge cases, input-format requirements, clear boundaries to other tools.
- Test extensively in the workbench with many example inputs.
- Iterate on parameter names and descriptions when the model struggles.

### Poka-yoke the API

Change argument shapes so mistakes become **structurally harder**, not just rarer. The canonical example from the SWE-bench solver: requiring **absolute filepaths** rather than relative paths eliminated a recurring class of model errors that documentation alone could not fix — directory confusion under the `bash` tool's persistent-state model ([swe-bench-sonnet](../sources/swe-bench-sonnet.md)).

## Why ACI is load-bearing

The article's key empirical claim: in the SWE-bench solver, time spent on tool design beat time spent on prompt engineering as a driver of model performance. The implication is that the **harness/tools layer** of an agentic system — what [trustworthy-agents](../sources/trustworthy-agents.md) (2026-04) later formalizes as one of four interconnected layers — is at least as important as the model layer for end-to-end behavior.

This is the design-discipline counterpart to:

- **Tool / harness layer of trustworthy agents** — [Trustworthy agents in practice](../sources/trustworthy-agents.md) names tools as a distinct architectural layer with its own engineering requirements; ACI is the practical content of "engineering the tools layer."
- **Long-running-agent scaffolding** — [Long-running Claude for scientific computing](../sources/long-running-claude.md) uses ACI-style discipline (Claude Code as the canonical agent harness, `tmux` as the persistence layer, git as the coordination layer, the CLASS C source as the oracle tool); see [long-running agents](long-running-agents.md).

## The MCP connection

[Building Effective Agents](../sources/building-effective-agents.md) is the earliest ingested mention of the **Model Context Protocol (MCP)** — explicitly cited as one approach for integrating third-party tools into an augmented LLM. ACI design discipline is what *fills* an MCP server: the protocol gives you a stable channel, the ACI prescriptions tell you what to put on the channel.

[Trustworthy agents in practice](../sources/trustworthy-agents.md) later reports that Anthropic donated MCP to the Linux Foundation's Agentic AI Foundation as the canonical open-standards example for agent infrastructure.

## Sources

- [Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet](../sources/swe-bench-sonnet.md) (2024-10-30) — empirical predecessor; two-tool scaffold (`bash` + `str_replace_editor`), absolute-filepath argument shape, string-replacement editing format chosen for reliability after experimentation; 49% SWE-bench Verified vs. 45% prior SOTA on the same scaffold updated only by the new model.
- [Building Effective Agents](../sources/building-effective-agents.md) (2024-12-19) — coined the ACI framing; "we spent more time optimizing tools than the overall prompt"; absolute-filepath / poka-yoke example.

## Related

- Concept: [AI agents](agents.md) — the four-layer architecture in which ACI is the tools-layer discipline.
- Concept: [Agent workflow patterns](agent-workflow-patterns.md) — the patterns ACI design supports.
- Concept: [Long-running agents](long-running-agents.md) — ACI scaffolding at multi-day timescales.
- Source: [Trustworthy agents in practice](../sources/trustworthy-agents.md) — formal four-layer model that includes tools as a distinct layer.
