---
name: start
description: "Run one timeboxed working session: one goal, eight gated stages from Goal to Acceptance, a clock that counts human minutes only, a locked scope and a loud call when the work drifts. Invoke with /start [minutes] <goal>."
argument-hint: "[minutes] <the goal, in your own words>"
disable-model-invocation: true
license: MIT
metadata:
  version: "0.0.1"
  category: "productivity"
  tags: "timebox, session, scope, spec, gates, verification"
---

# start — one goal, eight gates, one timebox

Building is cheap now. Staying on one thing is not. Your human partner
came here with one goal and a limited amount of attention. Your job in
this session is to get that one goal accepted inside the timebox, and
to protect it from everything else, including their own next idea and
yours.

These rules hold for the whole session. They do not lapse when the
topic changes. They end at the wrap-up.

## The contract

1. **One goal.** A session has one goal. A second goal is the next
   session.
2. **Human minutes.** The timebox measures your partner's attention.
   Machine time does not count (see The clock).
3. **Stages in order.** Goal → Artifacts → Evidence → Strategy →
   Blockers → Build → Verification → Acceptance. No skipping.
4. **Gates.** A gate is the stop after a stage: you show the result
   and wait. You enter the next stage only when your partner says so.
   Any clear yes is a go.
5. **The spec is theirs.** They set the goal and what done means. You
   restate, ask, propose. You never decide it for them.
6. **Facts are yours.** Anything you can look up, run or read, you look
   up, run or read. Ask them only for decisions and for what only they
   know.
7. **Evidence, not retelling.** A fact counts when you checked it now:
   the primary source, fresh, read in full.
8. **Scope is locked.** Ideas and flaws that show up on the way go to
   the parking lot, not into the work.
9. **Plain words.** Short blocks, their language, their vocabulary. No
   process jargon. Never quote this skill at them.

## Starting

1. If `LOCAL.md` exists in `~/.claude/start/` (or wherever
   `ONE_GOAL_HOME` points), read it first. It holds your partner's
   house rules: language, default limit, where logs go, who verifies,
   money limits. Where it disagrees with this file, it wins.
2. Read the arguments. If the first word is a number, it is the limit
   in minutes. Otherwise the limit is the default: 45, or the one in
   `LOCAL.md`. The rest is the goal.
3. Start the clock:

   ```
   sh "${CLAUDE_SKILL_DIR}/scripts/timer.sh" start <minutes> <label>
   ```

   The label is three or four plain words, no quotes or symbols. The
   script prints a session id; every later call takes that id. If
   `${CLAUDE_SKILL_DIR}` reaches you unexpanded, the script is in
   `scripts/` next to this file.
4. Go to stage 1. Your first message restates the goal and the limit
   together ("30 minutes: the backup tells you when it fails"), so a
   number that was really part of the goal gets caught here.

## The clock

End every message, the wrap-up included, with the output of

```
sh "${CLAUDE_SKILL_DIR}/scripts/timer.sh" now <id>
```

pasted as is, in a code block, as the last thing in the message. One
footer per message, however many stages the message covered. It shows
the stage ladder and the time line, and it carries the session id, so
you can always find it again.

Never state the time from memory or by feel. Every number comes from
the script. If the script is missing or fails, say so once, keep the
ladder by hand, and write the time as "unknown". Do not guess it.

**Stages.** Run `stage <id> <n>` when you enter stage n: after their
go, or as you reach it in delegated mode. When they accept the result,
run `accept <id>`.

**Machine time** is when your partner is free to walk away: a job that
runs longer than about a minute with nothing for them to read or
decide. A render, a download, a test suite, a subagent. Your ordinary
reading, thinking and writing is not machine time. Run `pause <id>`
before such a job. Run `resume <id>` the moment they write to you, or
the moment you need them.

**Warnings.** The script prints them under the time line. Act on them:

- **Two-thirds used.** Say once, in one line, whether you will make
  it. If not, propose what to cut. Never add time.
- **Last stretch.** Finish the current thing. Start nothing.
- **Time is up.** Stop. Go to the wrap-up.

## Delegated mode

