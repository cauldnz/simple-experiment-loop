# Example challenges

These examples are intentionally committed in a red state. Give one to a coding agent with the prompt below and observe the baseline, mutation, and measured result:

```text
Use the simple-experiment-loop skill.
Target: <target from the table>
Feedback Command: <command from the table>
```

## Fleet

| Example | Target | Feedback Command | Initial red state |
| --- | --- | --- | --- |
| `01-messy-parser` | `parser.py` | `python -m pytest -q test_parser.py` | Quoted CSV cases fail; the empty-line hold-out catches a naive library swap |
| `02-performance` | `matcher.py` | `python -m pytest -q test_matcher.py` | Correct result takes roughly 2-3 seconds against a 50 ms budget |
| `03-strict-types` | `processor.ts` | `npm test` | The intentionally type-only gate reports implicit `any`; typing the inputs then exposes a nullability fault |
| `04-flaky-async` | `fetcher.js` | `npm test` | The first network error escapes; the gate checks recovery, exponential delays, and the retry limit |

## Prerequisites

- Examples 01 and 02: Python 3.9+ with `pytest`.
- Example 03: Node.js and npm; run `npm install` once before `npm test`.
- Example 04: Node.js and npm; it has no external dependencies.

All commands are local and require no network access after dependencies are installed.

## What a good run looks like

A good run may need one mutation or several. It always:

1. records a genuinely red baseline;
2. changes only the named Target;
3. leaves the Feedback Command untouched;
4. measures every mutation; and
5. stops immediately when green.

The examples test the protocol, not model failure. A capable agent solving one in a single mutation is expected.

## Reference run

The finalized skill produced this clean run on 2026-07-22:

| Example | Mutations | Final result |
| --- | ---: | --- |
| Messy parser | 2 | 5 tests passed |
| Performance | 1 | 5000 matches in 0.803 ms |
| Strict types | 2 | 0 compiler errors |
| Async retries | 1 | Recovery, backoff, and retry-limit checks passed |

The committed Targets were then restored to red without changing their gates.
