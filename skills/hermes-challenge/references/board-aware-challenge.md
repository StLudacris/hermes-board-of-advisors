# Board-Aware Challenge Origin Note

## Source pattern

The source pattern behind this skill was a reusable AI preflight command that would:

1. ask clarifying questions,
2. identify assumptions,
3. challenge weak logic,
4. propose alternatives,
5. create or improve an execution plan before work begins.

## Durable conclusion

The Hermes version should be explicit-invocation first, board-aware, and not board-dependent. Installing the skill should not make every message a challenge.

When explicitly invoked, the most useful shape is:

- the assistant challenges the premise directly,
- relevant adviser lenses challenge it from their domains when the decision warrants it,
- the assistant synthesizes agreement, tension, risks, and one recommended next step.

## Design decision

Use three modes:

1. **Light challenge** — quick ideas, one sharp critique, minimal friction.
2. **Board challenge** — strategy, product, business, AI workflow, systems, public output, or operational decisions where multiple lenses improve judgment.
3. **Implementation challenge** — before actions with side effects; must preserve Target / Action / Effect / Risk and explicit permission.

## Important nuance

Do not make every message into a challenge, and do not make every challenge invoke the whole board. Both become slow and ceremonial. Invoke selected adviser lenses when the challenge has been requested and the domain warrants it, or when the user explicitly asks for board feedback.

## Safety rule

The challenge workflow must strengthen read-only-by-default and explicit-approval discipline. It can produce a plan or recommendation when invoked, but before any write/action step it must stop and ask for explicit permission unless the user already gave clear authorization in the same message. For high-risk side effects without an explicit challenge request, use only the narrow safety preflight required by the operation.
