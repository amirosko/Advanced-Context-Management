# Claude Code: Advanced Context Management for Capital One Engineers

**A practical guide to getting real results from AI-assisted coding in enterprise codebases**

---

## The Problem: Why AI Coding Tools Disappoint

You've probably heard (or experienced) these complaints about AI coding tools:

- **"Too much slop."** The code works, sort of, but it's messy, inconsistent, and creates technical debt.
- **"Tech debt factory."** Every feature shipped with AI assistance requires twice the cleanup later.
- **"Doesn't work in big repos."** Great for greenfield projects, useless in your 200k-line monolith.
- **"Doesn't work for complex systems."** AI trips over architectural constraints, service boundaries, and domain logic.

A Stanford study of 100,000+ developers confirmed what many suspected: **AI tools often lead to significant rework and make developers less productive in large, established codebases**. The common response is resignation—"maybe someday when models are smarter."

That day is already here. The problem isn't the model. **It's how we're using it.**

---

## The Root Cause: Attention Is a Finite Resource

To understand why AI coding tools struggle with complex codebases, we need to understand how transformer models actually work.

### How Attention Works (The Technical Version)

At the heart of every LLM is the **self-attention mechanism**. When Claude processes your request, it doesn't just read tokens sequentially—it computes relationships between every token and every other token in the context window.

```
┌─────────────────────────────────────────────────────────────┐
│                    ATTENTION MECHANISM                       │
│                                                              │
│   For each token, compute attention scores with ALL others   │
│                                                              │
│   Query (Q) × Key (K) = Attention Scores                    │
│   Attention Scores × Value (V) = Output                     │
│                                                              │
│   Computational Cost: O(n²) where n = sequence length       │
│   Memory Cost: O(n²)                                        │
│                                                              │
│   100 tokens  → ~10,000 comparisons                         │
│   10,000 tokens → ~100,000,000 comparisons                  │
│   100,000 tokens → ~10,000,000,000 comparisons              │
└─────────────────────────────────────────────────────────────┘
```

This quadratic scaling means that **doubling your context length quadruples the computational work**. More importantly, it dilutes the model's ability to focus on what matters.

### The "Lost in the Middle" Problem

Research from Stanford (Liu et al., 2024) revealed a critical flaw: LLMs exhibit a **U-shaped performance curve** when processing long contexts.

```
Performance
    │
100%├──●                                           ●──
    │    ╲                                       ╱
 80%├      ╲                                   ╱
    │        ╲                               ╱
 60%├          ╲                           ╱
    │            ╲─────────────────────╱
 40%├              "Lost in the Middle"
    │
 20%├
    │
    └────────────────────────────────────────────────
        Start         Middle              End
                 Position in Context
```

**Key findings:**
- Performance is highest when relevant information appears at the **beginning or end** of the context
- Performance can degrade by **30%+ when critical information is in the middle**
- This happens even in models explicitly designed for long-context processing
- The effect worsens as context length increases

### The Juggling Analogy

Think of the attention mechanism like a juggler trying to keep multiple balls in the air:

```
┌────────────────────────────────────────────────────────────┐
│                                                            │
│    CONTEXT WINDOW = BALLS TO JUGGLE                       │
│                                                            │
│    Few balls (clean context):        Many balls (full context):
│                                                            │
│         ○   ○                           ○ ○ ○ ○ ○
│           ○                           ○ ○ ○ ○ ○ ○
│         🤹                            ○ ○ ○ ○ ○
│                                           🤹‍♂️💦
│    Easy to track each one            Dropping things,
│    High precision                    making mistakes
│                                                            │
│    ← 20-40% context usage →         ← 80%+ context usage →
│         "SMART ZONE"                    "DUMB ZONE"        │
└────────────────────────────────────────────────────────────┘
```

Every file Claude reads, every command output, every back-and-forth message—they're all balls being added to the juggling act. **The more context you accumulate, the more likely Claude is to "drop" important information.**

---

## The Solution: Frequent Intentional Compaction (FIC)

The fix isn't waiting for smarter models. It's **engineering your context** to keep Claude in the "smart zone."

