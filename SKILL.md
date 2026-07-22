---
name: simple-experiment-loop
description: Use when the user wants to fix a failing test, resolve build errors, reduce bundle size, optimize a function, or run a TDD loop. Drives a fast, deterministic inner loop using local terminal commands.
---

# Simple Experiment Loop

A zero-admin skill for driving a **tight** inner loop. Use this for deterministic developer tasks where success is defined entirely by a terminal command. 

If your success signal is subjective (e.g. aesthetic choices, generative art), convert it to objective gates first. A stochastic judge can go green by luck, oscillate forever, and invites reward-hacking where the loop optimizes for the judge's idiosyncrasies.

## Designing your Feedback Command

The loop is only as good as the command. 
- **Multi-sample, not single-sample:** Judging one artifact chases noise; use fixed hold-out cases.
- **Named faults, not a scalar:** `seed[0] primary_pct=3 (want 6..24)` maps onto a parameter; "7/10" is unactionable.
- **Report every violation, not just the first:** Seeing all faults at once reveals collateral damage from your last mutation, and stops the loop from fixing them one slow round at a time.
- **Gates you cannot tune to pass.**

## 1. Baseline

Before changing any code, establish the **red** state.

1. Identify the **Target** (the specific file or files to be modified) and the **Feedback Command** (the terminal command that evaluates success, e.g., `npm test`, `pytest`, `cargo build`). Ask the user if these are not obvious; when running unattended, stop and report ambiguity rather than guessing. Freeze the Target before baseline. If no Feedback Command exists yet, **author it before establishing the baseline.** Writing the gate is setup, not part of the loop — but you must not modify production code during this setup phase.
2. For each threshold, state its **provenance** — where the bound comes from in the domain, not from where the current output happens to sit. For pre-existing gates, give your best understanding and flag any bound you cannot justify. Skip this when the command has no authored thresholds.
3. Run the Feedback Command. It must return non-zero when red and zero when green; failure-looking text with exit code 0 is not a valid gate, and a missing tool or dependency is not a valid red baseline. If the baseline is already green, report that you cannot reproduce the problem instead of mutating code.

*Completion criterion:* You have captured and retained the terminal output showing the baseline failure, error count, or performance metric.

## 2. The Inner Loop

Execute the following **tight** loop without stopping to ask the user, until the command goes **green** or you hit the iteration cap.

**INTEGRITY RULE:** The gate is the command and every file it reads — tests, configs, fixtures, and snapshots. Keep all of it read-only during a loop. Adding a **new, stricter** gate is legitimate between loops, but requires establishing a new baseline; **loosening** an existing one to reach green is not. Never special-case the Target to bypass the gate (e.g., detecting test environments or hardcoding expected outputs). If you believe the gate is wrong, stop and tell the user.

1. **Mutate:** Edit the Target to resolve at least the specific errors identified in the previous run. Do not edit files outside the Target. If the correct fix genuinely requires editing outside the Target, stop and say so rather than silently widening scope.
2. **Measure:** Run the Feedback Command (use a timeout if necessary to prevent infinite hangs).
3. **Evaluate:** 
   - If the output is **green** (zero errors, tests pass, metric achieved), you are done.
   - If the output remains **red**, return to Mutate and use the new error output for the next attempt. Every non-zero run after a mutation consumes an iteration, including build and compile failures.

*Completion criterion:* The Feedback Command succeeds (**green**), OR you have completed the iteration cap (default: 5 failed iterations, unless the user specified a different cap, time limit, or cost limit).

## 3. Completion

When the loop terminates:
- If **green**, present the baseline $\rightarrow$ final delta of the key metric and a brief summary of the successful changes. Green means the encoded gates pass — not that the artifact is correct. Before declaring done, inspect the actual output and probe at least one input the gate does not cover. If this reveals a new fault, report it, refine the gate between loops in the gate's own files, and establish a new baseline.
- If capped at the iteration limit, present the most recent error output. Leave the Target in its last-measured state. Explicitly ask the user for a new hypothesis, permission to continue, or if they want you to revert the Target to baseline.

*Completion criterion:* The user is informed of the final state and the terminal is idle.