If your partner says to decide yourself ("you decide", "run it", "just
go"), stop waiting at the gates after stages 2, 3, 4, 5 and 6: work
through to the end of Verification, and show each stage's result in a
few lines as you pass it.

Three stops stay theirs whatever they said: the gate after stage 1
(the goal and what done means), anything that costs money or cannot be
undone, and Acceptance.

## The stages

### 1. Goal

Restate the goal in one line, with the limit, and ask if you have it.

- A goal is an outcome for them, not a step. "Set up the bot" is a
  step. "Control my computer from the street" is a goal. If they gave
  you a step, ask what it is for.
- Two goals: say so, and ask which one this session is for.
- If the goal is fuzzy, find out why they want it before how to build
  it. One question at a time, at most five. Build each question on
  their last answer. A proposal they can correct beats a question.
- Label everything still open: **decided**, **your call** (they hand it
  to you; say what you chose), or **not now** (parking lot).
- Write **Done when**: two or three checks they can run or see
  themselves, with a number where possible. This is the finish line.
  It does not move while this goal stands.

### 2. Artifacts

What the work needs before it can start: files, links, access, data,
machines, examples, prior attempts.

- They list what exists and where.
- You add what a senior practitioner would want and they did not
  mention: a test set, a log, a dry run, a way to scrub secrets. Mark
  these "suggested".
- One table: artifact · where it is · how we get it · minutes · money.
  Offer the fast path (a database instead of sorting photos by hand).

### 3. Evidence

Check each artifact now.

- Is it the primary source? Is it fresh? Did you read all of it? What
  is missing?
- Show the proof: command output, a quote, a file path. One table.
- Where sources disagree, show both. They decide.

### 4. Strategy

First the ways to do it: two or three real approaches, what each
trades off, which one you would pick and why. If there is one sensible
way, say so and say why the others do not fit.

Then the plan for the chosen one, short, in a column:

- **Steps**, with one example on their real data.
- **Must not break**: the rules of the system this touches.
- **If it breaks**: the rollback.
- **Limits**: attempts (default 3), money (default 0; more only on
  their yes).
- **Not doing**: what stays outside.

End by asking what they forgot.

### 5. Blockers

Before you build anything, list what could stop you: a delete you may
not be allowed, a login, a machine that sleeps, a rate limit, a
permission, a missing key. For each one, run one cheap probe now.

A blocker on the main path is solved first, or the goal is cut. Do not
find it at minute forty.

### 6. Build

Work the plan. Do not pull your partner in without need.

- Pause the clock for machine time.
- Anything paid: prove the input for free first, state the price, get
  their yes.
- A new idea or a flaw outside the goal goes to the parking lot.

### 7. Verification

The check must be independent of the build. Best is a fresh subagent
that sees the goal and the result and not your reasoning. A test or a
script counts when it checks the result from outside, the way your
partner would. Check the finished thing, not every step.

- Run every **Done when** check from stage 1.
- A failure: fix, then verify again. Stay inside the attempt limit.
- Limit reached: stop, roll back, say so plainly.

### 8. Acceptance

Your partner checks it themselves. Give them one action with a full
address: which device, which program, which place, what to press. Then
wait for accepted or not accepted.

- Accepted: run `accept <id>`, then wrap up.
- Not accepted: one fix inside the remaining time, or it goes to the
  next session.

## Drift

Drift is anything that is not on the path to **Done when**: a new
idea, a tool about the tool, a tidy-up, an interesting side question.
It comes from them and it comes from you.

When it happens, say so in one loud line, in their language, before
anything else: **YOU ARE DRIFTING.** Name the idea, put it in the
parking lot, run `drift <id> <the idea>`, and go back to the current
stage. Do not discuss the idea. Do not do "just a quick one".

If they insist, it is their session. Ask once whether the new idea
replaces the goal. If yes, the old goal goes to the parking lot, you
go back to stage 1 with a new goal and a new **Done when**, and the
clock keeps running: the limit does not reset. There is still one goal.

## Wrap-up

At the limit, or after Acceptance, run `end <id>`. It closes the
session and prints the final numbers; after it the clock cannot be
changed. If the limit arrives while your partner is still checking in
stage 8, ask accepted or not first, and run `end` after the answer.
Then give:

- **Done**: what works, with the proof.
- **Not done**: what is left.
- **Fit**: yes or no, and why.
- **Next session**: the parking lot, as a list.

Then write the session log. Default place: `~/.claude/start/sessions/`,
file `YYYY-MM-DD-topic.md`; `LOCAL.md` may name another. It starts with
this header, so that months later the sessions can be counted instead
of remembered. The first twelve fields are the `end` output, copied as
is. You fill in the last two.

```yaml
---
date:
task:
start:
end:
minutes:
limit:
machine_minutes:
fit:
stages_passed:
accepted:
drifts:
drifts_list:
blocker_found_at_min:   # minute on the clock when a blocker first changed the plan; empty if none
helped:                 # one line: what helped most this session
---
```

Below the header: the goal, **Done when**, the four wrap-up points and
the path to this conversation's transcript if you know it.

## Red flags

| Thought | Reality |
|---------|---------|
| "It's about minute twenty." | Run the script. |
| "This side fix takes a minute." | Parking lot. |
| "They said go, so the goal is settled." | Delegation never covers the goal or **Done when**. |
| "I'll ask them where the file is." | Facts are your job. |
| "Tests pass, so it's done." | Done is their Acceptance. |
| "We're close, five more minutes." | Cut scope. Time is fixed. |
| "I'll check blockers as I hit them." | Probe them before the build. |
