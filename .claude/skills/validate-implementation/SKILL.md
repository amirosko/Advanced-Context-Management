---
description: Verify implementation against plan, run all tests, and prepare for review
---

# Validate Implementation

You are tasked with validating that an implementation is correct, complete, and ready for review. Run every available check, verify plan compliance, and produce a clear validation report.

## Context Management Protocol

> This skill follows the Advanced Context Management methodology.
> Target: Stay within 40-60% context window utilization.
> Input: Read `plan.md` to understand what should have been built.
> Output: A validation report confirming quality — or a list of issues to fix.
> This is the final phase. Produce a clean, verified result.

## Initial Setup

When invoked:

1. **Locate the plan** — use the provided path, or search for `plan.md`
2. **Read the plan completely**
3. **Gather implementation evidence**:
   ```bash
   git log --oneline -n 20
   git diff main...HEAD --stat
   ```

If no plan exists:

```
Ready to validate. Please provide:
- Path to your plan.md (recommended)
- Or I'll validate based on recent changes and available tests
```

## Validation Process

### Step 1: Run Automated Verification

Detect and run all available project checks:

```bash
# Look for test/lint/build commands in:
# - package.json scripts
# - Makefile targets
# - CI configuration (.github/workflows/, .gitlab-ci.yml)
# - pyproject.toml, Cargo.toml, go.mod, etc.
```

Run everything available — tests, linting, type checking, builds:

```
Automated Checks:
  [pass/fail] Tests: [command] — [result summary]
  [pass/fail] Lint: [command] — [result summary]
  [pass/fail] Build: [command] — [result summary]
  [pass/fail] Types: [command] — [result summary]
```

### Step 2: Plan Compliance

For each phase in the plan:

1. **Verify changes were made** — check the actual code, not just checkmarks
2. **Confirm success criteria are met** — run each verification step from the plan
3. **Note any deviations** — document where implementation differs from the plan and why

### Step 3: Code Quality Review

Spawn parallel sub-agents to check different aspects concurrently:

**Agent 1 — Change Review**:

- Review all changed files for correctness
- Check for common issues: error handling, edge cases, security
- Verify changes follow existing codebase patterns and conventions

**Agent 2 — Regression Check**:

- Look for unintended side effects in related code
- Verify unchanged features still work
- Check for accidentally modified or deleted files

**Agent 3 — Test Coverage**:

- Verify new code has appropriate test coverage
- Check that tests are meaningful (not just passing trivially)
- Identify critical untested paths

### Step 4: Generate Validation Report

```markdown
## Validation Report: [Feature/Task Name]

**Date**: [Current date]
**Plan**: plan.md
**Branch**: [Current branch]
**Commits**: [Number of commits]

### Status: PASS / PASS WITH NOTES / FAIL

### Automated Verification

| Check     | Status | Details           |
| --------- | ------ | ----------------- |
| Tests     | pass   | 142/142 passed    |
| Lint      | pass   | Clean             |
| Build     | pass   | Successful        |
| TypeCheck | warn   | 2 warnings        |

### Plan Compliance

| Phase              | Status   | Notes                   |
| ------------------ | -------- | ----------------------- |
| Phase 1: [Name]    | Complete |                         |
| Phase 2: [Name]    | Complete | Minor deviation: [note] |

### Changes Summary

- `path/to/file.ext` — [What changed]
- `path/to/other.ext` — [What changed]
- **Total**: [N] files changed, [+lines / -lines]

### Issues Found

1. [Issue and recommendation]
2. [Issue and recommendation]

### Manual Testing Required

- [ ] [Verification step 1]
- [ ] [Verification step 2]

### Ready for Review: Yes / No
```

### Step 5: Fix or Report

- **If issues are minor and fixable**: Fix them, re-run verification, update the report
- **If issues need discussion**: Present them clearly and wait for user guidance
- **If everything passes**: Confirm readiness and offer to create a commit or PR

## Key Principles

- **Be thorough** — Run every available check. Don't skip anything
- **Be honest** — Report issues clearly. Don't hide problems
- **Be constructive** — Suggest fixes alongside problems
- **Be efficient** — Use parallel agents for independent checks
- **Be conclusive** — End with a clear pass/fail determination and next steps
