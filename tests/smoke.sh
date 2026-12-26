#!/usr/bin/env bash
set -euo pipefail
for cmd in br bv git jq; do command -v "$cmd" >/dev/null || { echo "Missing: $cmd" >&2; exit 1; }; done
# Resolve PATH before changing HOME; wrappers that need an existing HOME are not supported.
root=$(mktemp -d)
trap 'rm -rf -- "$root"' EXIT
mkdir "$root/home" "$root/repo"
env -i PATH="$PATH" HOME="$root/home" LC_ALL=C bash -s -- "$root/repo" <<'TEST'
set -euo pipefail
cd "$1"
git init --quiet
br init --prefix demo --json >/dev/null
br where --json | jq -e 'type == "object"' >/dev/null
printf 'Implement a producer.\n\nPreserve the expected interface.\n' > producer.md
first=$(br create 'Implement producer' --type task --priority 2 --description-file producer.md --acceptance-criteria 'Producer emits an event' --json | jq -er .id)
second=$(br create 'Record event' --type task --priority 2 -d 'Persist a produced event' --json | jq -er .id)
br dep add "$second" "$first" --json >/dev/null
br dep list "$second" --json | jq -e --arg id "$first" '[.. | strings] | index($id) != null' >/dev/null
br dep cycles --json | jq -e '. == [] or .cycles == []' >/dev/null
br ready --json --no-auto-import --no-auto-flush | jq -e --arg a "$first" --arg b "$second" 'map(.id) | index($a) != null and index($b) == null' >/dev/null
br sync --status --json | jq -e 'type == "object"' >/dev/null
br sync --flush-only >/dev/null
for mode in triage plan insights; do
  bv "--robot-$mode" | jq -e 'type == "object"' >/dev/null
done
bv --robot-triage | jq -e --arg id "$first" '[.. | strings] | index($id) != null' >/dev/null
br update "$first" --actor smoke-owner --claim --json >/dev/null
br show "$first" --json --no-auto-import --no-auto-flush | jq -e '.[0] | .status == "in_progress" and .assignee == "smoke-owner"' >/dev/null
if br update "$first" --actor smoke-rival --claim --json >/dev/null 2>&1; then
  echo 'Unexpected claim by second actor' >&2; exit 1
fi
br close "$first" --actor smoke-owner --reason 'Fixture acceptance check passed' --json >/dev/null
br ready --json | jq -e --arg id "$second" 'map(.id) | index($id) != null' >/dev/null
br sync --flush-only >/dev/null
jq -se --arg id "$first" 'any(.[]; .id == $id and .status == "closed")' .beads/issues.jsonl >/dev/null
br --version
bv --version
printf '%s\n' 'PASS: dependency direction, ready list, bv JSON, exclusive claim, close, export'
TEST
