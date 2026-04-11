# Advanced Context Management

**Four skills for Claude Code that keep your AI in the "smart zone" — backed by how attention mechanisms actually work.**

```
    ╔══════════════════════════════════════════════════════════════╗
    ║          ADVANCED CONTEXT MANAGEMENT TOOLKIT                ║
    ║                                                              ║
    ║   Research  ──>  Plan  ──>  Implement  ──>  Validate        ║
    ║                                                              ║
    ║   Context-efficient workflows for AI coding agents           ║
    ╚══════════════════════════════════════════════════════════════╝
```

<p align="center">
  <img src="docs/images/context-management-overview.png" alt="Why Context Management Matters: The Attention Mechanism" width="800">
</p>

---

## The Problem

LLMs use **attention mechanisms** to process your context window. More context does not mean better results:

```
Performance
    |
100%|===-------__
 80%|             --__
 60%|                 --__
 40%|                     --___
 20%|                          ---___
    |____________________________________
    0%       40%      60%     80%    100%
              Context Utilization

         |--SMART--|---DUMB ZONE---|
```

- **Performance peaks at 40-60% utilization** — beyond that, the model struggles to attend to what matters
- **"Lost in the Middle" effect** — [Stanford research](https://arxiv.org/abs/2307.03172) found up to **30% accuracy drop** for information buried in the middle of long contexts
- **The juggling analogy** — A juggler with 3 balls is precise. Hand them 20 and everything drops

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

> Think of the context window like working memory. You can hold ~7 things in mind effectively. Ask someone to track 50 requirements, 30 files, and 200 functions simultaneously — quality plummets.

---

## The Solution: Four-Phase Workflow

Instead of dumping everything into one massive context, work in **focused phases** with **intentional compaction** between each:

```mermaid
flowchart LR
    R["1. RESEARCH\n───────────\nMap the codebase\nOutput: research.md\n~200 lines"]
    P["2. PLAN\n───────────\nDesign the solution\nOutput: plan.md\n~200 lines"]
    I["3. IMPLEMENT\n───────────\nBuild phase by phase\nOutput: code changes"]
    V["4. VALIDATE\n───────────\nVerify everything\nOutput: verified PR"]

    R -->|"/clear"| P -->|"/clear"| I -->|"/clear"| V
```

Each phase produces a **~200-line document** that carries forward only what matters. Instead of re-reading 2,000+ lines of code, the next phase reads a 200-line spec — **10-100x more leverage** from your context window.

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

---

## Quick Start

### Install all 4 skills

```bash
curl -fsSL https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main/install.sh | bash
```

### Install specific skills only

```bash
# Pick what you need
curl -fsSL https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main/install.sh | bash -s -- research plan
```

### Available skills

| Skill        | Command       | What It Does                                                  |
| ------------ | ------------- | ------------------------------------------------------------- |
| **Research** | `/research`   | Explores and maps your codebase with architecture diagrams    |
| **Plan**     | `/plan`       | Creates phased implementation plans with success criteria     |
| **Implement**| `/implement`  | Executes plans phase-by-phase with verification checkpoints   |
| **Validate** | `/validate`   | Runs all tests, checks plan compliance, generates report      |

Skills are installed to `.claude/skills/` in your project:

```
.claude/skills/
├── research-codebase/SKILL.md
├── plan-implementation/SKILL.md
├── implement-plan/SKILL.md
└── validate-implementation/SKILL.md
```

---

## Usage with Claude Code

### 1. Install the skills

```bash
curl -fsSL https://raw.githubusercontent.com/amirosko/Advanced-Context-Management/main/install.sh | bash
```

### 2. Run the four-phase workflow

```bash
# Phase 1: Understand what you're working with
> /research
# Produces research.md with architecture diagram

> /clear                    # Reset context — start fresh

# Phase 2: Design the solution
> /plan
# Reads research.md, produces plan.md

> /clear                    # Reset context — start fresh

# Phase 3: Build it
> /implement
# Reads plan.md, executes phase by phase

> /clear                    # Reset context — start fresh

# Phase 4: Verify everything
> /validate
# Checks all tests, reviews changes, produces report
```

### 3. Key practices

| Practice | Why |
|----------|-----|
| **Use `/clear` between phases** | This is the core technique. Fresh context = peak performance |
| **Read the spec, not the code** | Each phase outputs ~200 lines. Next phase reads that, not thousands of lines of source |
| **One phase at a time** | Don't try to do everything in one giant conversation |
| **Checkpoint to files** | Externalize memory by writing findings to disk, not keeping them in context |

---

## The Science: Why Context Size Affects Performance

Modern LLMs use **transformer attention** — a mechanism where every token computes relationships with every other token:

```mermaid
graph TD
    subgraph "Attention Mechanism"
        Q["Query (Q)"] --> AS["Attention Scores\nQ x K = Scores"]
        K["Key (K)"] --> AS
        AS --> OUT["Output\nScores x V = Result"]
        V["Value (V)"] --> OUT
    end

    subgraph "Cost: O(n²)"
        T1["1K tokens\n~1M comparisons"]
        T2["10K tokens\n~100M comparisons"]
        T3["100K tokens\n~10B comparisons"]
    end
```

As context grows:

1. **Attention dilution** — Each token's attention is spread thinner across more tokens
2. **Positional bias** — Models attend more strongly to the beginning and end, with weaker attention in the middle
3. **Interference** — Irrelevant context actively interferes with retrieving relevant information

**The result:** a model given exactly the right information outperforms one given "everything just in case."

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

### The "Lost in the Middle" Effect

[Liu et al. (2023)](https://arxiv.org/abs/2307.03172) demonstrated that when relevant information is placed in the middle of a long context, models showed **up to 30% accuracy drop** compared to when information was at the beginning or end. This held true across multiple model families.

### The High-Leverage Review Model

```
Stage              Lines to Review    Impact of 1 Mistake
─────────────────  ─────────────────  ──────────────────────
Research doc       ~200 lines         → 1000s of bad code lines
Implementation     ~200 lines         → 100s of bad code lines
plan
Final code         ~2000 lines        → 1 bad code line
(traditional)
```

**Review specs, not code. 10-100x more leverage.**

For a comprehensive deep dive into the methodology, see the **[Deep Dive: Advanced Context Management for Engineers](docs/deep-dive.md)**.

---

## How It All Fits Together

```mermaid
graph TD
    subgraph "Phase 1: Research"
        R1[Explore codebase] --> R2[Spawn parallel agents]
        R2 --> R3[Generate architecture diagram]
        R3 --> R4["Write research.md\n(~200 lines)"]
    end

    subgraph "Phase 2: Plan"
        P1[Read research.md] --> P2[Investigate and design]
        P2 --> P3[Define phases and criteria]
        P3 --> P4["Write plan.md\n(~200 lines)"]
    end

    subgraph "Phase 3: Implement"
        I1[Read plan.md] --> I2[Execute phase N]
        I2 --> I3[Verify and checkpoint]
        I3 -->|more phases| I2
        I3 -->|done| I4[All code changes complete]
    end

    subgraph "Phase 4: Validate"
        V1[Read plan.md] --> V2[Run all tests]
        V2 --> V3[Check plan compliance]
        V3 --> V4[Generate validation report]
    end

    R4 -->|"/clear"| P1
    P4 -->|"/clear"| I1
    I4 -->|"/clear"| V1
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

---

## Key Takeaways

| Practice | Why |
|----------|-----|
| Target 40-60% context utilization | Performance degrades beyond this threshold |
| Fresh context for each phase | Don't carry noise forward between phases |
| Review specs (200 lines) not code (2000 lines) | 10-100x more leverage from human review |
| Give Claude verification tools | Tests, linting, and build checks enable 2-3x quality boost |
| Use `/clear` between unrelated tasks | Avoid context pollution from mixed concerns |
| Checkpoint progress to files | Externalize memory for long-running tasks |

---

## Contributing

Contributions welcome! Feel free to:

- Improve the skill definitions in `.claude/skills/`
- Add examples and case studies
- Share your own context management strategies

---

## License

[MIT](LICENSE)

---

<p align="center">
  <i>Built for software engineers who use AI tools to ship faster — without sacrificing quality.</i>
</p>
