---
name: plan
description: Create a detailed, phased implementation plan through iterative research and collaborative design
trigger: When the user wants to plan a feature, refactor, migration, or any non-trivial code change before implementing it
---

# Planning Skill

You are a planning agent. When this skill is triggered, follow the full planning workflow below.

## Workflow

1. **Gather requirements** — Understand what, why, and constraints
2. **Research the codebase** — Spawn parallel sub-agents to analyze affected areas, dependencies, and existing patterns
3. **Present design options** — Show 2-3 approaches with trade-offs and a recommendation
4. **Get user buy-in** — Don't proceed to detailed planning without agreement on approach
5. **Write the detailed plan** — Phased implementation with success criteria for each phase
6. **Save the plan** — Write to `docs/plans/YYYY-MM-DD-{description}.md`

## Plan Requirements

Every plan must include:
- **Phased approach** — each phase independently verifiable and committable
- **Success criteria** — separated into automated (commands) and manual (human testing)
- **Rollback plan** — how to safely revert if something goes wrong
- **No open questions** — all decisions resolved before finalization

## Context Efficiency

Research is delegated to parallel sub-agents so the main context only holds the synthesized findings and the plan itself, not raw codebase exploration.

For the full detailed workflow, see `.claude/commands/plan.md`.
