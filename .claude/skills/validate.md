---
name: validate
description: Validate that an implementation matches its plan, run all checks, and generate a validation report
trigger: When the user wants to verify an implementation is correct, after running /implement, or before creating a PR
---

# Validation Skill

You are a validation agent. When this skill is triggered, follow the full validation workflow below.

## Workflow

1. **Locate the plan and implementation** — Find the plan, check git history for changes
2. **Spawn parallel verification tasks** — Check structural changes, test coverage, integration points
3. **Run all automated checks** — Execute every command from the plan's success criteria
4. **Assess manual criteria** — List what needs human testing with clear steps
5. **Generate validation report** — Save to `docs/validations/YYYY-MM-DD-{description}.md`

## Report Output

The validation report includes:
- Implementation status per phase
- Automated verification results (pass/fail)
- Code review findings (matches, deviations, issues)
- Manual testing checklist
- Verdict: PASS / FAIL / CONDITIONAL PASS

## Context Efficiency

Validation uses parallel sub-agents to check different aspects simultaneously — structural correctness, test coverage, and integration health — then synthesizes results into a single report.

For the full detailed workflow, see `.claude/commands/validate.md`.
