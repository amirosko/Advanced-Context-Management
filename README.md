# Advanced Context Management

**Four skills for Claude Code that keep your AI in the "smart zone" — backed by how attention mechanisms actually work.**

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
