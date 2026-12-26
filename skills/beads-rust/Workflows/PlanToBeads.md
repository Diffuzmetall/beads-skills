# Approved plan → br dependency graph

**Done:** each issue is independently understandable and verifiable, only real blockers are edges, and the graph matches the approved plan. A request to draft yields a proposed graph in the response; create issues only when the user has authorized writing the approved plan to this tracker.

### Draft or review

Prefer small deliverable slices that a different person can pick up. Keep the outcome, scope, relevant links, and observable acceptance check on each issue. Identify existing issues to reuse instead of duplicating them. Follow the [shared read-only rules](../SKILL.md) while drafting or reviewing. Show the real prerequisites and initial ready set; parallelize only where the work is actually independent. An epic groups scope but does not substitute for blocker edges. If sign-off is required before an implementation closes, do not make verification wait for that closure; link checks to a distinct candidate-ready milestone or use the project's explicit gating mechanism.

### Record and verify (only when authorized)

Use [Work Items](WorkItems.md) to create the missing issues and capture their returned IDs. Use `br dep add "$child" "$prerequisite" --json` for each real blocking relationship: for “record an audit event after the producer exists,” the audit task is the child and the producer task is its prerequisite. Read back important edges with `br dep list "$child" --json`. Verify `br dep cycles --json` and `br ready --json` against the plan. Use [Triage](Triage.md) for a viewer cross-check if the snapshot is current. Do not auto-claim, auto-dispatch, or repeat polish a fixed number of times.

Return the task IDs, key prerequisites and initial ready work; note any unresolved assumptions or writes that did not complete. For draft-only work, use provisional names, not invented tracker IDs.
