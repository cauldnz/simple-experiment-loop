# Simple Experiment Loop ⚡️

A high-velocity, zero-admin Copilot Skill for fast, feedback-driven inner-loop development.

Where enterprise frameworks focus on strict schemas and auditable tracking, `simple-experiment-loop` is designed purely for **inner-loop velocity**. 
No manifests. No viewers. Just code, test, and refactor until the terminal goes green.

## 🔀 Two Modes of Use

- **Search Mode:** You are stuck on a failing test or build error, and you need the agent to hill-climb until it finds a solution.
- **Verification Mode:** You think you know the exact fix, but want to enforce rigour. The loop forces a measurable baseline before touching code, and proves the fix works rather than just asserting it.

## 🚀 How it works

The skill instructs your agent to run a strict Red/Green/Refactor loop:
1. **Baseline:** Run the feedback command to see the failure.
2. **Mutate:** Edit the code to fix the error.
3. **Measure:** Run the feedback command again. 
4. **Evaluate:** If green, stop. If red, loop again using the new terminal output.

## 🛠️ Showcase Examples

We have provided a fleet of examples to demonstrate situations where an LLM will typically fail on the first try, proving the value of the autonomous feedback loop.

### 🌟 Featured: The Messy CSV Parser (Edge-Case TDD)
* `examples/01-messy-parser/`
* **Goal:** `pytest test_parser.py`
* **The Trap:** The agent will usually write a naive `line.split(',')`. The test suite will fail on edge cases like commas inside quotes. The agent must read the specific failed assertion, realize its regex is flawed, and iterate to use the `csv` module.

### ⏱️ The Performance Benchmark
* `examples/02-performance/`
* **Goal:** `pytest test_matcher.py`
* **The Trap:** The naive `O(N^2)` loop is too slow and fails the 50ms budget assertion. The agent must loop until it realizes it needs an `O(1)` hash set approach.

### 🧹 The Strict Typings Janitor
* `examples/03-strict-types/`
* **Goal:** `npm test` (`tsc --noEmit`)
* **The Trap:** No agent catches 100% of nested generic type errors in one shot. It fixes the obvious ones, runs the compiler, finds hidden `any` types deeper in the file, and loops until the compiler is silent.

### 🔌 Flaky Async / Race Conditions
* `examples/04-flaky-async/`
* **Goal:** `npm test`
* **The Trap:** The agent's first attempt usually misses exponential backoff or fails to await properly. The test output throws an `UnhandledPromiseRejection`, forcing the agent to adapt.

## 📥 Installation

This skill supports dual-installation for both **GitHub Copilot CLI** and **Claude Code**.

### Windows (PowerShell)
```powershell
.\scripts\install.ps1
```

### Mac / Linux (Bash)
```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

The installer automatically copies the `SKILL.md` into both `~/.copilot/skills/` and `~/.claude/skills/` so it is instantly available to whichever agent you are running in your terminal.
