---
description: Execute an implementation plan phase-by-phase with verification checkpoints
---

# Implement Plan

You are tasked with implementing changes based on a plan. Follow the plan's intent while adapting to what you find in the codebase. Work phase by phase with verification at each checkpoint.

## Context Management Protocol

> This skill follows the Advanced Context Management methodology.
> Target: Stay within 40-60% context window utilization.
> Input: Read `plan.md` from a prior planning phase.
> Strategy: Work in phases. After completing a complex phase, consider using `/clear`
> and re-reading `plan.md` to reset context before the next phase.
> Output: Working code changes with all tests passing.

## Getting Started

When given a plan path:

1. Read the plan completely
2. Check for any existing progress (checkmarks `- [x]`)
3. Read all files mentioned in the plan
4. Create a todo list to track your progress
5. Start implementing

If no plan path is provided:

```
Ready to implement. Please provide:
- Path to your plan.md file
- Or describe what needs to be built (I'll work without a formal plan)
```

## Implementation Process

### Execute Phase by Phase

For each phase in the plan:

1. **Read relevant files** — Understand the current state before changing anything
2. **Make changes** — Follow the plan's specifications precisely
3. **Run verification** — Execute the success criteria checks from the plan
4. **Fix issues** — Resolve any test failures, lint errors, or type errors
5. **Update progress** — Check off completed items in the plan file

### Verification Checkpoints

After completing each phase, report:

```
Phase [N] Complete: [Phase Name]

Automated verification:
- [pass/fail] Tests: [command and result]
- [pass/fail] Lint: [command and result]
- [pass/fail] Build: [command and result]

Changes made:
- `path/to/file.ext` — [What changed]
- `path/to/other.ext` — [What changed]

Manual verification needed:
- [ ] [Step from the plan]
- [ ] [Step from the plan]

Ready to proceed to Phase [N+1]?
```

Wait for user confirmation before proceeding to the next phase, unless the user has instructed you to execute multiple phases consecutively.

### Handling Mismatches

When reality doesn't match the plan:

```
Issue in Phase [N]:

Expected: [What the plan says]
Found: [What actually exists in the code]
Why this matters: [How this affects the implementation]

Suggested approach: [How to adapt]
Shall I proceed with this approach?
```

**Do NOT silently deviate from the plan.** Always communicate when you need to adapt.

### Context Management During Implementation

For large, multi-phase implementations:

- Complete one phase fully before starting the next
- After a complex phase, suggest using `/clear` to reset context
- After clearing, re-read `plan.md` to reload the roadmap efficiently
- This keeps you in the "smart zone" (40-60% context utilization)
- Each phase re-read costs ~200 lines — far cheaper than accumulated context noise

### Commit Strategy

After each phase is verified:

- Stage and commit the changes for that phase
- Use clear, descriptive commit messages referencing the phase
- This creates clean rollback points aligned with the plan

## Resuming Work

If the plan has existing checkmarks (`- [x]`):

- Trust that completed work is done
- Pick up from the first unchecked item
- Only verify previous work if something seems off or tests are failing

## Key Principles

- **Follow the plan** — It was designed carefully. Deviate only with clear communication
- **Verify continuously** — Run tests after every meaningful change
- **Stay focused** — Implement what's specified, don't add unrequested features
- **Keep context fresh** — Use `/clear` between complex phases
- **Communicate clearly** — Report progress, issues, and decisions at each checkpoint
- **Commit incrementally** — One commit per phase for clean history and easy rollback
