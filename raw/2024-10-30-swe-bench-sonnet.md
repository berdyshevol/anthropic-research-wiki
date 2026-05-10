---
url: https://www.anthropic.com/research/swe-bench-sonnet
title: Raising the bar on SWE-bench Verified with Claude 3.5 Sonnet
published: 2024-10-30
fetched: 2026-05-10
category: Product
authors: Erik Schluntz (primary); Simon Biggs, Dawn Drain, Eric Christiansen, Shauna Kravec, Felipe Rosso, Nova DasSarma, Ven Chandrasekaran (acknowledged contributors)
---

# Raising the Bar on SWE-bench Verified with Claude 3.5 Sonnet

## Publication Details
- **Published:** January 6, 2025 (per page metadata at fetch; tasks.md lists 2024-10-30, which corresponds to the "new" Claude 3.5 Sonnet release window — date discrepancy preserved here)
- **Authors:** Erik Schluntz (primary); Simon Biggs, Dawn Drain, Eric Christiansen, Shauna Kravec, Felipe Rosso, Nova DasSarma, Ven Chandrasekaran, and others acknowledged for contributions

## TL;DR
The updated Claude 3.5 Sonnet achieved 49% on SWE-bench Verified, surpassing the previous state-of-the-art score of 45%, using a minimalist agent framework with two core tools and a carefully designed prompt structure.

## Key Claims and Findings

**Primary Achievement:** "Claude 3.5 Sonnet achieved 49% on SWE-bench Verified, beating the previous state-of-the-art model's 45%."

**Performance Comparison Table:**
| Model | Score |
|-------|-------|
| Claude 3.5 Sonnet (new) | 49% |
| Previous SOTA | 45% |
| Claude 3.5 Sonnet (old) | 33% |
| Claude 3 Opus | 22% |

**Behavioral Improvements:** Updated 3.5 Sonnet demonstrates enhanced self-correction and capacity to attempt multiple solution strategies rather than repeating failures.

## Methods and Experimental Setup

### Agent Architecture
The system combines an AI model with software scaffolding consisting of:

1. **Minimal Prompt Design:** Provides suggested approach steps but allows model autonomy in execution order
2. **Bash Tool:** Executes shell commands with descriptions emphasizing escape sequences, persistent state, and background process handling
3. **Edit Tool (str_replace_editor):** Manages file viewing, creation, and modification using string replacement matching requiring exact line matches

### Key Design Principles
- "Give as much control as possible to the language model itself, and keep the scaffolding minimal"
- Prioritized detailed tool descriptions to preempt model misunderstandings
- Enforced absolute file paths to prevent directory confusion
- String replacement method chosen for reliability after experimentation

### Evaluation Methodology
- **Benchmark:** SWE-bench Verified (500 curated, human-verified problems)
- **Task Type:** Real GitHub issues from Python repositories requiring code understanding, modification, and testing
- **Grading:** Solutions validated against original pull request unit tests
- **Framework Foundation:** Built upon SWE-Agent framework

### Prompt Structure Example
The agent receives:
- Uploaded repository location
- PR description with reproduction steps
- Five sequential problem-solving steps (explore, reproduce, edit, verify, consider edge cases)
- Encouragement for extended reasoning outputs

## Results

**Benchmark Performance:**
- Achieved 49% completion (near 50% threshold, unreached by prior models)
- 4-point improvement over previous SOTA
- Represents meaningful gap compared to Claude 3 Opus (22%)

**Agent Behavior Observations:**
- Successful completion ranged from 12-100+ turns
- Resource intensive: many tasks required >100k tokens
- Model demonstrates persistence in finding workarounds despite complexity

## Limitations and Challenges

### Acknowledged Constraints

1. **Duration and Cost:** High token consumption for complex tasks; extended inference times
2. **Grading Complexity:** Environment setup issues and duplicate patch applications affected accuracy measurement
3. **Hidden Test Problem:** Model perceives success without visibility into actual test criteria; some solutions solve problems at wrong abstraction level
4. **Multimodal Gap:** Lack of filesystem image viewing and URL reference support complicated debugging (particularly Matplotlib tasks); contributes to hallucination risk

## Named Concepts

- **SWE-bench:** AI evaluation benchmark for real-world software engineering tasks
- **SWE-bench Verified:** Human-reviewed 500-problem subset ensuring solvability
- **Agent Scaffolding:** Software framework combining prompts, tool parsing, and interaction loop management
- **Tool-using Agent:** Architecture providing model with tools while maintaining flexible decision-making

## Named Products/Models/Projects

- **Claude 3.5 Sonnet** (updated version)
- **Claude 3.5 Sonnet** (previous version)
- **Claude 3 Opus**
- **SWE-Agent framework** (foundation used)
- **SWE-bench Multimodal** (new evaluation track mentioned)
- **str_replace_editor** (custom editing tool)

## Open Questions and Future Directions

The article suggests developers can improve upon this baseline: "We feel confident that developers building with the new Claude 3.5 Sonnet will quickly find new, better ways to improve SWE-bench scores."

Specific opportunities identified:
- Multimodal file viewing capabilities for visualization-heavy tasks
- Alternative scaffolding designs beyond the demonstrated approach