Dex Horthy, founder of HumanLayer, developed a methodology called **Frequent Intentional Compaction (FIC)** that has been used to:
- Handle 300k+ line Rust codebases
- Ship a week's worth of work in a day
- Maintain code quality that passes expert review

### The Core Principle

> **LLM Output Quality = f(Context Quality)**

Since LLMs are stateless functions, the context window is the **only lever** you have to affect output quality. Every token matters.

```
┌─────────────────────────────────────────────────────────────┐
│                CONTEXT QUALITY FRAMEWORK                     │
│                                                              │
│   Priority  │ Factor       │ Impact of Getting Wrong         │
│   ─────────┼──────────────┼────────────────────────────────│
│   ⭐⭐⭐⭐    │ Correctness  │ False assumptions → cascading   │
│            │              │ errors across entire codebase   │
│   ─────────┼──────────────┼────────────────────────────────│
│   ⭐⭐⭐     │ Completeness │ Missing info → incomplete       │
│            │              │ solutions, edge cases missed    │
│   ─────────┼──────────────┼────────────────────────────────│
│   ⭐⭐      │ Size         │ Context bloat → signal drowns   │
│            │              │ in noise, "lost in middle"      │
│   ─────────┼──────────────┼────────────────────────────────│
│   ⭐       │ Trajectory   │ Wrong direction → unproductive  │
│            │              │ exploration, wasted tokens      │
└─────────────────────────────────────────────────────────────┘
```

### Target: 40-60% Context Utilization

The "dumb zone" typically kicks in around 40% context utilization. Beyond that, diminishing returns set in rapidly.

```
Performance
    │
100%├●━━━━━━━━━━●
    │            ╲
 80%├             ╲
    │              ╲
 60%├               ╲━━━━━━━
    │                      ╲
 40%├                       ╲━━━━━
    │
    └───────────────────────────────────
       0%    40%    60%    80%   100%
             Context Utilization
         
         ◀─SMART─▶◀──DUMB──▶
```

**The goal: Never let your context exceed 40-60% utilization.**

---

## The Four-Phase Workflow

Based on Dex Horthy's research and Boris Cherny's (creator of Claude Code) best practices, here's the workflow that gets results:

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│   ┌──────────┐    ┌──────────┐    ┌──────────────┐    ┌──────────┐
│   │ RESEARCH │───▶│ PLANNING │───▶│IMPLEMENTATION│───▶│VALIDATION│
│   └──────────┘    └──────────┘    └──────────────┘    └──────────┘
│       │               │                  │                 │
│       ▼               ▼                  ▼                 ▼
│   research.md     plan.md           code changes      verified PR
│   (~200 lines)   (~200 lines)                              
│                                                             │
│   ◀─────── Fresh Context Window Per Phase ───────▶        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Phase 1: Research

**Goal:** Understand the codebase and problem space. Produce a `research.md` document.

**What happens:**
- Claude explores the codebase structure
- Identifies relevant files, functions, and data flows
- Documents architectural constraints and patterns
- Maps dependencies and relationships

**Output:** A ~200-line markdown document that captures the "truth" about the codebase relevant to your task.

**Why it works:** Instead of Claude carrying thousands of lines of file contents in context, you get a compressed, accurate summary. The research phase might consume 60-80% of the context window, but the output document only uses ~15-20% of a fresh window.

```bash
# Example research prompt
"Research how authentication works in this codebase. Document:
1. The main auth flow files and their responsibilities
2. How tokens are validated
3. Where session management happens
4. Any relevant middleware or interceptors
Write findings to research.md"
```

### Phase 2: Planning

**Goal:** Create an explicit implementation plan before writing any code.

**What happens:**
- Review the research document
- Outline exact implementation steps
- Specify files to modify, functions to add/change
- Define verification/testing approach for each phase

**Output:** A ~200-line `plan.md` with phase-by-phase breakdown.

**Why it works:** A bad plan leads to hundreds or thousands of lines of bad code. By reviewing the plan, you catch errors when they have **10-100x more impact**.

