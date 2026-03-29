# Advanced Context Management

Context-engineered commands and skills for Claude Code and AI coding agents. Structured workflows that respect the fundamental constraints of LLM attention mechanisms.

```
    ╔══════════════════════════════════════════════════════════════╗
    ║          ADVANCED CONTEXT MANAGEMENT TOOLKIT                ║
    ║                                                              ║
    ║   Research  ──>  Plan  ──>  Implement  ──>  Validate        ║
    ║                                                              ║
    ║   Context-efficient workflows for AI coding agents           ║
    ╚══════════════════════════════════════════════════════════════╝
```

## Why Context Management Matters

At the heart of every large language model is the **self-attention mechanism**. For a context window of length `n`, attention has:

- **Time complexity: O(n^2)** — every token attends to every other token
- **Space complexity: O(n^2)** — the attention matrix stores n x n scores

```
  THE ATTENTION BOTTLENECK
  ════════════════════════

  Context Length (n)    Attention Operations (n^2)
  ──────────────────    ──────────────────────────
       1,000                    1,000,000
       10,000                 100,000,000
      100,000              10,000,000,000
      200,000              40,000,000,000

  ┌─────────────────────────────────────────────────┐
  │                                                   │
  │  Operations                                       │
  │  ▲                                                │
  │  │                                    ╱           │
  │  │                                  ╱             │
  │  │                                ╱               │
  │  │                             ╱                  │
  │  │                          ╱                     │
  │  │                       ╱                        │
  │  │                   ╱                            │
  │  │               ╱                                │
  │  │          ╱╱                                    │
  │  │     ╱╱                                         │
  │  │ ╱╱                                             │
  │  └────────────────────────────────────▶           │
  │                               Context Length      │
  │                                                   │
  │   Attention grows QUADRATICALLY with context.     │
  │   Doubling context = 4x the compute cost.         │
  └─────────────────────────────────────────────────┘
```

This means **what you put in the context window matters enormously**. Every irrelevant token:
- Wastes compute on attention calculations that produce noise
- Dilutes the signal-to-noise ratio for the model's reasoning
- Competes with relevant information for attention weight
- Increases latency and cost proportional to n^2

**Context engineering** is the discipline of ensuring only task-relevant information occupies the context window.

## How This Toolkit Works

```
  THE PIPELINE
  ════════════

  ┌──────────┐     ┌──────────┐     ┌───────────┐     ┌──────────┐
  │          │     │          │     │           │     │          │
  │ RESEARCH │────▶│   PLAN   │────▶│ IMPLEMENT │────▶│ VALIDATE │
  │          │     │          │     │           │     │          │
  └──────────┘     └──────────┘     └───────────┘     └──────────┘
       │                │                 │                 │
       ▼                ▼                 ▼                 ▼
  docs/research/   docs/plans/     [code changes]   docs/validations/

  Each stage produces COMPRESSED ARTIFACTS that the next
  stage consumes — not raw exploration, but distilled context.
```

### The Context Efficiency Model

The key insight: **exploration is expensive, but its output is cheap**.

```
  CONTEXT USAGE PER PHASE
  ════════════════════════

  ┌─ Research ──────────────────────────────────────────────┐
  │                                                          │
  │  Main Agent          Sub-Agent 1      Sub-Agent 2        │
  │  ┌─────────┐        ┌─────────┐      ┌─────────┐       │
  │  │ Question │───────▶│ Explore │      │ Explore │       │
  │  │         │        │ Area A  │      │ Area B  │       │
  │  │         │        │         │      │         │       │
  │  │         │◀─ ─ ─ ─│ Summary │      │ Summary │       │
  │  │         │◀─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─│         │       │
  │  │ Synth-  │        └─────────┘      └─────────┘       │
  │  │  esize  │         (discarded)      (discarded)       │
  │  │         │                                             │
  │  │ Report  │  Only the SUMMARIES enter main context.    │
  │  └─────────┘  Sub-agent contexts are DISCARDED.         │
  │                                                          │
  └──────────────────────────────────────────────────────────┘

  Result: A 50-file exploration compresses to a 1-page report.
  The main context never held 50 files — just the findings.
```

### Phase Details

```
  ┌─────────────────────────────────────────────────────────┐
  │ 1. RESEARCH (/research)                                  │
  │                                                          │
  │    Input:  A question about the codebase                 │
  │    Process:                                               │
  │      - Parallel sub-agents explore different areas       │
  │      - Architecture mapped via Mermaid diagrams          │
  │      - Data flows traced end-to-end                      │
  │    Output: Structured report with diagrams + file refs   │
  │                                                          │
  │    Context cost: LOW (sub-agents do the heavy lifting)   │
  └─────────────────────────────────────────────────────────┘
                            │
                            ▼
  ┌─────────────────────────────────────────────────────────┐
  │ 2. PLAN (/plan)                                          │
  │                                                          │
  │    Input:  Task description + research findings          │
  │    Process:                                               │
  │      - Analyze affected areas and dependencies           │
  │      - Present 2-3 design options with trade-offs        │
  │      - Collaborate on approach before detailing          │
  │    Output: Phased plan with success criteria             │
  │                                                          │
  │    Context cost: MEDIUM (reads research, writes plan)    │
  └─────────────────────────────────────────────────────────┘
                            │
                            ▼
  ┌─────────────────────────────────────────────────────────┐
  │ 3. IMPLEMENT (/implement)                                │
  │                                                          │
  │    Input:  Approved plan document                        │
  │    Process:                                               │
  │      - Execute phase by phase                            │
  │      - Verify after each phase                           │
  │      - Pause for manual checks                           │
  │    Output: Code changes + updated plan checkboxes        │
  │                                                          │
  │    Context cost: VARIES (plan is the compressed guide)   │
  └─────────────────────────────────────────────────────────┘
                            │
                            ▼
  ┌─────────────────────────────────────────────────────────┐
  │ 4. VALIDATE (/validate)                                  │
  │                                                          │
  │    Input:  Plan + git diff of changes                    │
  │    Process:                                               │
  │      - Parallel verification of structure, tests, integ  │
  │      - Run all automated success criteria                │
  │      - Generate validation report                        │
  │    Output: Pass/fail report with findings                │
  │                                                          │
  │    Context cost: LOW (parallel sub-agents verify)        │
  └─────────────────────────────────────────────────────────┘
```

