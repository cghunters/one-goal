# LOCAL.md — your house rules

Copy this file to `~/.claude/start/LOCAL.md` and edit it. The skill
reads it at the start of every session. Where it disagrees with
`SKILL.md`, this file wins. Delete what you do not need.

## Language and tone
- Answer in: English.
- Go-word for a gate: "next".
- Drift call: "YOU ARE DRIFTING."

## Clock
- Default limit when I give no number: 45.
- Time zone for logs goes in `~/.claude/start/config` as `tz=Europe/Berlin`.
- My own stage names go in `~/.claude/start/stages.txt`, eight lines.

## Money
- Currency and default limit: 0.
- Ask before any paid call, with the price.

## Limits
- Attempts before stopping and rolling back: 3.

## Verification
- Who or what verifies in stage 7: a fresh subagent, read-only.
- Rules every subagent brief must carry: (your own).

## Files
- Session logs go to: `~/.claude/start/sessions/`.
- Things for me to look at go to: (a folder).

## Never
- (systems, folders or accounts the session must not touch)