```bash
# Example planning prompt
"Based on research.md, create an implementation plan for adding 
rate limiting to the auth endpoints. Include:
1. Exact files to modify
2. New files to create
3. Testing approach for each phase
4. Rollback considerations
Write to plan.md"
```

### Phase 3: Implementation

**Goal:** Execute the plan, keeping context lean.

**Key techniques:**
- **Start fresh:** Load only `plan.md` into a new context window
- **Work in phases:** Complete one phase, verify, then compact progress
- **Checkpoint frequently:** Update `progress.md` after each significant step

```bash
# Example implementation prompt
"Read plan.md and implement Phase 1. 
After completing, update plan.md to mark Phase 1 complete 
and note any deviations or learnings."
```

**For long implementations:** Use the "Document & Clear" pattern:
1. Have Claude write progress to a file
2. Clear the context with `/clear`
3. Start fresh with just the progress file

### Phase 4: Validation

**Goal:** Verify the implementation works correctly.

**Boris Cherny's key insight:**
> "Probably the most important thing to get great results out of Claude Code: give Claude a way to verify its work. If Claude has that feedback loop, it will 2-3x the quality of the final result."

**Verification methods:**
- Run test suites
- Execute type checking and linting
- Use browser automation for UI testing
- Compare against expected outputs

```bash
# Example validation prompt
"Run the test suite for the auth module. 
If any tests fail, diagnose and fix the issues.
Then run the full integration test suite."
```

---

## The High-Leverage Review Model

Traditional code review happens at the end, when errors are most expensive to fix. FIC positions human review at **high-leverage points**:

```
┌─────────────────────────────────────────────────────────────┐
│              ERROR AMPLIFICATION MODEL                       │
│                                                              │
│   Stage           │ Lines to Review │ Impact of Mistake     │
│   ────────────────┼─────────────────┼──────────────────────│
│   Research Doc    │ ~200 lines      │ 1 bad line → 1000s   │
│                   │                 │ of bad code lines    │
│   ────────────────┼─────────────────┼──────────────────────│
│   Implementation  │ ~200 lines      │ 1 bad line → 100s    │
│   Plan            │                 │ of bad code lines    │
│   ────────────────┼─────────────────┼──────────────────────│
│   Final Code      │ ~2000 lines     │ 1 bad line → 1       │
│   (traditional)   │                 │ bad code line        │
│                                                              │
│   ⚡ Review specs, not code. 10-100x more leverage. ⚡      │
└─────────────────────────────────────────────────────────────┘
```

**Review the research document:** Are the assumptions correct? Did Claude understand the architecture?

**Review the plan:** Does the approach make sense? Are there edge cases missing?

**Then let Claude execute.** The code review becomes a formality—you've already caught the important errors.

---

## Practical Setup: Claude Code Configuration

### 1. Create Your CLAUDE.md

`CLAUDE.md` is a special file that Claude reads at the start of every conversation. Think of it as onboarding Claude to your codebase.

```bash
# Run in your project root to generate a starter
/init
```

**What to include:**
- Project structure overview (especially for monorepos)
- Common commands (build, test, lint)
- Architectural conventions and patterns
- Domain-specific terminology
- What NOT to do (common mistakes)

**What NOT to include:**
- Every possible command (keep it focused)
- Information Claude can easily infer from code
- Outdated documentation

```markdown
# Example CLAUDE.md structure

## Project Overview
Brief description of what this codebase does.

## Tech Stack
- Backend: Node.js with Express
- Database: PostgreSQL with Prisma ORM
- Frontend: React with TypeScript

## Key Commands
```bash
npm run dev        # Start development server
npm run test       # Run test suite
npm run lint:fix   # Fix linting issues
```

## Architecture Notes
- All API routes go in /src/routes
- Business logic lives in /src/services
- Use the existing error handling pattern in /src/middleware/errors.ts

## Conventions
- Always use absolute imports from @/
- Prefer functional components with hooks
- Use Zod for API input validation
```

### 2. Use Plan Mode for Non-Trivial Tasks

