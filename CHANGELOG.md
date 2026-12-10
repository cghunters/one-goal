# Changelog

## Unreleased (0.0.3 draft)

- `timer.sh label <id> <label...>`: the goal changed, the label follows.
  The old label is kept and printed as `task_was` in the log header.
- `timer.sh fail <id> <reason...>`: the session failed (the person left,
  the task did not fit). It closes as not accepted, even after `accept`,
  and prints `failed: <reason>`. Nothing is taken off the minutes.
- New header lines only come after the old ones, so tools that read
  the header keep working.
- `tests/test_timer.sh`: the first tests for the clock.

## 0.0.2 — 2026-12-06

Lessons from the first two real sessions. Both ran over the limit and
were not accepted, for one reason: the session planned from an old
note while the answer sat in a receipt in the mailbox.

- Artifacts now has an order: last time, what they already have,
  their means, then everything else. The outside world comes last.
- Evidence: every fact carries a date; a note is a claim, not a
  source; anything that moves and is older than a month is a
  hypothesis; check the exact item, not the catalogue.
- Strategy cannot start on unchecked facts. A way that worked last
  time is the first candidate. The pick is attacked before it
  is shown, and no step may need a tool the person does not have.
- New Clean-up step after Acceptance: update every record that held
  the old fact, keep the trace, remove the scaffolding. It has rules
  for a result that was not accepted and for a session out of time.
- Delegated mode: skipping a stop is not skipping a stage.
- `timer.sh`: a `:` in the label or in a drift note becomes ` - `,
  and a `;` in a drift note becomes `,`, so the usual cases no longer
  break the log header. Other YAML-special characters are still
  passed through as typed.
- Starting: clearer wording for a skill path that was not expanded.
- `LOCAL.example.md`: where traces live, what to update on clean-up.

## 0.0.1 — 2026-12-06

First public version.

- `start` skill: eight gated stages from Goal to Acceptance.
- `timer.sh`: human-minutes clock with pause for machine time, stage ladder, drift counter,
  `accept`, and a closed session that can no longer be changed.
- Delegated mode, drift call, session log header.
- `LOCAL.md` overlay for house rules.
