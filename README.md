# one-goal

**One goal. Eight gates. One timebox.** A skill for Claude Code that
runs a single working session from the goal to your acceptance, and
calls it out loud when the work drifts.

```
/start 30 get the nightly backup to tell me when it fails
```

## Why

An agent will build whatever you say next. So you say the next thing,
and the next, and two hours later there are four half-built ideas and
the one you came for is not done.

The spec-driven toolkits fix the plan. The session timers fix the
clock. Nothing I could find puts the two in one place with someone
watching the scope. This does.

## What a session looks like

Every message ends with the same footer. The numbers come from a
script, never from the model's sense of time.

```
✅ 1 Goal
✅ 2 Artifacts
✅ 3 Evidence
👉 4 Strategy
   5 Blockers
   6 Build
   7 Verification
   8 Acceptance
⏱ 12 / 30 min · 18 left · stage 4/8 · id s4821
```

| Stage | What happens | Gate |
|---|---|---|
| 1 Goal | One line, an outcome and not a step. **Done when**: 2–3 checks you can see yourself. | you |
| 2 Artifacts | What the work needs, where it is, minutes and money to get it. | you |
| 3 Evidence | Each artifact checked now: primary source, fresh, read in full. | you |
| 4 Strategy | 2–3 approaches, one pick. Steps, rollback, limits, what is out. | you |
| 5 Blockers | Everything that could stop the build, probed before the build. | you |
| 6 Build | The plan. New ideas go to the parking lot. | you |
| 7 Verification | An independent check runs every **Done when**. | you |
| 8 Acceptance | You check it yourself, with one action and a full address. | you |

A gate is a stop: the result is shown and the session waits for your
go. Say "you decide" and the stops after stages 2 to 6 are skipped.
The goal, anything paid or irreversible, and acceptance stay yours.

## What is different

- **Machine time does not count.** The timebox is your attention. A
  render or a test run pauses the clock.
- **Artifacts come with a price.** Minutes and money, before work
  starts.
- **Blockers have their own stage.** One cheap probe each, before the
  build, not at minute forty.
- **Drift gets called.** One loud line, the idea goes to the parking
  lot, the session goes on. Drifts are counted.
- **Sessions leave a record.** At the end the model writes a log with
  a fixed header (minutes, fit, stages passed, drifts), filled from
  the clock, so later you can count how you work instead of
  remembering it.

## Install

By hand. This is how the author runs it, and it gives you the short
`/start`:

```bash
git clone https://github.com/cghunters/one-goal
mkdir -p ~/.claude/skills
ln -s "$PWD/one-goal/skills/start" ~/.claude/skills/start
```

As a plugin (the command is then `/one-goal:start`; this path is not
tested in 0.0.1):

```bash
claude plugin marketplace add cghunters/one-goal
claude plugin install one-goal@one-goal
```

Open a new Claude Code session after either one.

Needs `sh` and the usual Unix tools. Run on macOS; written to work on
Linux; on Windows use WSL or Git Bash.

## Use

```
/start <goal>             45 minutes
/start 30 <goal>          30 minutes
```

The skill only runs when you call it. It never starts itself.

## Make it yours

Copy [`LOCAL.example.md`](skills/start/LOCAL.example.md) to
`~/.claude/start/LOCAL.md`. Language, go-word, who verifies, money
limits, where logs go, what must never be touched. It overrides the
skill.

Two optional files in `~/.claude/start/`:

- `stages.txt` — eight lines, your own stage names.
- `config` — `tz=Europe/Berlin`, the time zone for logs.

Set `ONE_GOAL_HOME` to keep all of this somewhere else.

The clock works on its own too:

```bash
sh skills/start/scripts/timer.sh start 30 backup alerts
sh skills/start/scripts/timer.sh now s4821
```

## Status

`0.0.1`. One person's tool, published early. There are no evals yet,
it has been run on Claude Code on macOS only, and the plugin install
is untested. Expect the wording to change as sessions teach it.

## Credits

This is other people's good ideas rebuilt into one structure.

- [obra/superpowers](https://github.com/obra/superpowers) — why before
  how, approaches laid out before the design, nothing built before
  approval.
- [mattpocock/skills](https://github.com/mattpocock/skills) — the
  grilling skill's split: finding facts is the agent's job, decisions
  are the user's.
- [github/spec-kit](https://github.com/github/spec-kit) — a hard cap of
  five clarifying questions.
- [gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done)
  — a discuss step that separates locked decisions from deferred
  ideas. The three labels here grew from that.
- [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) — restate
  the state in every message; and how to lay out a one-skill repo.
- A finish condition stated up front and checked at the end is the
  idea behind Claude Code's `/goal`.

## License

[MIT](LICENSE).
