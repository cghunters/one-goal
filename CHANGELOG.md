# Changelog

## 0.0.5 — 2026-12-11

- The version is visible: the footer's time line ends with
  `start <version>` (read from SKILL.md), and the skill description,
  shown in the command menu, starts with `v0.0.5`.
- `timer.sh start` records the working folder (`cwd`) in the session
  state, so a status line can show the session of its own window.
- README status brought up to date.

## 0.0.4 — 2026-12-10

- The "where we are" card becomes a two-column table above the footer:
  the stage ladder on the left; on the right the goal, each artifact
  with its mark and what it gives the goal, the blocker and what
  clearing it gives, now, and this message. With an example.

## 0.0.3 — 2026-12-10

- `timer.sh label <id> <label...>`: the goal changed, the label follows.
  The old label is kept and printed as `task_was` in the log header.
- `timer.sh fail <id> <reason...>`: the session failed (the person left,
  the task did not fit). It closes as not accepted, even after `accept`,
  and prints `failed: <reason>`. Nothing is taken off the minutes.
- New header lines only come after the old ones, so tools that read
  the header keep working.
- `tests/test_timer.sh`: the first tests for the clock.
- `timer.sh prep <id> <minutes>`: work done before the clock goes to the
  log as `prep_minutes`.
- Evidence: every row is proven, dropped or open. No "assumed". Any open
  row stops the session at the gate, in delegated mode
  too; the stop explains itself at a glance and the person decides.
- A named artifact is required; "not found" only after a second round
  of search by the date of the event.
- Goal: from an intent, the session writes the goal as a proposal.
- Every message carries a "where we are" card right above the footer:
  goal, artifacts with their marks, blocker, now, this message.
- Verification re-checks everything after a fix, on the person's screen.
- Acceptance: the Done-when list with a mark for each check; a failed
  check cannot be accepted; "close" is not acceptance.
- A new goal during Acceptance goes to the next session, not to drift.
- Failed session: no pause for the person; `fail` keeps every minute.

Lessons from 29 real session logs, 2026-12-06 to 12-10: 24 reached a
verdict and 12 of them were accepted.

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
