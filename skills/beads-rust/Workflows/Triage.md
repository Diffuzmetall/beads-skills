# Triage with bv

**Done:** report useful candidates and blocker IDs, distinguish confirmed state from graph recommendations, and leave the tracker unchanged. No interactive TUI is needed for agent triage.

| Question | Command |
| --- | --- |
| Default: what is worth doing next and what is it blocking? | `bv --robot-triage` |
| What execution tracks does the current graph suggest? | `bv --robot-plan` |
| What graph problems are visible in this snapshot? | `bv --robot-insights` |
| Which issues really are ready in the selected br store? | `br ready --json` |
| What is the live status, owner and context of this candidate? | `br show "$id" --json` |
| Does the selected tracker have dependency cycles? | `br dep cycles --json` |

Run from the target checkout with its documented flags. Apply the [shared read-only rules](../SKILL.md) to all `br` reads; do not refresh a stale export by writing to the store. `bv` commonly reads `.beads/issues.jsonl`; check scope and freshness rather than assuming it sees SQLite changes. A different or stale view can change the ranking, and a missing task is not proof that it is absent from `br`. If `bv` is unavailable or the snapshot cannot be trusted, use the verified `br` ready list and task dependencies, and say that graph ranking was unavailable.

Report a short list: **ID · why it matters · confirmed readiness/blocker**. If the user also authorized taking a task, use [Work Items](WorkItems.md) only after confirming eligibility and ownership. Parallel tracks are suggestions, not file reservations or permission to launch agents.
