# Work items with br

**Done:** a requested task change is visible in the configured live store and reported with its ID; an inspection request leaves state unchanged. Use project-required flags in addition to the examples. Apply the [shared read-only rules](../SKILL.md) to inspection, including any deduplication queries.

| Intent | Command |
| --- | --- |
| Inspect the live issue or locate existing work before creating | `br show "$id" --json` / `br list --json` |
| Create a task with durable detail and an observable check | `br create "$title" --type task --priority 2 --description-file "$spec" --acceptance-criteria "$check" --json` |
| Update a task field | `br update "$id" --description-file "$spec" --json` |
| Claim an eligible, authorized issue as the configured actor | `br update "$id" --claim --json` |
| Close after the acceptance checks pass | `br close "$id" --reason "$evidence" --json` |

Before a claim, check live scope, readiness, dependencies, and owner using `br ready` and `br show`; a viewer recommendation or a request for suggestions is not authority. If a concurrent claim wins, leave it alone. For closure record actual evidence or a durable reference in the reason, not just “done”; if a required check fails or has not run, report that rather than closing. Read back the live issue after writes. If a multi-step write partly succeeds, report the IDs and what remains; do not blindly repeat creation.

## JSONL and Git

- `br sync --status --json` inspects sync status. Some versions/configurations already auto-flush or auto-import; do not assume they are disabled.
- Where project policy permits it, `br sync --flush-only` exports DB → JSONL and `br sync --import-only` imports trusted JSONL → DB. An import is a write, not a way to inspect. On a freshness conflict or unexpected divergence, stop and show the conflict; do not force, rebuild or switch stores.
- `br sync` does not stage, commit, pull or push Git changes. Review the intended export before any separately authorized Git operation. Never stage all of `.beads/` blindly.
