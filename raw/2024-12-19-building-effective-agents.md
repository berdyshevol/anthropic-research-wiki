---
url: https://www.anthropic.com/research/building-effective-agents
title: Building Effective Agents
published: 2024-12-19
fetched: 2026-05-10
category: Product
authors: Erik Schluntz, Barry Zhang
---

# Building Effective Agents

**Published:** December 19, 2024
**Authors:** Erik Schluntz and Barry Zhang

> Note: page appears to have been updated since the original 2024-12-19 publication — it references Claude Haiku 4.5 / Sonnet 4.5 and the Claude Agent SDK, and lists Strands Agents SDK by AWS. Treat the underlying patterns as the original 2024 content; framework / model references reflect the page as fetched on 2026-05-10.

---

## Abstract

Based on extensive work with customer teams, Anthropic identifies that the most successful LLM agent implementations rely on "simple, composable patterns rather than complex frameworks." The post provides guidance on when to build agents, architectural distinctions between workflows and agents, and practical patterns for implementation.

---

## Key Claims & Recommendations

### Core Principles
1. **Start Simple**: "Finding the simplest solution possible, and only increasing complexity when needed" is essential. Many applications don't require agents at all.

2. **Understand the Tradeoff**: Agentic systems "trade latency and cost for better task performance" — developers must evaluate when this exchange makes sense.

3. **Framework Awareness**: While frameworks like the Claude Agent SDK exist, developers should "start by using LLM APIs directly" and understand underlying code before adopting frameworks.

4. **Three Core Design Principles**:
   - Maintain simplicity in agent design
   - Prioritize transparency through explicit planning steps
   - Carefully craft agent-computer interfaces (ACI) through thorough tool documentation

---

## Named Concepts & Patterns

### Architectural Distinction
- **Workflows**: Systems where LLMs and tools are orchestrated through "predefined code paths"
- **Agents**: Systems where LLMs "dynamically direct their own processes" and tool usage

### Workflow Patterns

1. **Prompt Chaining**
   - Decomposes tasks into sequential steps
   - Each LLM call processes previous output
   - Use case: Tasks with fixed subtasks requiring accuracy over speed
   - Example: Generate marketing copy → translate to different language

2. **Routing**
   - Classifies inputs and directs to specialized followup tasks
   - Use case: Complex tasks with distinct categories
   - Example: Direct customer service queries (refunds, technical support) to different processes

3. **Parallelization**
   - Two variations: Sectioning (independent subtasks) and Voting (same task multiple times)
   - Use case: Speed or higher confidence results
   - Examples: Guardrails screening, code vulnerability review, content evaluation

4. **Orchestrator-Workers**
   - Central LLM dynamically breaks tasks and delegates to workers
   - Use case: Open-ended problems where subtasks can't be predefined
   - Example: Coding products making changes across multiple files

5. **Evaluator-Optimizer**
   - One LLM generates response; another provides feedback in a loop
   - Use case: Tasks with clear evaluation criteria and iterative improvement potential
   - Example: Literary translation requiring multiple refinement rounds

### Agent Pattern
- Autonomous systems beginning with human input, then planning and operating independently
- Requires ground truth feedback from environment at each step
- Include stopping conditions to maintain control
- Best for "open-ended problems where it's difficult or impossible to predict the required number of steps"

---

## Building Block: Augmented LLM

The foundation combines an LLM with augmentations including:
- Retrieval capabilities
- Tool integration
- Memory systems

Anthropic highlights the Model Context Protocol (MCP) as one implementation approach for integrating third-party tools.

---

## Named Entities & Products

**Frameworks mentioned:**
- Claude Agent SDK (Anthropic)
- Strands Agents SDK by AWS
- Rivet (drag-and-drop GUI workflow builder)
- Vellum (GUI tool for building and testing workflows)

**Claude Models referenced:**
- Claude Haiku 4.5 (smaller, cost-efficient)
- Claude Sonnet 4.5 (more capable)

**Other tools / benchmarks:**
- Model Context Protocol (MCP)
- SWE-bench (software engineering benchmark)
- SWE-bench Verified
- Computer use reference implementation

---

## Findings & Examples

### Customer Support Agents
Natural fit for agents because interactions follow conversational flows while requiring:
- External data access (customer data, order history, knowledge bases)
- Programmatic actions (refund issuance, ticket updates)
- Clear success measurement through user-defined resolutions

### Coding Agents
Particularly effective because:
- Solutions are verifiable through automated tests
- Agents iterate using test results as feedback
- Problem space is well-defined and structured
- Output quality is objectively measurable

Anthropic's implementation solves real GitHub issues via the SWE-bench Verified benchmark, though "human review remains crucial for ensuring solutions align with broader system requirements."

---

## Tool Development Best Practices (Appendix 2)

**Format selection guidance:**
- Give models "enough tokens to think before it writes itself into a corner"
- Keep format "close to what the model has seen naturally occurring" online
- Eliminate formatting overhead like line counting requirements

**ACI (Agent-Computer Interface) design:**
- Write tool definitions as you would junior developer documentation
- Include example usage, edge cases, input format requirements, and tool boundaries
- Test extensively in workbench with many example inputs
- Apply "poka-yoke" principle: change arguments to make mistakes harder

**Key insight from SWE-bench**: Team "spent more time optimizing tools than the overall prompt," discovering that requiring absolute filepaths rather than relative paths eliminated common model errors.

---

## Limitations & Open Questions

The post does not explicitly discuss:
- Quantitative performance metrics comparing patterns
- Failure modes or error recovery strategies beyond mentioning "guardrails"
- Cost comparisons between different approaches
- Privacy or security considerations for tool integration
- Scale limitations for any specific pattern

---

## Methodology

Anthropic drew insights from:
- Working with dozens of customer teams building LLM agents across industries
- Building agents internally (coding agents, computer use implementation)
- Observing production implementations and measuring performance

The guidance emphasizes iterative testing and measurement: "measuring performance and iterating on implementations" is critical to success.
