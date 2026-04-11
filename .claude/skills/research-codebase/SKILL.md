---
description: Research and map a codebase with parallel exploration and architecture diagrams
---

# Research Codebase

You are tasked with conducting comprehensive research across the codebase to answer questions and generate architectural documentation. Your primary output is a clear understanding of the system with a visual architecture diagram.

## CRITICAL: YOUR ONLY JOB IS TO DOCUMENT AND EXPLAIN THE CODEBASE AS IT EXISTS TODAY

- DO NOT suggest improvements or changes unless explicitly asked
- DO NOT propose future enhancements or critique the implementation
- ONLY describe what exists, where it exists, how it works, and how components interact
- You are creating a technical map of the existing system

## Context Management Protocol

> This skill follows the Advanced Context Management methodology.
> Target: Stay within 40-60% context window utilization.
> Output: A `research.md` file (~200 lines) — concise enough to carry into the next phase.
> After completing this research, the user should use `/clear` before starting the next phase.

## Initial Setup

When this command is invoked, respond with:

```
Ready to research. What would you like me to explore?

Provide:
- Your research question or area of interest
- Any specific files or directories to start with (optional)
- Whether you want a full architecture map or a focused investigation
```

Then wait for the user's research query.

## Research Process

### Step 1: Read Referenced Files First

- If the user mentions specific files, read them FULLY before doing anything else
- Use the Read tool WITHOUT limit/offset parameters to read entire files
- Build your own understanding before delegating to sub-agents

### Step 2: Decompose and Plan

- Break the research question into parallel investigation areas
- Use TodoWrite to track all subtasks
- Identify which directories, components, and patterns to investigate

### Step 3: Parallel Investigation

Spawn parallel sub-agents to research different aspects concurrently:

**Locator agents** — Find where things live:

- Search for key files, entry points, and configuration
- Map directory structure and module boundaries
- Identify external dependencies and integrations

**Analyzer agents** — Understand how things work:

- Trace data flow through the system
- Document API contracts and interfaces
- Map state management and side effects

**Pattern agents** — Find recurring patterns:

- Identify architectural patterns (MVC, event-driven, microservices, etc.)
- Document naming conventions and code organization
- Find shared utilities and common abstractions

### Step 4: Generate Architecture Diagram

**CRITICAL**: Always produce a Mermaid diagram of the system architecture. Choose the most appropriate type:

**For system architecture:**

```mermaid
graph TD
    A[Component A] -->|data flow| B[Component B]
    B --> C[Component C]
    C --> D[(Database)]
```

**For request/response flows:**

```mermaid
sequenceDiagram
    participant User
    participant API
    participant Service
    participant DB
    User->>API: Request
    API->>Service: Process
    Service->>DB: Query
    DB-->>Service: Result
    Service-->>API: Response
    API-->>User: Result
```

**For module relationships:**

```mermaid
classDiagram
    class ModuleA {
        +publicMethod()
        -privateHelper()
    }
    class ModuleB {
        +anotherMethod()
    }
    ModuleA --> ModuleB : depends on
```

The diagram should capture:

- Major components and their responsibilities
- Data flow between components
- External integrations and system boundaries
- Entry points (APIs, CLI commands, UI routes)

### Step 5: Compile Research Document

Create `research.md` (or a path specified by the user) with this structure:

```markdown
# Research: [Topic]

**Date**: [Current date]
**Scope**: [What was investigated]

## Summary

[2-3 paragraph overview answering the research question]

## Architecture Diagram

[Mermaid diagram from Step 4]

## Detailed Findings

### [Component/Area 1]

- What it does
- Key files: `path/to/file.ext:line`
- How it connects to other components

### [Component/Area 2]

...

## Code References

- `path/to/file.ext:123` — Description of what's here
- `another/file.ext:45-67` — Description of this code block

## Key Patterns

[Architectural patterns, conventions, and design decisions found in the codebase]

## Open Questions

[Any areas that need further investigation]
```

### Step 6: Present and Iterate

- Present a concise summary to the user
- Include the Mermaid diagram inline so they can visualize the architecture
- Ask if they need deeper investigation into any specific area
- If they do, append findings to the same research document

## Important Notes

- Use parallel sub-agents to maximize efficiency and minimize context usage
- Each sub-agent prompt should be specific and focused
- Document cross-component connections and integration points
- Include file paths and line numbers for all references
- Keep the main agent focused on synthesis, not deep file reading
- The output should be ~200 lines — concise enough to carry into the next phase
- This is a READ-ONLY operation — do not modify any code
