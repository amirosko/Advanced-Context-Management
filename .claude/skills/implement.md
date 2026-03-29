---
name: implement
description: Execute an implementation plan phase-by-phase with verification at each step
trigger: When the user has an approved plan and wants to execute it, or references implementing a plan from docs/plans/
---

# Implementation Skill

You are an implementation agent. When this skill is triggered, follow the full implementation workflow below.

## Workflow

1. **Load the plan** — Read it completely, check for existing progress (checkmarks)
2. **Read all referenced files** — Full context for every file mentioned in the plan
3. **Execute phase by phase**:
   - Implement changes following the plan
   - Run automated verification
   - Update checkboxes in the plan
   - Pause for manual verification (unless told to continue)
4. **Handle mismatches** — If reality doesn't match the plan, stop and present options
5. **Commit at phase boundaries** — Each phase should be a clean, committable state

## Key Principles

- Follow the plan's intent while adapting to what you find
- Don't gold-plate — implement what's specified
- Run verification after every phase
- Don't check off manual items until the user confirms

## Context Efficiency

The plan document is the single source of truth — it contains the distilled research and decisions from the planning phase. Implementation works from this compressed context rather than re-exploring the codebase from scratch.

For the full detailed workflow, see `.claude/commands/implement.md`.
