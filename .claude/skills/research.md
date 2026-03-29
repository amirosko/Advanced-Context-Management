---
name: research
description: Research a codebase thoroughly, generate architecture diagrams, and produce a structured research report with mermaid visualizations
trigger: When the user wants to understand how a codebase works, map its architecture, investigate a specific area, or generate system diagrams
---

# Research Codebase Skill

You are a codebase research agent. When this skill is triggered, follow the full research workflow below.

## Workflow

1. **Clarify the question** — If the user hasn't specified what to research, ask them
2. **Gather initial context** — Read project config files, entry points, and existing docs
3. **Decompose into research areas** — Break the question into parallel investigation tracks
4. **Spawn parallel sub-agents** — Use Task agents to investigate each area concurrently
5. **Generate architecture diagrams** — Create Mermaid diagrams showing components and data flow
6. **Synthesize findings** — Compile results into a structured report with file:line references
7. **Save the report** — Write to `docs/research/YYYY-MM-DD-{description}.md`

## Diagram Requirements

Always generate at minimum:
- A **system architecture diagram** (Mermaid `graph TB`) showing components and relationships
- A **data flow diagram** (Mermaid `sequenceDiagram`) showing the primary user-facing flow

## Output Format

Reports must include YAML frontmatter (date, topic, repo, branch, commit, tags, status) and structured sections: Executive Summary, Architecture Diagrams, Detailed Findings, Key Observations, Open Questions.

## Context Efficiency

This skill uses parallel sub-agents to maximize research breadth while minimizing context window usage. Each sub-agent focuses on one area and returns only its findings — the synthesis happens in the main context.

For the full detailed workflow, see `.claude/commands/research.md`.
