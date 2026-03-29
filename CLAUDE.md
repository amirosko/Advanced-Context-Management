# Advanced Context Management

A collection of context-engineered commands and skills for Claude Code and other AI coding agents.

## Project Structure

```
.claude/
  commands/     # Slash commands (/research, /plan, /implement, /validate)
  skills/       # Auto-triggered skill equivalents
docs/
  research/     # Research reports (generated)
  plans/        # Implementation plans (generated)
  validations/  # Validation reports (generated)
```

## Workflow

The four commands form a pipeline: **Research -> Plan -> Implement -> Validate**

Each command is designed to be context-efficient — using parallel sub-agents to do heavy exploration outside the main context window, and structured documents to pass compressed context between phases.

## Conventions

- Research reports go in `docs/research/YYYY-MM-DD-{description}.md`
- Plans go in `docs/plans/YYYY-MM-DD-{description}.md`
- Validation reports go in `docs/validations/YYYY-MM-DD-{description}.md`
- All reports use YAML frontmatter for metadata
- Mermaid diagrams are required in research reports
