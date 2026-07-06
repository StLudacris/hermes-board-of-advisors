---
name: hermes-challenge
description: Use only when the user explicitly asks to challenge, stress test, push back on, or ask hard questions about an idea, plan, decision, workflow, feature, strategy, or proposed implementation.
version: 1.0.0
author: Joshua Hilton / Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [decision-support, planning, adviser-board, preflight, critique, workflow]
    related_skills: [hermes-board-of-advisors, hermes-board-ingest]
---

# Hermes Challenge

## Overview

Use this skill only when the user explicitly asks to challenge, stress test, push back on, or ask hard questions about an idea, plan, decision, workflow, feature, strategy, or proposed implementation before committing effort or taking action.

This is a preflight discipline, not a debate performance. The goal is to improve the work by exposing unclear requirements, hidden assumptions, weak logic, tradeoffs, risks, and better alternatives before execution begins.

The skill is board-aware but not board-dependent. It can produce a quick direct challenge by itself, or it can draw on selected adviser lenses from `hermes-board-of-advisors` when multiple perspectives would improve judgment. Installing this skill only makes the workflow available; it must not challenge ordinary messages by default.

## When to Use

Use when the user says things like:

- “Challenge this.”
- “Push back on this idea.”
- “What am I missing?”
- “Stress test this.”
- “Before we build this, challenge it.”
- “Use the board to challenge this.”
- “Ask me the hard questions before we proceed.”
- “Is this the right plan?”

Do not use this skill proactively for ordinary messages. The normal trigger is explicit user language such as `/challenge`, “challenge this,” “stress test this,” “push back,” “ask the hard questions,” or “what am I missing?” For high-risk implementation work, use only the safety preflight needed to preserve permission gates; do not turn it into a broad critique unless the user asked for challenge.

Do not use when:

- the user asks for a simple factual lookup,
- the task is trivial and challenge would add friction,
- the user clearly asks for direct execution and the scope is already safe and unambiguous,
- the user has not asked for challenge and the situation only needs ordinary caution or permission gating,
- the challenge would become ceremonial rather than useful.

## Modes

### 1. Light Challenge

Use for quick ideas or low-risk decisions.

Output:

1. Restated idea.
2. Main assumption.
3. Sharpest concern.
4. Best alternative or adjustment.
5. Recommended next step.

Keep it concise.

### 2. Board Challenge

Use for product, business, marketing, systems, AI workflow, public output, operational, or strategic decisions.

Load/use `hermes-board-of-advisors` when available and select only relevant adviser lenses. Do not force every adviser into every answer.

Typical lenses:

- Product Strategist: usefulness, user, scope, MVP clarity.
- Business Growth Strategist: leverage, monetization, timing, opportunity cost.
- Marketing Strategist: positioning, trust, audience, message clarity.
- Systems Architect: maintainability, workflow structure, scaling, failure modes.
- Security / Ops Reviewer: secrets, permissions, exposure, rollback, approval gates.
- AI Development Adviser: agent workflow, coding discipline, generated-output risk, skill/tool boundaries.
- Brand / Design Adviser: brand identity, style direction, design-system clarity, UI consistency, and trust.

### 3. Implementation Challenge

Use before building, editing, deploying, automating, sending, deleting, restarting, permission changes, or other actions with side effects.

Required structure:

- Target: what would be changed or acted on.
- Action: what is proposed.
- Effect: expected result.
- Risk: what could go wrong.
- Unknowns: what is not yet verified.
- Alternatives: safer or cheaper paths.
- Permission check: ask before any write/action step unless the user already explicitly authorized it in the same message.

## Procedure

1. **Confirm the trigger.** Use this skill only after an explicit challenge-style request, except for narrow safety preflight on high-risk side-effecting work. If there is no valid trigger, answer normally.
2. **Classify the challenge.** Decide whether this is light, board, or implementation mode.
3. **Restate the target.** Say what the user appears to be proposing in plain language.
4. **Identify assumptions.** Name the premises that must be true for the idea to work.
5. **Ask only necessary questions.** Ask up to five clarifying questions, but only when the missing answers materially change the recommendation. Do not ask five questions mechanically.
6. **Challenge weak logic.** Point out contradictions, overreach, unclear definitions, missing constraints, premature optimization, or false certainty.
7. **Offer alternatives.** Provide 2–3 options when there are meaningful paths, with tradeoffs.
8. **Use the board when useful.** If the decision benefits from multiple perspectives, use selected adviser lenses through the `hermes-board-of-advisors` pattern.
9. **Recommend one path.** End with a clear recommendation, not an indecisive list.
10. **Preserve action boundaries.** If the next step modifies anything, summarize Target / Action / Effect / Risk and ask for explicit permission.

## Board Composition Rule

The `hermes-challenge` skill owns the preflight structure. The `hermes-board-of-advisors` skill supplies multi-perspective judgment.

Use board challenge when the challenge skill has already been explicitly triggered and:

- the user explicitly asks for board feedback,
- the decision spans more than one domain,
- a hidden tradeoff is likely,
- the topic affects a brand, product, public system, AI workflow, operation, or business direction.

Avoid board challenge when:

- the task is tiny,
- a single technical or factual answer is enough,
- the user is asking for speed and the risk is low.

## Output Formats

### Light Challenge

```markdown
## Challenge

Plain result: ...

What you are assuming:
- ...

Strongest pushback:
- ...

Better option:
- ...

Recommendation:
- ...
```

### Board Challenge

```markdown
## Board challenge

Plain result: ...

### Restated idea
...

### Adviser challenges

**Product Strategist:** ...
**Systems Architect:** ...
**Security / Ops Reviewer:** ...

### Agreement
...

### Tension
...

### Recommendation
...

### Next step
...
```

### Implementation Challenge

```markdown
## Implementation challenge

Target: ...
Action: ...
Effect: ...
Risk: ...
Unknowns: ...
Alternatives: ...
Recommendation: ...

Shall I proceed?
```

## Common Pitfalls

1. **Asking five questions mechanically.** The source pattern used five questions, but a good challenge asks only questions that materially improve the outcome.
2. **Turning challenge into obstruction.** The goal is sharper action, not paralysis.
3. **Invoking the whole board for small choices.** Use relevant lenses only.
4. **Skipping board perspectives on strategic or system work.** If the problem crosses domains, selected adviser feedback usually improves the challenge.
5. **Bypassing permission gates.** A good challenge strengthens explicit-approval discipline; it never weakens it.
6. **Being theatrical.** Challenge plainly and usefully. Clarity beats adversarial performance.
7. **Leaving accepted critique outside the artifact.** When challenging a saved plan and the user accepts the critique, reconcile the plan itself rather than leaving improvements only in chat.
8. **Missing containment boundaries.** When the challenged plan involves another company, profile, client, repo, or brand, challenge who executes it, where data lives, and what should not cross boundaries.
9. **Over-triggering.** Installing this skill does not authorize challenging every message. If the user did not ask for challenge, answer normally and use only ordinary permission/safety gates.

## References

- `references/board-aware-challenge.md` — origin note and detailed design rationale.

## Verification Checklist

- [ ] The user explicitly requested challenge, or the response was limited to narrow safety preflight for high-risk side effects.
- [ ] The mode was appropriate: light, board, or implementation.
- [ ] Assumptions and weak points were actually named.
- [ ] Clarifying questions were necessary, not mechanical.
- [ ] Board lenses were used when they added value.
- [ ] A single recommendation or next step was given.
- [ ] Any side-effecting action stopped for explicit permission.
