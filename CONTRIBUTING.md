# How work happens in impl

impl is built by one person, but in the open and the way a team would.

# The loop

1. **Issue** (for features, bugs and decisions): use a form , *New issue* on GitHub.
2. **Branch** from an up-to-date `main`: `type/NN-short-name`, e.g. `feat/12-custon-aliases`.
3. **Commits** in Conventional Commits style: `type(scope): summary`.
4. **Pullrequest** to `main`, using the template, with  `Closes #NN`.
5. **Read your own diff** on GitHub, then **squash and merge**. The PR title becomes the one commit on `main`, so it must follow the commit style too.
6. **Tag** a release when users get something new: `vMAJOR.MINOR.PATCH` (SemVer).

## What needs what

| Change | Issue | Branch + PR | ADR |
| --- | --- | --- | --- |
| New feature or behaviour change | yes | yes | if it is a big decision |
| Bug in released code | yes (bug form) | yes | no |
| Big decision (database, code format, dependency) | yes (decision form) | yes | **yes** |
| Docs, typos, CI, tooling | no | yes | no |
| `playground/` experiments | no | no: commit straight to `main` | no |

## Commit types

`feat` new ability · `fix` bug fix · `docs` documentation · `test` tests only · 
`refactor` same behaviour, better code · `perf` faster, measured ·
`build` build files, Dockerfile · `ci` GitHub Actions · `chore` anything else ·
add `!` after the type for a breaking change: `feat(api)!: …`.

Scopes are the areas of the code: `codes`, `store`, `cache`, `api`, `web`,
`analytics`, `ops`, `adr`, `playground`, `repo` (GitHub files).