Boris Cherny's workflow: **Start in Plan Mode (Shift+Tab twice), iterate until the plan is solid, then switch to auto-accept.**

```
┌─────────────────────────────────────────────────────────────┐
│                    PLAN MODE WORKFLOW                        │
│                                                              │
│   1. Enter Plan Mode (Shift+Tab twice)                      │
│   2. Describe what you want to accomplish                   │
│   3. Review Claude's proposed plan                          │
│   4. Iterate: "Actually, use X approach instead of Y"       │
│   5. When satisfied, approve the plan                       │
│   6. Switch to auto-accept mode                             │
│   7. Claude executes (usually one-shots it)                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

### 3. Set Up Slash Commands

Create reusable prompts for common workflows:

```bash
# Create in .claude/commands/
mkdir -p .claude/commands
```

**Example: `/fix-issue` command**
```markdown
# .claude/commands/fix-issue.md

Analyze and fix GitHub issue: $ARGUMENTS

Steps:
1. Read the issue details with `gh issue view $ARGUMENTS`
2. Research relevant code areas
3. Create an implementation plan
4. Implement the fix
5. Run tests to verify
6. Create a PR with descriptive commit message
```

**Example: `/commit-push-pr` command** (Boris uses this dozens of times daily)
```markdown
# .claude/commands/commit-push-pr.md

Current git status:
```bash
git status
git diff --stat
```

Based on the changes:
1. Create a clear, conventional commit message
2. Commit the changes
3. Push to the current branch
4. Create a PR with a descriptive title and body
```

### 4. Use Subagents for Noisy Operations

Delegate operations that consume lots of context to subagents:

```markdown
# .claude/commands/code-simplifier.md
Review the recent changes and simplify where possible:
- Remove unnecessary complexity
- Consolidate duplicate logic
- Improve naming and readability
Do not change functionality.
```

```markdown
# .claude/commands/verify-app.md
Run full verification:
1. Execute test suite
2. Run type checking
3. Run linting
4. Test critical user flows
Report any failures with suggested fixes.
```

### 5. Configure Permissions

Instead of `--dangerously-skip-permissions`, use `/permissions` to pre-allow safe commands:

```json
// .claude/settings.json
{
  "permissions": {
    "allow": [
      "Bash(npm run *)",
      "Bash(git commit:*)",
      "Bash(git push:*)",
      "Edit"
    ]
  }
}
```

### 6. Set Up Auto-Formatting Hook

Catch the last 10% of formatting issues automatically:

```json
// .claude/settings.json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "npm run format || true"
          }
        ]
      }
    ]
  }
}
```

---

## Parallel Session Management

Boris Cherny runs 5+ Claude sessions in parallel. Here's how:

```
┌─────────────────────────────────────────────────────────────┐
│                  PARALLEL SESSION STRATEGY                   │
│                                                              │
│   Terminal (5 sessions):                                    │
│   ┌─────┬─────┬─────┬─────┬─────┐                          │
│   │  1  │  2  │  3  │  4  │  5  │  ← Numbered tabs         │
│   └─────┴─────┴─────┴─────┴─────┘                          │
│   Each in separate git checkout (not branches!)             │
│                                                              │
│   Browser (5-10 sessions):                                  │
│   claude.ai/code for longer-running tasks                   │
│   Use --teleport to move between local and web              │
│                                                              │
│   Mobile:                                                   │
│   Start sessions in morning, check in later                 │
│                                                              │
│   ⚡ System notifications tell you when Claude needs input   │
└─────────────────────────────────────────────────────────────┘
```

**Key insight:** Use separate git checkouts, not branches. This avoids merge conflicts when multiple sessions are working simultaneously.

---

## Common Anti-Patterns to Avoid

### ❌ The Kitchen Sink Session
**Problem:** Start with one task, ask something unrelated, go back to the first task. Context is polluted with irrelevant information.

**Fix:** `/clear` between unrelated tasks.

### ❌ The Correction Loop
**Problem:** Claude does something wrong, you correct it, still wrong, correct again. Context fills with failed approaches.

**Fix:** After two failed corrections, `/clear` and write a better initial prompt incorporating what you learned.

### ❌ The Over-Specified CLAUDE.md
**Problem:** Your CLAUDE.md is so long that Claude ignores half of it.

**Fix:** Ruthlessly prune. If Claude already does something correctly without the instruction, delete it.

### ❌ The Infinite Exploration
**Problem:** Ask Claude to "investigate" something without scope. It reads hundreds of files.

**Fix:** Scope investigations narrowly or use subagents.

### ❌ The Trust Gap
**Problem:** Claude produces plausible-looking code that doesn't handle edge cases.

**Fix:** Always provide verification (tests, scripts, screenshots). If you can't verify it, don't ship it.

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────────────────┐
│                 CLAUDE CODE QUICK REFERENCE                  │
├─────────────────────────────────────────────────────────────┤
│ KEYBOARD SHORTCUTS                                          │
│   Shift+Tab (2x)  → Plan Mode                              │
│   Escape          → Exit current mode                       │
│   #               → Add to CLAUDE.md                        │
├─────────────────────────────────────────────────────────────┤
│ ESSENTIAL COMMANDS                                          │
│   /init           → Generate starter CLAUDE.md              │
│   /clear          → Clear context (fresh start)             │
│   /permissions    → Manage allowed commands                 │
│   /compact        → Summarize and compress context          │
├─────────────────────────────────────────────────────────────┤
│ THE FOUR-PHASE WORKFLOW                                     │
│   1. RESEARCH  → Understand codebase → research.md          │
│   2. PLAN      → Define approach → plan.md                  │
│   3. IMPLEMENT → Execute with checkpoints                   │
│   4. VALIDATE  → Verify with tests/tools                    │
├─────────────────────────────────────────────────────────────┤
│ CONTEXT MANAGEMENT RULES                                    │
│   • Target 40-60% context utilization                       │
│   • Fresh context for each phase                            │
│   • Checkpoint progress to files                            │
│   • Use subagents for noisy operations                      │
├─────────────────────────────────────────────────────────────┤
│ BORIS CHERNY'S TOP TIPS                                     │
│   • Use Opus 4.5 with thinking for everything              │
│   • Plan Mode for every non-trivial task                   │
│   • Give Claude a way to verify its work (2-3x quality)    │
│   • CLAUDE.md: add learnings from every mistake            │
│   • Slash commands for repeated workflows                   │
└─────────────────────────────────────────────────────────────┘
```