## Installation

Copy the `.claude/` directory into your project:

```bash
# Clone this repo
git clone https://github.com/your-org/advanced-context-management.git

# Copy commands and skills into your project
cp -r advanced-context-management/.claude/ /path/to/your/project/.claude/
```

Or cherry-pick individual commands:

```bash
# Just the research command
cp advanced-context-management/.claude/commands/research.md /path/to/your/project/.claude/commands/
```

## Usage

### As Slash Commands

```bash
# In Claude Code, use as slash commands:
/research "How does the authentication system work?"
/plan "Add rate limiting to the API layer"
/implement docs/plans/2025-01-15-rate-limiting.md
/validate docs/plans/2025-01-15-rate-limiting.md
```

### As Skills

Skills trigger automatically based on context. When Claude Code detects you're asking about codebase architecture, it can invoke the research skill. When you're discussing implementation of a plan, it can invoke the implement skill.

## Project Structure

```
advanced-context-management/
├── .claude/
│   ├── commands/           # Slash commands (user-invoked)
│   │   ├── research.md     # /research — codebase exploration + diagrams
│   │   ├── plan.md         # /plan — phased implementation planning
│   │   ├── implement.md    # /implement — plan execution with verification
│   │   └── validate.md     # /validate — implementation verification
│   └── skills/             # Auto-triggered skill equivalents
│       ├── research.md
│       ├── plan.md
│       ├── implement.md
│       └── validate.md
├── docs/                   # Generated artifacts directory
│   ├── research/           # Research reports
│   ├── plans/              # Implementation plans
│   └── validations/        # Validation reports
├── CLAUDE.md               # Project instructions for Claude Code
└── README.md               # This file
```

## The Attention Mechanism — A Deeper Look

For those interested in *why* this matters at a fundamental level:

```
  SELF-ATTENTION: EVERY TOKEN TALKS TO EVERY TOKEN
  ═════════════════════════════════════════════════

  Given input tokens: [The] [cat] [sat] [on] [the] [mat]

  The attention matrix computes ALL pairwise relationships:

            The   cat   sat    on   the   mat
    The   [ 0.1   0.3   0.1   0.0  0.4   0.1 ]
    cat   [ 0.1   0.2   0.3   0.1  0.0   0.3 ]
    sat   [ 0.0   0.2   0.1   0.3  0.1   0.3 ]
    on    [ 0.1   0.0   0.2   0.1  0.3   0.3 ]
    the   [ 0.3   0.1   0.1   0.2  0.1   0.2 ]
    mat   [ 0.0   0.3   0.2   0.2  0.1   0.2 ]

  For n=6 tokens: 36 attention scores computed (6^2)
  For n=200,000 tokens: 40,000,000,000 scores (200k^2)

  Each score = "How much should token_i attend to token_j?"

  IRRELEVANT TOKENS DON'T JUST WASTE SPACE — THEY ACTIVELY
  COMPETE FOR ATTENTION WEIGHT WITH RELEVANT TOKENS.
```

```
  WHY CONTEXT ENGINEERING > BIGGER CONTEXT WINDOWS
  ═════════════════════════════════════════════════

  Scenario: Debugging a function that calls 3 other functions.

  ┌─ Naive approach ─────────────────────────────────┐
  │                                                    │
  │  Load ENTIRE codebase into context (50k tokens)   │
  │                                                    │
  │  Attention cost: 50,000^2 = 2.5 BILLION ops       │
  │  Signal-to-noise: ~0.1% (50 relevant lines /      │
  │                          50,000 total lines)       │
  │  Result: Slow, expensive, model gets confused      │
  └────────────────────────────────────────────────────┘

  ┌─ Context-engineered approach ────────────────────┐
  │                                                    │
  │  Load: target function + 3 callees + types (2k)   │
  │                                                    │
  │  Attention cost: 2,000^2 = 4 MILLION ops           │
  │  Signal-to-noise: ~80% (mostly relevant code)      │
  │  Result: Fast, cheap, model reasons clearly        │
  │                                                    │
  │  625x fewer attention operations                   │
  │  800x better signal-to-noise ratio                 │
  └────────────────────────────────────────────────────┘
```

## Design Principles

1. **Minimize main context usage** — Heavy exploration happens in sub-agents whose contexts are discarded after returning summaries
2. **Structured artifacts as context bridges** — Each phase produces a document that compresses findings for the next phase
3. **Parallel over sequential** — Independent investigations run concurrently to reduce wall-clock time
4. **Verify at every boundary** — Each phase has explicit success criteria; don't proceed on assumptions
5. **Human-in-the-loop at decision points** — Plans require approval; manual verification gates exist between implementation phases

## Contributing

This is an open-source toolkit. Contributions welcome:

1. Fork the repository
2. Create a feature branch
3. Use the toolkit itself to plan and implement your changes (`/research`, `/plan`, `/implement`, `/validate`)
4. Submit a PR with your validation report

## License

MIT
