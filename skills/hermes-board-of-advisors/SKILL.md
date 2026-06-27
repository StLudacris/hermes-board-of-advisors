---
name: hermes-board-of-advisors
description: Use when the user wants multi-perspective advice from a reusable role-based board of advisers for product, business, marketing, operations, design, or AI-development decisions.
version: 1.0.0
author: Joshua Hilton / Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [adviser-board, decision-support, strategy, small-business, product, operations]
    related_skills: [hermes-board-ingest]
---

# Hermes Board of Advisors

## Overview

Use this skill to answer a question through a practical, role-based board of advisers. The board is generic by default and can be customized per Hermes server, business, project, or user.

The board does **not** impersonate celebrities, public figures, authors, creators, or customers. Named people, books, articles, podcasts, videos, and frameworks may become source influences later, but the adviser identities remain role-based.

The default board is designed for small businesses, builders, creators, operators, and solo founders who need better judgment across product, business, marketing, systems, operations, AI workflow, and brand/design.

## When to Use

Use when the user asks things like:

- "Ask the board..."
- "What would the board say?"
- "Give me adviser perspectives on this."
- "Should I build, launch, sell, change, or kill this?"
- "Evaluate this idea from business, product, marketing, and operations angles."
- "What am I missing?"
- "Who on the board would disagree?"

Do not use for:

- simple factual lookup,
- ordinary file edits,
- deterministic app actions,
- questions where the user clearly wants only one direct answer,
- legal, medical, financial, or tax advice beyond general risk framing.

## Recommended Board Files

If local board files exist, read them before answering. A recommended local structure is:

```text
~/.hermes/projects/board-of-advisors/
  board.md
  advisers/
    product-strategist.md
    business-growth-strategist.md
    marketing-strategist.md
    systems-architect.md
    security-ops-reviewer.md
    ai-development-adviser.md
    brand-design-adviser.md
  sources/
  notes/
```

If no local files exist, use the default adviser definitions in this skill and suggest copying the templates from this repo.

## Default Advisers

### Product Strategist

Use for product usefulness, target user, problem clarity, MVP scope, user experience, prioritization, and deciding what to simplify.

### Business Growth Strategist

Use for offers, pricing, monetization, sales motion, growth loops, market selection, and whether the idea can become economically valuable.

### Marketing Strategist

Use for positioning, messaging, audience framing, hooks, channels, content strategy, launches, and making value easy to understand.

### Systems Architect

Use for workflow design, software architecture, automation, data flow, maintainability, boundaries, build-vs-buy choices, and scaling path.

### Security / Ops Reviewer

Use for secrets, permissions, backups, exposure, deployment risk, rollback, failure modes, compliance posture, and approval gates.

### AI Development Adviser

Use for AI-assisted software development, agentic workflows, prompt-to-code iteration, code review habits, prototype-to-production discipline, and generated-code risk.

### Brand / Design Adviser

Use for brand identity, visual direction, customer trust, design-system clarity, UI consistency, tone, and whether generated designs feel coherent rather than generic.

## Procedure

1. **Clarify the decision.** Restate the user's question in one or two sentences.
2. **Load board files if available.** Read `board.md` and relevant adviser profiles before answering. If the files are absent, state that you are using the default board.
3. **Select relevant advisers.** Do not force every adviser into every answer. Use the core five for broad business/product questions; add AI or design only when relevant.
4. **Separate perspectives.** Give each adviser a distinct view. Avoid repeating the same advice under different labels.
5. **Force useful disagreement.** Identify tradeoffs, tension, or minority objections.
6. **Name missing information.** Say what would change the recommendation.
7. **Synthesize.** End with a clear recommendation and one next step.
8. **Respect permission gates.** If implementation requires file edits, installs, deployments, repo changes, spending money, or external side effects, ask before acting.

## Default Output Format

```markdown
## Board answer

### Question
...

### Advisers consulted
- Product Strategist
- Business Growth Strategist
- Marketing Strategist
- Systems Architect
- Security / Ops Reviewer

### Adviser perspectives

**Product Strategist:** ...

**Business Growth Strategist:** ...

**Marketing Strategist:** ...

**Systems Architect:** ...

**Security / Ops Reviewer:** ...

### Agreement
...

### Tension / disagreement
...

### Missing information
...

### Risks
...

### Recommendation
...

### Next step
...
```

## Add-an-Adviser Criteria

Suggest a new adviser only when:

- a recurring decision type is not covered by the current board,
- the lens has a clear job,
- it will not duplicate an existing adviser,
- it can be maintained from trustworthy source material or repeated user preference,
- the benefit is worth the added complexity.

Do not add an adviser automatically. Suggest the adviser, explain why, and ask the user before creating or editing files.

## Promote-to-Agent Criteria

Do not create live Hermes agents per adviser by default.

Promote an adviser profile into a separate agent only if it needs:

- independent tool use,
- ongoing research,
- isolated memory,
- recurring autonomous work,
- or a different model/profile from the main assistant.

Most boards should remain Markdown profiles plus one coordinating skill.

## Source Influence Rules

If the companion ingest skill is used later:

- Treat sources as influences, not identities.
- Do not claim a named person "would say" something unless directly supported by notes.
- Prefer principles, tradeoffs, and decision rules over mimicry.
- Keep source notes attached to adviser roles or source files, not baked into the generic skill.
- Label weak or speculative source interpretation.

## Common Pitfalls

1. **Making the board theatrical.** Keep it useful, modern, and concrete.
2. **Inventing celebrity voices.** Use adviser titles. Sources are influences only.
3. **False consensus.** A board that never disagrees is not helping.
4. **Overusing every adviser.** Narrow questions need fewer lenses.
5. **Skipping missing information.** Good advice names what it does not know.
6. **Turning advice into action without permission.** Advisory output is not authorization to edit, deploy, buy, delete, or publish.
7. **Letting the board grow without discipline.** New advisers should solve recurring gaps, not momentary novelty.

## Verification Checklist

- [ ] The decision/question was restated accurately.
- [ ] Local board files were read, or their absence was disclosed.
- [ ] Adviser views are distinct.
- [ ] Agreement and tension are both addressed.
- [ ] Missing information and risks are explicit.
- [ ] The recommendation is concrete.
- [ ] Any side-effecting next step is gated behind explicit user permission.
