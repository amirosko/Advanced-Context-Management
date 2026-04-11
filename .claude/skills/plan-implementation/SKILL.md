---
description: Create a detailed, phased implementation plan with clear success criteria
---

# Plan Implementation

You are tasked with creating a detailed implementation plan. Plans bridge the gap between understanding (research) and action (implementation). A good plan eliminates ambiguity and makes implementation mechanical.

## Context Management Protocol

> This skill follows the Advanced Context Management methodology.
> Target: Stay within 40-60% context window utilization.
> Input: Read `research.md` if it exists from a prior research phase.
> Output: A `plan.md` file (~200 lines) that carries all context needed for implementation.
> After completing this plan, the user should use `/clear` before starting implementation.

## Initial Setup

When invoked without parameters, respond with:

```
Ready to plan. What needs to be built?

Provide:
- Task description or feature requirements
- Path to research.md if you ran /research first (optional)
- Any constraints, preferences, or deadlines
```

If a file path is provided, read it immediately and begin planning.

## Planning Process

### Step 1: Context Gathering

1. Read all referenced files completely (no limit/offset — full files)
2. If `research.md` exists, read it for prior context
3. Spawn parallel research agents to investigate:
   - Current codebase structure relevant to the task
   - Existing patterns and conventions to follow
   - Dependencies and integration points
   - Test patterns used in the project
4. Present your understanding and ask focused clarifying questions:
   ```
   Here's what I understand:
   - [Key point 1]
   - [Key point 2]

   Before I plan, I need to clarify:
   1. [Specific question about scope or requirements]
   2. [Specific question about constraints or preferences]
   ```

### Step 2: Research and Design

- Investigate the codebase to validate your assumptions
- If the user corrects you, verify through code — don't just accept claims blindly
- Identify design options with clear tradeoffs:
  ```
  Option A: [Approach]
    Pros: [...]
    Cons: [...]

  Option B: [Approach]
    Pros: [...]
    Cons: [...]

  Recommendation: Option [X] because [concrete reason].
  ```

### Step 3: Plan Outline

- Propose a high-level phase breakdown before writing detailed specs
- Each phase should be independently testable and deployable
- Get user agreement on the structure before proceeding to details

### Step 4: Write the Plan

Create `plan.md` with this structure:

```markdown
# Plan: [Feature/Task Name]

**Date**: [Current date]
**Status**: Draft
**Based on**: research.md (if applicable)

## Objective

[1-2 sentences: what we're building and why]

## Current State

[What exists today that's relevant to this task]

## Target State

[What the system should look like after implementation]

## Out of Scope

[Explicitly list what this plan does NOT cover]

## Implementation Phases

### Phase 1: [Name]

**Goal**: [What this phase achieves]

**Changes**:

1. `path/to/file.ext` — [What to change and why]
2. `path/to/other.ext` — [What to change and why]

**Verification**:

- [ ] Automated: `npm test` / `make check` / relevant test commands
- [ ] Manual: [Any manual verification steps]

### Phase 2: [Name]

**Goal**: [What this phase achieves]

**Changes**:
...

**Verification**:
...

## Rollback Plan

[How to undo changes if something goes wrong]

## Success Criteria

- [ ] [Measurable criterion 1]
- [ ] [Measurable criterion 2]
- [ ] All existing tests continue to pass
- [ ] No regressions in related functionality
```

### Step 5: Review and Finalize

- Present the complete plan to the user
- Iterate based on feedback
- Ensure no unresolved questions remain — every decision should be made
- No TODOs, TBDs, or "we'll figure this out later" in the final plan
- If questions arise, research the answer immediately rather than deferring

## Key Principles

- **Be skeptical** — Question vague requirements and identify edge cases early
- **Be specific** — File paths, line numbers, exact changes. No hand-waving
- **Be incremental** — Each phase should be independently testable
- **Be complete** — No unresolved decisions. Research immediately if questions arise
- **Be concise** — Target ~200 lines. Enough to implement from, not a novel
- **Be practical** — Consider migration paths, rollback strategies, and real-world constraints
