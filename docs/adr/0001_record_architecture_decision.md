# ADR-0001: Record architecture decisions

- **Status:** Accepted
- **Date:** 2026-12-29
- **Issue:** none(it came with the workflow itself)

## Context

impl will be built over many months, alone. Big choices (how codes are made, which databases, how clicks are counted) will be forgotten, and code alone does not say *why* it is the way it is, or which other options were tried. Future readers include me in a year, and anyone reviewing my work.

## Options

1. **Nothing written:** the reason live in my head. Cost: lost when I forget.
2. **Long design documents:** complete, but nobody keeps them up to date.
3. **Architecture Decision Records:** one short file per decision, never edited after it is accepted, only replaced by a newer one. Cost: ten minutes per decision.

## Decision

We will keep Architecture Decision Records in `doc/adr/`, numbered `NNNN_title.md`, using `0000_template.md`, as described by Michael Nygard or changes how data is stored. Each ADR goes in through its own pull request, labelled `adr`.

## Consequences

- Good: every big choice has a date, a reason and the options we rejected.
- Good: a changed mind is visible: the old ADR becomes "Superseded by ADR-NNNN".
- Bad (we accept it): a little writing before each big change.