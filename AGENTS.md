# Working on Simple Experiment Loop

## Simplicity is the product

This repository exists to provide one tight, zero-admin loop: establish red, mutate the Target, measure, and stop at green or the cap.

Prefer the smallest change that removes a demonstrated ambiguity or failure. Do not add manifests, schemas, orchestration layers, viewers, persistent state, telemetry, or mandatory reports. If a proposal needs those, it belongs in a different project.

## Invariants

- `SKILL.md` is the single source of truth.
- Its YAML frontmatter shape must remain compatible with the installer parsers.
- The Claude install keeps YAML frontmatter; the Copilot installer converts it to XML.
- Installed skill directories contain only `SKILL.md`; examples stay in the repository.
- Installers must refuse to overwrite an existing installation unless the user explicitly passes the force option.
- Examples start red, are deterministic, use one narrow Target and one local Feedback Command, and require no network access.
- Examples demonstrate measured proof. Do not claim that an agent must fail on its first mutation.

## Before merging

Run both installers into scratch home directories, confirm each installed header, and exercise every example from red to green. Leave committed examples in their original red state so another human or agent can try them.
