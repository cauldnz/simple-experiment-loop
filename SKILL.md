<skill>
  <name>simple-experiment-loop</name>
  <description>Use when the user wants to fix a failing test, resolve build errors, reduce bundle size, optimize a function, or run a TDD loop. Drives a fast, deterministic inner loop using local terminal commands.</description>
</skill>

# Simple Experiment Loop

A zero-admin skill for driving a **tight** inner loop. Use this for deterministic developer tasks where success is defined entirely by a terminal command. 

## 1. Baseline

Before changing any code, establish the **red** state.

1. Identify the **Target** (the file or files to be modified) and the **Feedback Command** (the terminal command that evaluates success, e.g., `npm test`, `pytest`, `cargo build`). Ask the user if these are not obvious.
2. Run the Feedback Command.

*Completion criterion:* You have captured the terminal output showing the baseline failure, error count, or performance metric.

## 2. The Inner Loop

Execute the following **tight** loop without stopping to ask the user, until the command goes **green** or you hit the iteration cap.

1. **Mutate:** Edit the Target to resolve the specific errors identified in the previous run. Do not edit files outside the Target.
2. **Measure:** Run the Feedback Command.
3. **Evaluate:** 
   - If the output is **green** (zero errors, tests pass, metric achieved), you are done.
   - If the output remains **red**, return to Mutate and use the new error output for the next attempt.

*Completion criterion:* The Feedback Command succeeds (**green**), OR you have completed 5 failed iterations.

## 3. Completion

When the loop terminates:
- If **green**, present a brief summary of the successful changes.
- If capped at 5 failures, present the most recent error output and explicitly ask the user for a new hypothesis or permission to continue.

*Completion criterion:* The user is informed of the final state and the terminal is idle.