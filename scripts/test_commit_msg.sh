#!/usr/bin/env bash
# Tests .githooks/commit-msg with good and bad messages.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
check() { # want message
    printf '%s\n' "$2" > /tmp/msg.$$
    if .githooks/commit-msg /tmp/msg.$$ 2>/dev/null; then got=ok; else got=refused; fi
    if [[ "$got" != "$1" ]]; then echo "FAIL want $1 got $got: $2"; fail=1; fi
}
check ok "feat(api): add POST /api/v1/links"
check ok "fix(web): find aliases typed with capital letters"
check ok "docs(adr): ADR-0003 codes from a shuffled counter"
check ok "feat(store)!: links table keyed by code"
check ok "chore: initial project setup"
check ok 'Revert "feat(api): add POST /api/v1/links"'
check refused "WIP: clean up the store layer"
check refused "added stuff"
check refused "feat: "
check refused "Feat(api): capital type"
check refused "feat(API): capital scope"
check refused "feat(api) missing colon"
check refused "feat(api): $(printf 'x%.0s' {1..70})"
rm -f /tmp/msg.$$
[[ $fail == 0 ]] && echo "commit-msg: all 13 cases pass"
exit $fail