---

## The Paradigm Shift

FIC represents a fundamental change in how we think about software development:

| Traditional Paradigm | FIC Paradigm |
|---------------------|--------------|
| Code is the source code | Specs/plans are the source code |
| Specifications are optional docs | Generated code is a build artifact |
| Human writes → human reviews → commit | Human defines → AI researches → human reviews research → AI plans → human reviews plan → AI implements → commit specs + code |

**Instead of reviewing 2,000 lines of code, you review 200 lines of specification and 200 lines of plan.**

This isn't about making AI do all the work. It's about **putting human judgment where it has the most impact**.

---

## Getting Started Checklist

- [ ] Install Claude Code (`npm install -g @anthropic/claude-code`)
- [ ] Run `/init` in your project to create CLAUDE.md
- [ ] Create `.claude/commands/` directory for slash commands
- [ ] Configure permissions in `.claude/settings.json`
- [ ] Set up iTerm2 system notifications (Mac) for parallel sessions
- [ ] Practice the Research → Plan → Implement → Validate workflow on a small task
- [ ] Add learnings to CLAUDE.md after each session

---

## Resources

- **HumanLayer's Advanced Context Engineering Guide:** https://github.com/humanlayer/advanced-context-engineering-for-coding-agents
- **Claude Code Documentation:** https://code.claude.com/docs
- **Anthropic's Best Practices:** https://www.anthropic.com/engineering/claude-code-best-practices
- **Boris Cherny's Original Thread:** https://x.com/bcherny/status/2007179832300581177

---

*Guide prepared for Capital One Tech teams. Based on research from HumanLayer, Anthropic, and Stanford University.*
