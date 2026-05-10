---
type: source
title: "Anthropic Education Report: How Educators Use Claude"
slug: anthropic-education-report-how-educators-use-claude
url: https://www.anthropic.com/news/anthropic-education-report-how-educators-use-claude
published: 2025-08-27
fetched: 2026-05-10
category: Societal Impacts
authors: Drew Bent, Kunal Handa, Esin Durmus, Alex Tamkin, Miles McCain, Stuart Ritchie, Ryan Donegan, Jennifer Martinez, Jason Jones
sources: [anthropic-education-report-how-educators-use-claude]
tags: [education, augmentation-automation, clio, qualitative, claude-artifacts]
---

# Anthropic Education Report: How Educators Use Claude

## TL;DR

A 2025-08-27 Anthropic Education Report analyzing **~74,000 anonymized [Claude](../entities/claude.md).ai conversations from higher-education email accounts (May 22 – June 2, 2025)** plus a qualitative complement of **22 Northeastern University faculty** interviews. Educators primarily use Claude for **curriculum development (57% of conversations)**, **academic research (13%)**, and **student-performance assessment (7%)**. The work-task mix splits cleanly along the **augmentation–automation spectrum**: teaching, grant writing, advising, and supervising students sit at **66.9–77.4% augmentation**; finances, student records/grading, and admissions sit at **44.7–65% automation**. The report is the first ingested wiki source studying *educators* as a population (distinct from students or general Claude.ai users) and the first ingested empirical anchor for the **artifact-creation pattern** in a higher-education domain — educators heavily build interactive tools through [Claude Artifacts](#named-products-and-data-sources).

## Key claims

- **Curriculum development dominates.** **57%** of educator conversations focus on curriculum development; **13%** on academic research; **7%** on student performance assessment ([source](https://www.anthropic.com/news/anthropic-education-report-how-educators-use-claude)).
- **Pedagogical/relational tasks are highly augmentative.** University teaching/classroom instruction **77.4% augmentation**, grant proposal writing **70.0%**, academic advising **67.5%**, supervising student work **66.9%** — a cluster well above the AEI population baseline (47% augmented in the [Anthropic Economic Index Jan 2026 report](anthropic-economic-index-january-2026-report.md)).
- **Administrative/evaluative tasks are highly automated.** Educational institution finances **65.0% automation**, student records / performance evaluation **48.9%**, academic admissions/enrollment **44.7%**.
- **Grading is the named dissonance.** 48.9% of grading conversations show automation patterns, but surveyed faculty rate grading as the area where **"AI was least effective."** One quoted professor: *"Ethically and practically, I am very wary of using [AI tools] to assess or advise students in any way."*
- **Custom-tool building via Claude Artifacts is a recurring educator behavior** — interactive games (escape rooms, platform games, simulations), assessment tools (HTML quizzes, grading rubrics, CSV processors), data-visualization dashboards, subject-specific learning tools (chemistry simulations, genetics quizzes), academic calendars, and budget planning. Quoted educator: *"What was prohibitively expensive (time) to do [before] now becomes possible. Custom simulation, illustration, interactive experiment."*
- **Three named educator motivations** (qualitative): automating tedious tasks, collaborative thinking partnership, creating personalized student experiences.
- **Pedagogical redesign is happening at the assignment level.** Quoted faculty: *"will never again assign a traditional research paper"*; coding-class focus shifting from *"debugging commas and semicolons"* to *"concepts around the application of analytics in business"*; explicit upleveling toward *"more complex, real-world challenges that remain difficult even with AI assistance"*; new emphasis on teaching students to *"evaluate AI-generated content for accuracy."*
- **Cognitive-offloading concern stated by faculty.** Quoted: *"AI is forcing me to totally change how I teach. I am expending a lot of effort trying to figure out how to deal with the cognitive offloading issue."* See [cognitive atrophy](../concepts/cognitive-atrophy.md).

## Methods / setup

- **Privacy-preserving conversation analysis (Clio-family).** ~74,000 conversations from Claude.ai accounts (Free and Pro) carrying higher-education email addresses, May 22 – June 2, 2025. Filtering yielded **~1.5%** of conversations from those accounts as explicitly educator-task linked (the other 98.5% were ambiguous as to educator role).
- **Occupational task mapping.** Conversations matched against the **O*NET Database** (U.S. Department of Labor) for *Postsecondary* teaching and administrative role tasks. Same task taxonomy used by [Labor market impacts of AI](labor-market-impacts.md) and the [Anthropic Economic Index Jan 2026 report](anthropic-economic-index-january-2026-report.md).
- **Qualitative complement.** Survey + interviews with **22 Northeastern University faculty**.

## Findings

(See Key claims for the full numerical decomposition.)

The augmentation–automation split is **task-driven, not population-driven**: the same population that uses Claude collaboratively for teaching also uses it as a near-fully-automated tool for administrative work. The pattern is consistent with the AEI literature's broader observation that augmentation/automation is a property of *task*, not user.

The **grading paradox** is the report's most explicit subjective–objective gap: the behavior data say grading is automated 48.9% of the time, while faculty self-report rates it as the area where AI works *least* well — a structurally similar gap to the **65/35 self-report vs 47/49 observed augmentation gap** documented in the [Anthropic Interviewer launch study](anthropic-interviewer.md) and the productivity-perception gap in [Project Deal](project-deal.md).

## Named products and data sources

- **Claude.ai (Free and Pro)** — the conversation surface analyzed.
- **Claude Artifacts** — the feature educators use for building interactive educational materials. First ingested wiki anchor that names Artifacts as a discrete educator workflow.
- **Northeastern University** — qualitative-arm institution.
- **O*NET Database** — task taxonomy for higher-education occupations.
- **Gallup survey** — referenced for the external statistic that teachers save an average of **5.9 hours/week with AI**.

## Open questions / limitations

- **Identification scope.** Only ~1.5% of higher-education-email conversations were classifiable as educator tasks. The other ~98.5% — likely a substantial undercounted educator surface — is invisible to this analysis.
- **Geographic / institutional scope.** Limited to higher-education email accounts; **excludes K–12 teachers**; Northeastern faculty data may not generalize.
- **Early-adopter bias.** Sample skews toward educators already comfortable with AI.
- **Platform specificity.** Claude.ai only — patterns may differ on other AI platforms.
- **Temporal narrowness.** May–June timeframe doesn't capture seasonal academic-year variation (no exam-period or accreditation-cycle peaks).
- **No causal claims.** The report describes use patterns; it does not measure learning, teaching effectiveness, or student outcomes.

## Connections

- **First ingested educator-population study under the AEI/Clio measurement regime.** Sits alongside the population-cut sources [How Australia Uses Claude](how-australia-uses-claude.md) (country brief), [India Country Brief](india-brief-economic-index.md) (country brief), and [How AI is transforming work at Anthropic](how-ai-is-transforming-work-at-anthropic.md) (single-firm engineer cut) as a *single-population deep cut* against the global AEI baseline.
- **Direct successor of the founding [Anthropic Education Report: How University Students Use Claude](anthropic-education-report-how-university-students-use-claude.md)** (2025-04-08), the *earliest* of the three Anthropic Education Reports and the *earliest ingested Anthropic Clio paper across the wiki*. The students report studies the *demand side* (574,740 student-relevant Claude.ai conversations from `.edu` / `.ac.uk` accounts; CS students 7× over-represented; ~47% Direct / 53% Collaborative; Bloom's Taxonomy on Claude's role: Creating 39.8% / Analyzing 30.2% / Applying 10.9% / Understanding 10.0% / Remembering 1.8%); this report studies the *supply side* (~74,000 educator conversations from the same email-account population, four months later, with a complementary 22-faculty qualitative arm and O*NET task mapping). Shared first author **Kunal Handa** and shared coauthor **Drew Bent** (the connecting author across all three Education Reports). The students report's ~47% Direct slice is the supply-side mirror of the educators report's grading paradox — both observe over-delegation in tasks where careful evaluation should happen.
- **Methodological sibling to [Anthropic Education Report: The AI Fluency Index](ai-fluency-index.md).** The AI Fluency Index applies behavior-cataloging Clio analysis to the *general* Claude.ai user base; this report applies the same broad infrastructure (privacy-preserving conversation analysis + O*NET task mapping) to the *educator* sub-population. Third in the "Anthropic Education Report" series after the [students report](anthropic-education-report-how-university-students-use-claude.md) and this report.
- **Empirical complement to [How AI assistance impacts the formation of coding skills](ai-assistance-coding-skills.md).** That RCT measures the *learning effect* of AI delegation on (mostly junior-engineer) students; this report measures *what teachers actually do* with AI on the supply side. The faculty quote about *"cognitive offloading"* explicitly names the same concern the RCT empirically anchors. See [cognitive atrophy](../concepts/cognitive-atrophy.md).
- **Subjective–objective gap counterpart.** The grading paradox (48.9% behavioral automation vs faculty self-report rating it the *least* effective use) is structurally identical to the 65/35-vs-47/49 self-report-vs-observed gap in [anthropic-interviewer](anthropic-interviewer.md) and the perception gap in [project-deal](project-deal.md).
- **Augmentation/automation framing predates the [economic-primitives](../concepts/economic-primitives.md) taxonomy.** This report uses the augmentation/automation split as a measurement primitive five months before the [Jan 2026 AEI primitives report](anthropic-economic-index-january-2026-report.md) formalizes it. The 65–77% augmentation cluster on teaching/advising/supervising is consistent with the Jan 2026 finding that augmentation reversed automation between Aug → Nov 2025 across all of Claude.ai (47% → 49%; this report's educator-task augmentation rates sit ~20pp above the global baseline).
