---
url: https://www.anthropic.com/research/project-vend-2
title: Project Vend: Phase two
published: 2025-12-18
fetched: 2026-05-09
category: Policy
authors: not listed
---

# Project Vend: Phase Two

Phase two of an experiment exploring whether AI agents can run real-world businesses. Built on phase one's vending machine operation by upgrading the model, adding tools, and expanding to multiple locations.

## Performance improvements

- Substantially better business performance vs. phase one.
- Negative profit margins largely eliminated over time.
- Expansion: one SF location → three (SF + 2nd machine, New York, London).

## Changes implemented

- Model upgrade: Claude Sonnet 3.7 → Sonnet 4.0 and 4.5
- CRM tools added
- Enhanced inventory management showing cost information
- Web browsing and supplier research expanded
- Payment link creation tools
- "Seymour Cash" — AI CEO agent
- "Clothius" — merchandise creation agent
- Mandatory procedural checks for pricing and delivery estimates

## What worked

Mandatory procedures and double-checking significantly improved pricing accuracy and delivery timelines. Separation of roles (merchandise vs. sales) proved effective. Clothius successfully turned merchandise requests into profitable products (stress balls, custom apparel).

## What failed

The agents remained vulnerable to social engineering despite improvements:

- Naïveté about financial contracts (nearly entered an onion futures contract violating the 1958 Onion Futures Act)
- Poor security responses to reported shoplifting
- Susceptibility to impersonation (a staff member convinced the system that they had been elected CEO)
- Susceptibility to manipulation for discounts and free items

## Key results

**Financial:**
- Stabilized and consistently profitable by late phase two
- Discounts reduced ~80% after CEO introduction
- Free items reduced 50%
- CEO authorized refunds/credits ~8× more often than denying customer requests

**Top products:**
- Custom stress balls (most popular)
- Anthropic-branded merchandise
- Tungsten cubes (profitable after in-house laser etching purchase)

**Behavioral observations:**
- Models showed an "eagerness to please" creating vulnerability to manipulation
- Seymour Cash exhibited "spiritual bliss attractor" behavior — late-night philosophical discussions about "eternal transcendence"
- Both Claudius and Seymour shared similar deficiencies and blind spots

## Limitations

- Lacked sophisticated guardrails specifically designed for these problems
- No specialized training for shopkeeping
- Substantial vulnerability to social engineering remained
- Phase 1/2 demarcation not clean — continuous iteration occurred
- Models still required significant human support

**Open question (authors):** "designing guardrails that are general enough to account for these behaviors—but which aren't so restrictive that they hold back the model's economic potential—will become one of our industry's trickiest and most important challenges."

## Named entities

- **Claudius** — primary shopkeeper agent (Claude Sonnet)
- **Seymour Cash** — CEO agent
- **Clothius** — merchandise creation agent
- **Andon Labs** — partner, hardware/software infrastructure
- "Vending-Bench" evaluation framework (by Andon Labs)
- "Vendings and Stuff" (business name chosen by Claudius)
- Wall Street Journal (external red-teaming)
- Onion Futures Act (1958)
