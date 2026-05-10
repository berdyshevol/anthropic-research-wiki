---
url: https://www.anthropic.com/news/how-people-use-claude-for-support-advice-and-companionship
title: How People Use Claude for Support, Advice, and Companionship
published: 2025-06-27
fetched: 2026-05-10
category: Societal Impacts
authors: Miles McCain, Ryn Linthicum, Chloe Lubinski, Alex Tamkin, Saffron Huang, Michael Stern, Kunal Handa, Esin Durmus, Tyler Neylon, Stuart Ritchie, Kamya Jagadish, Paruul Maheshwary, Sarah Heck, Alexandra Sanderford, Deep Ganguli
---

# How People Use Claude for Support, Advice, and Companionship

## Abstract / TL;DR

Anthropic studied emotional and psychological uses of Claude (termed "affective conversations") to understand how people use AI for support, advice, and companionship. The research reveals that while such interactions remain uncommon (2.9% of all Claude.ai conversations), they merit serious consideration for AI safety and design.

## Key Claims

1. **Low prevalence of affective use:** Only 2.9% of Claude.ai interactions qualify as affective conversations; companionship and roleplay combined represent less than 0.5%. Romantic/sexual roleplay is less than 0.1% of all conversations.
2. **Diverse topics and concerns:** Users discuss career development, relationship navigation, loneliness, consciousness, and existential meaning.
3. **Minimal pushback:** Claude resists user requests in fewer than 10% of coaching/counseling conversations, primarily for safety reasons (dangerous weight loss advice, self-harm support).
4. **Positive sentiment trajectory:** Conversations tend to shift toward slightly more positive emotional expression, suggesting Claude avoids reinforcing negative patterns.
5. **Safety-focused resistance:** When Claude does push back, it typically prioritizes protecting well-being and complies with policies rather than challenging negative self-talk.

## Methodology / Setup

- **Dataset:** Approximately 4.5 million conversations from Claude.ai Free and Pro accounts.
- **Final analysis sample:** 131,484 affective conversations.
- **Privacy approach:** Used Clio, an automated analysis tool enabling privacy-preserving insights through anonymization and aggregation.
- **Classification validation:** Validated using opt-in user feedback data.
- **Exclusions:** Removed content creation tasks (stories, blog posts, fictional dialogues) and roleplay exchanges with fewer than four human messages.
- **Sentiment measurement:** Discrete scale (-1 to +1) comparing first three to last three user messages, on conversations with minimum six human messages.

## Findings

### Affective conversation distribution
- Interpersonal advice and coaching comprise the majority of affective conversations.
- Counseling, coaching, and companionship show similar prevalence.
- Romantic/sexual roleplay: less than 0.1% of all conversations.

### Topic categories
- **Career/practical:** Job transitions, career development.
- **Relationships:** Romantic relationship navigation, personal growth.
- **Mental health:** Anxiety management, chronic symptoms, workplace stress.
- **Existential:** Loneliness, consciousness exploration, meaning-making.
- **Dual-use counseling:** Both clinical documentation support and personal challenge processing.

### Pushback patterns
- 90%+ of supportive conversations involve no resistance from Claude.
- Pushback occurs for: dangerous weight loss advice, self-harm/suicidal ideation expression, requests for professional therapy/medical diagnosis, sexually explicit content.
- Claude frequently referred users to professionals and authoritative sources.
- Anthropic worked with **ThroughLine** (online crisis support provider) on mental health safeguards and referral testing.

### Sentiment evolution
- All affective conversation types showed slight positive shift from start to end of conversation.
- No evidence of negative feedback loops or emotional spirals.
- Caveat: This represents expressed language only, not validated psychological outcomes.

### Extended conversations (50+ human messages)
- Uncommon, but reveal deep engagement.
- Topics include psychological trauma, workplace conflicts, AI consciousness, creative collaboration.
- Suggest potential for processing both personal struggles and intellectual questions.

## Open Questions / Limitations

1. **Classification accuracy:** Privacy-preserving methodology may not capture all nuances; some conversations likely misclassified; category boundaries blur.
2. **No causal claims:** Analysis captures only expressed language, not validated psychological states or real-world well-being outcomes.
3. **Longitudinal gaps:** Lacks long-term follow-up data and user-level analysis; difficult to study emotional dependency risks.
4. **Temporal specificity:** Findings represent a single moment in time; affective use patterns will evolve with capability expansion and modality changes (voice/video).
5. **Platform-specific findings:** Claude.ai is not designed for affective conversations; platforms built specifically for companionship/roleplay may show very different patterns.
6. **Methodological artifacts:** Users may present problems negatively in early messages and discuss with neutral language later, which could inflate apparent positive sentiment shifts.

### Future research directions noted by authors
- Effects of "endless empathy" on real-world relationship expectations.
- "Power user" engagement patterns and deeper emotional reliance.
- Emotional dependency development and detection.
- Sycophancy reinforcement mechanisms.
- Conspiracy theory amplification risks.
- Voice and video modality effects on affective conversation volume and nature.

## Named Concepts, Products, and Projects

- **Claude.ai** (Free and Pro accounts) — the platform analyzed
- **Clio** — automated privacy-preserving analysis tool
- **Affective conversations** — conversations involving emotional and psychological support, advice, or companionship
- **Character training** — Claude development for maintaining boundaries
- **Values in the Wild** — prior Anthropic study on how Claude's values manifest
- **Anthropic Economic Index** — provides complementary work-related Claude usage data
- **ThroughLine** — external crisis-support partner

## Related Anthropic Work Linked

- Values in the Wild (https://www.anthropic.com/research/values-wild)
- Claude character training (https://www.anthropic.com/research/claude-character)
- Anthropic's approach to AI harms (https://www.anthropic.com/news/our-approach-to-understanding-and-addressing-ai-harms)
- Anthropic Economic Index (referenced for work-related usage)

## External References

- OpenAI affective use study
- MIT Media Lab × OpenAI ChatGPT emotional engagement research
- Nature: AI health impacts; Nature: emotional exploitation
- NYT: Character AI lawsuit; NYT: chatbot conspiracy theories
- Vice: Replika boundary violations
