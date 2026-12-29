#!/usr/bin/env bash
# Creates or updates snip's GitHub labels from .github/labels.yml.
# Usage: scripts/labels.sh              (needs gh, logged in, inside the repo)
#           scripts/labels.sh --dry-run (only prints the gh commands)
set -euo pipefail
cd "$(dirname "$0")/.."
dry=false
[[ "${1:-}" == "--dry-run" ]] && dry=true
# Each label line looks like: - {name: "…", color: "…", description: "…"}
grep -E '^- \{name:' .github/labels.yml | while IFS= read -r line; do
    name=$(sed -E 's/.*name: "([^"]+)".*/\1/' <<<"$line")
    color=$(sed -E 's/.*color: "([^"]+)".*/\1/' <<<"$line")
    desc=$(sed -E 's/.*description: "([^"]+)".*/\1/' <<<"$line")
    cmd=(gh label create "$name" --color "$color" --description "$desc" --force)
    if $dry; then printf '%q ' "${cmd[@]}"; echo; else "${cmd[@]}"; fi
done