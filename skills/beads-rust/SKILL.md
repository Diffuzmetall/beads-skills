---
name: beads-rust
metadata:
  version: "1.0.0"
description: "Operate a repository's Beads Rust (br) issue tracker and triage its dependency graph with Beads Viewer (bv). USE WHEN asked to find ready or blocked Beads, triage with bv, create/claim/close br issues, sync Beads JSONL, or turn an approved plan into br tasks. Также: триаж через биви, граф Beads в bv, вести биды через br, план в биды на br. NOT FOR bd/Dolt, GitHub Issues, tracker migration, formulas, or launching agent teams."
---

# Beads Rust

Use `br` for task state and `bv` for recommendations. This skill does not select a tracker, authorize a write, or assign work.

Read the target repository's instructions and tracker configuration first. Follow its configured backend, scope, paths, flags and identity. For `br`, verify the location with `br where`; if the backend or store is unclear, stop before writes. Do not select `br` because it happens to be installed. If you have only an exported snapshot, label it as such and do not claim live readiness.

For inspection or draft-only work, follow the repository's documented read-only access. On supported `br` versions, use `--no-auto-import --no-auto-flush` on reads (for example `br show "$id" --json --no-auto-import --no-auto-flush`) unless the project's read-only interface already handles this. If those flags or a verified read-only interface are unavailable, or freshness errors prevent confirmation, report that limitation; do not sync, force, or silently retry without the safeguards. Read-only here means no task or tracker-state changes, not a guarantee of zero filesystem activity.

## Workflow Routing

| Intent | Open and follow |
| --- | --- |
| What should I work on? What is blocked? Which tasks can run in parallel? | [Triage](Workflows/Triage.md) |
| Create, update, claim, close or sync existing tasks | [Work Items](Workflows/WorkItems.md) |
| Turn an approved plan into a dependency graph, or review an existing graph against it | [Plan to Beads](Workflows/PlanToBeads.md) |

## Gotchas

- Use `bv --robot-triage`, not bare `bv`, for agent triage. Recommendations can be stale and never authorize a claim. Verify with `br show` and `br ready`.
- `br update <id> --claim --json` is not interchangeable with setting `in_progress`. If claim fails, re-read; do not override the assignee or force the status.
- `br dep add CHILD PREREQUISITE` means CHILD waits for PREREQUISITE; a parent relationship is not a blocking dependency.
- A request to inspect or draft does not permit task writes, tracker initialization, sync, or Git operations.
