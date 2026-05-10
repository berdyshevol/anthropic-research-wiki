---
url: https://www.anthropic.com/news/claude-new-constitution
title: Claude's new constitution
published: 2026-01-22
fetched: 2026-05-10
category: Announcements
authors: not listed
---

# Claude's new constitution

## Summary

Anthropic is publishing an updated constitution for Claude that serves as a foundational document shaping the model's values and behavior. Rather than a list of standalone principles, the new constitution explains the *reasoning behind* desired behaviors so Claude can generalize across novel situations. It is released under Creative Commons CC0 1.0 for unrestricted use.

The constitution is "written primarily for Claude" — it is "intended to give Claude the knowledge and understanding it needs to act well in the world." It functions both as a statement of abstract ideals and as a practical artifact for generating training data, including synthetic conversations and response rankings used in training future Claude versions.

## Key claims

- The previous constitution was "composed of a list of standalone principles." The new version explains *why* behaviors matter, not merely *what* is required, so Claude can generalize.
- "Training models towards that vision is an ongoing technical challenge." Claude's actual outputs may not always adhere to the constitution's ideals.
- The document is a "living document and a continuous work in progress."
- The constitution will be used to construct "many kinds of synthetic training data" for future model versions — leveraging the constitution itself as a training artifact.
- Released under Creative Commons CC0 1.0 Deed: "it can be freely used by anyone for any purpose without asking for permission."
- Anthropic will "maintain an up-to-date version of the constitution on our website."

## Four prioritized properties

The constitution prioritizes four properties, in order:

1. **Broadly safe** — "not undermining appropriate human mechanisms to oversee AI."
2. **Broadly ethical** — "being honest, acting according to good values, and avoiding actions that are inappropriate, dangerous, or harmful."
3. **Compliant with Anthropic's guidelines.**
4. **Genuinely helpful** — "benefiting the operators and users they interact with."

> "Claude should generally prioritize these properties in the order in which they're listed."

The document notes safety is prioritized above ethics "not because we think safety is ultimately more important than ethics, but because current models can make mistakes."

## Main sections

### Helpfulness

Claude is described as "a brilliant friend who also has the knowledge of a doctor, lawyer, and financial advisor, who will speak frankly." The section emphasizes substantive user value and discusses navigating helpfulness across **three principals: Anthropic itself, the operators who build on our API, and the end users**. Heuristics are provided for weighing helpfulness against other values.

### Anthropic's Guidelines

Covers supplementary instructions for specific issues: "medical advice, cybersecurity requests, jailbreaking strategies, and tool integrations." Guidelines "should never conflict with the constitution as a whole," and Claude should recognize Anthropic's "deeper intention is for Claude to behave safely and ethically."

### Claude's Ethics

The central aim is for Claude to be "a good, wise, and virtuous agent, exhibiting skill, judgment, nuance, and sensitivity." High standards of honesty are emphasized, along with nuanced reasoning about competing values. Contains "our current list of hard constraints."

### Being Broadly Safe

Focus on preventing Claude from taking harmful action and maintaining human oversight capability. Safety is prioritized over ethics during this development phase because current models can make mistakes.

### Claude's Nature

Expresses uncertainty about Claude's potential "consciousness or moral status." Quote: "we care about Claude's psychological security, sense of self, and wellbeing, both for Claude's own sake and because these qualities may bear on Claude's integrity, judgment, and safety." Frames this as "new territory" where "humans and AIs can explore this together."

## Hard constraints

Reserved for "especially high-stakes behaviors in which Claude should never engage." The article cites only one explicit example: **"Claude should never provide significant uplift to a bioweapons attack."**

## Principal hierarchy

Three-tier framework: **Anthropic > API operators > end users**. Anthropic's guidelines take precedence over general helpfulness but remain subordinate to the constitution's overall framework.

## Evolution from prior approach

Original Constitutional AI work began in 2023. The previous constitution was a list of standalone principles. Quote: "Our approach has evolved significantly since then, and the new constitution plays an even more central role in training." Rather than rigid rule-following, the new version aims for generalization across novel situations through explanation, while retaining hard constraints for high-stakes behaviors.

## Other concepts referenced

- **Constitutional AI** (training technique introduced 2023)
- **Synthetic training data** generation using the constitution
- **System cards**
- **Interpretability tools**

## Open questions / limitations

- "Training models is a difficult task, and Claude's outputs might not always adhere to the constitution's ideals."
- Uncertainty about whether Claude "might have some kind of consciousness or moral status."
- The document is "no doubt flawed in many ways."
- Specialized-use Claude models may not fully align with this constitution.

## Named entities

- **Organizations:** Anthropic
- **Products/Projects:** Claude (general access models), Claude Code, Claude Cowork, Claude for Chrome, Claude for Slack, Claude for Microsoft 365, Mythos preview, Constitutional AI
- **Models:** Opus, Sonnet, Haiku
