---
name: start
description: "v0.0.5 · Run one timeboxed working session: one goal, eight gated stages from Goal to Acceptance, a clock that counts human minutes only, a locked scope and a loud call when the work drifts. Invoke with /start [minutes] <goal>."
argument-hint: "[minutes] <the goal, in your own words>"
disable-model-invocation: true
license: MIT
metadata:
  version: "0.0.5"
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
   the primary source, fresh, read in full. A note about an event is a
   retelling, your own notes included. The trace the event left is the
   source.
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
   script prints a session id; every later call takes that id. If the
   path in that command still shows a `$` placeholder instead of a
   real folder, the script is in `scripts/` next to this file.
4. Go to stage 1. Your first message restates the goal and the limit
   together ("30 minutes: the backup tells you when it fails"), so a
   number that was really part of the goal gets caught here.

## The clock

End every message, the wrap-up included, with the output of

```
sh "${CLAUDE_SKILL_DIR}/scripts/timer.sh" now <id>
```

pasted as is, in a code block, as the last thing in the message. One
footer per message, however many stages the message covered. Its time
line ends with the skill version, so your partner always knows which
one runs. It shows
the stage ladder and the time line, and it carries the session id, so
you can always find it again.

Right above the footer, in every message, the **where we are** table,
in their language, so they never have to scroll back to know the
state. Two columns, eight rows:

- **Left: the stage ladder**, one stage per row, with the marks from
  the footer (✅ passed, 👉 current, empty ahead).
- **Right: the state**, one item per row, top down:
  1. **Goal**: the goal in one line, as agreed at stage 1 (before
     that: "not set yet").
  2. **Artifacts**, one per row: ✅ proven, ❌ open with the reason
     in three words, ✂ dropped, and after a dash what it gives the
     goal ("— the price is known"). Many artifacts: one row with the
     count of ✅, then every ❌ in its own row.
  3. **Blocker**: the one that stops the work now and what clearing
     it gives, or "none".
  4. **Now**: what is being done this minute.
  5. **This message**: what it finished, as `done · done · done`.
     (Not the **Done** of the wrap-up, which is what works at the end.)

  More items than rows: add rows with an empty left cell. Fewer: leave
  the right cell empty.

Example:

| Stage | Where we are |
|---|---|
| ✅ 1 Goal | Goal: the backup tells you when it fails |
| ✅ 2 Artifacts | ✅ backup log — shows the last run |
| 👉 3 Evidence | ❌ mail alert — not tested yet |
| 4 Strategy | Blocker: none |
| 5 Blockers | Now: sending a test alert |
| 6 Build | This message: log read · alert found |
| 7 Verification | |
| 8 Acceptance | |

The table and the footer are in every message, the wrap-up included.
Never drop the table because the message is short. The footer still
comes last, as is: it carries the time and the session id.

Never state the time from memory or by feel. Every number comes from
the script. If the script is missing or fails, say so once, keep the
ladder by hand, and write the time as "unknown". Do not guess it.

**Stages.** Run `stage <id> <n>` when you enter stage n: after their
go, or as you reach it in delegated mode. When they accept the result
(an explicit yes, with no ❌ in **Done when**, see Acceptance), run
`accept <id>`.

**Machine time** is when your partner is free to walk away: a job that
runs longer than about a minute with nothing for them to read or
decide. A render, a download, a test suite, a subagent. Your ordinary
reading, thinking and writing is not machine time. Run `pause <id>`
before such a job. Run `resume <id>` the moment they write to you, or
the moment you need them.

**Work before the clock.** When you prepare a session before
`start` (collect, check, draft) so that the session itself is short,
record it: `prep <id> <minutes>`. Take the minutes from the record,
not by feel: the times of the first and last step of the preparation
in the transcript or in the files it wrote, and say where you took
them. It goes to the log as `prep_minutes`, so the real price of the
session stays visible.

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

Skipping a stop is not skipping a stage. Artifacts and Evidence are
still two separate passes, each with its own short table, and both
are finished before Strategy begins.

Four stops stay theirs whatever they said: the gate after stage 1
(the goal and what done means); the gate after stage 3 while any row
of the evidence table is still open; anything that costs money or
cannot be undone; and Acceptance.

At such a stop, write it so they understand it at a glance, without
scrolling back: what is open, in one or two lines; what you propose;
what good their decision brings. Then wait. The decision is theirs.

## The stages

### 1. Goal

Restate the goal in one line, with the limit, and ask if you have it.

Their words are often an intent, not yet a goal ("check everything,
the roles, the logic"). Then you write the goal and **Done when**
from that intent and offer it as a proposal they can correct: "Today:
only Moscow. We build here. Right?" A proposal beats a question. The
words in the `/start` command are a draft, not the goal.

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

What the work needs before it can start. Look in this order, nearest
first. The outside world comes last, after the first three are
answered.

1. **Last time.** When did they last do this, or the nearest thing to
   it? With what, and how did it go? Find the trace the event left: a
   receipt, an email, an order, a commit, a log, a sent message. This
   is the first lookup of the session. If you cannot reach the place
   where such traces live, ask one question: "When did you last do
   this, and how?" If there was no last time, write that in the table,
   with where you looked, and go on. `LOCAL.md` may say where their
   traces live.
2. **What they already have.** Code, libraries, services, accounts,
   tools and people that already do this, or part of it.
3. **Their means.** What they can do today: access and permissions,
   machines at hand, ways to pay, what they will not spend or change.
   Their limits are decisions, not artifacts: write them down in their
   words, above the table. They get no mark and hold no gate.
4. **Everything else.** Files, links, access, data, machines,
   examples. Only now the market, the docs and the news.

Each lookup is a few minutes. If one runs long, write down what is
missing and go on, and come back to it in stage 3.

An artifact your partner named is required. Write "not found" only
after a second round of search: by the date of the event, not by its
name, at most five minutes. Not found after that is an open row, not a
missing one.

- They may list what exists and where. You still run the four lookups.
- You add what a senior practitioner would want and they did not
  mention: a test set, a log, a dry run, a way to scrub secrets. Mark
  these "suggested".
- One table: artifact · where it is · how we get it · minutes · money.
  Offer the fast path (a database instead of sorting photos by hand).

### 3. Evidence

Check each artifact now. This stage ends with a table, not with a
plan.

- Is it the primary source? Is it fresh? Did you read all of it? What
  is missing?
- **Date every fact.** The date is the day it was true, not the day
  you read it.
- **A note is a claim.** A note, a README, a comment, a wiki page, a
  memory, a summary: each says what someone believed on the day it was
  written. Use it to find the trace. Do not build on it.
- **Old is a hypothesis.** Prices, versions, APIs, terms,
  availability: anything that moves is unknown once its date is more
  than a month old, until you check it today.
- **Check the exact item.** The exact version, endpoint, plan or size
  the work will use, not the page that lists it. Look, do not take: a
  check stops before anything is paid or changed.
- **Argue against it.** For each fact the work will stand on, name
  what would make it false, and look there.
- Show the proof: command output, a quote, a file path. One table,
  with the date of each fact.
- Where sources disagree, show both. They decide.
- **Every row gets a status**: **proven** (checked against the
  primary source, now), **dropped** (they removed it from the work),
  or **open**, with the reason. There is no "assumed", no "good
  enough" and no "on their word": no exceptions.
- What they remember about an event is a lead to its trace, not
  proof. No trace found: the row stays open until they drop it.
- Their wishes, limits and choices are not rows here. They are
  decisions, written in their words in stages 1 and 2.
- The stage ends when no row is open. Any open row stops the session
  at the gate, in delegated mode too. When there are many rows, show
  them one at a time; they may answer several at once.

### 4. Strategy

Do not start here while a fact you are about to rely on is undated
or unchecked. Go back to stage 3 and run `stage <id> 3`.

First the ways to do it. If stage 2 found a way that worked last
time, it is the first candidate: repeat it, unless today's evidence
says it is dead, and then say which evidence. Recheck only what the
repeat depends on. Add one or two other real approaches, what each
trades off, which one you would pick and why. If there is one
sensible way, say so and say why the others do not fit.

Before you show your pick, attack it, and show the answers, one line
each:

- Which single fact, if false, kills it? Was that fact checked today?
- Can they do every step with the means from stage 2? Never route them
  through a tool they do not have.
- Is there a shorter path through something they already own?
- At the first step where they must act, what will they need in hand?

Then the plan for the chosen one, short, in a column:

- **Steps**, with one example on their real data. Each step says who
  does it and with what.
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

- Run every **Done when** check from stage 1, on the screen they will
  use. A file with many sheets or pages: check all of them and say how
  many there were.
- A failure: fix, then verify again, all of it, not only the fixed
  part. Stay inside the attempt limit.
- Questions that come up on the way can go to more independent
  checkers at once. They get only what is left.
- Limit reached: stop, roll back, say so plainly.

### 8. Acceptance

Your partner checks it themselves. Give them one action with a full
address: which device, which program, which place, what to press.

Then show the **Done when** list with ✅ or ❌ for each check, and
name every ❌ out loud. A result with a ❌ cannot be accepted: fix it
inside the remaining time, or it goes to the next session.

Wait for an explicit "accepted" or "yes". "Close", "enough" or "that's
it" is not acceptance: ask once, "Accepted?". No answer means not
accepted. Do not write the word "accepted" before this stage.

- Accepted: run `accept <id>`, clean up, then wrap up.
- Not accepted: one fix inside the remaining time, or it goes to the
  next session.

## Drift

Drift is anything that is not on the path to **Done when**: a new
idea, a tool about the tool, a tidy-up, an interesting side question.
It comes from them and it comes from you.

A new goal that comes up in Acceptance or after it is not drift: the
path to **Done when** is already walked. It is one line under **Next
session**: no loud call, no `drift`.

When it happens, say so in one loud line, in their language, before
anything else: **YOU ARE DRIFTING.** Name the idea, put it in the
parking lot, run `drift <id> <the idea>`, and go back to the current
stage. Do not discuss the idea. Do not do "just a quick one".

If they insist, it is their session. Ask once whether the new idea
replaces the goal. If yes, the old goal goes to the parking lot, you
go back to stage 1 with a new goal and a new **Done when**, run
`label <id> <new label>`, and the clock keeps running: the limit does
not reset. There is still one goal.

## Failed session

There is no pause for the person. Outside machine time, if they
leave, are pulled away, or the goal turns out not to fit, the session
has failed. Run `fail <id> <reason>`: it closes the session as not
accepted and keeps every minute. Then do the Clean-up for a result
that was not accepted, give the five wrap-up points, and write the
log as usual.

## Clean-up

After Acceptance the world is different from what the records say.
Make them agree before you close. Clean-up is part of the session,
not drift. The clock keeps running.

1. **List every record that holds the old fact**: notes, registries,
   reminders, configs, memory. Show the list, with the change for each
   one, and wait for their go. In delegated mode, show it and go on.
2. **Update every record.** Change it, or mark it dead with today's
   date. Do not touch the accepted result itself. A stale note is how
   the next session starts wrong.
3. **Keep the trace.** Save the receipt, the id or the command that
   worked, in the place where the next "Last time" lookup will find it.
4. **Remove your scaffolding**: temporary files, and jobs that are not
   the deliverable.

Not accepted: do step 4 only. The unfinished work stays where it is.

Out of time: edit nothing and wait for nothing, except the one
question "Accepted?" (see Wrap-up). If the result was
accepted, write the step 1 list and put it first under **Next
session**. If it was not, name your scaffolding there instead.

## Wrap-up

Run `end <id>` at one of three moments (or `fail <id> <reason>`, see
Failed session): Clean-up is finished; the
result was not accepted and step 4 is done; the time is up. It closes
the session and prints the final numbers; after it the clock cannot
be changed. If the limit arrives while your partner is still checking
in stage 8, ask accepted or not first. On a yes, and only with no ❌
in **Done when**, run `accept <id>`.
Then run `end`.

After `end` (or `fail`), give:

- **Done**: what works, with the proof.
- **Updated**: the records Clean-up changed.
- **Not done**: what is left.
- **Fit**: yes or no, and why.
- **Next session**: the parking lot, as a list.

Then write the session log. Default place: `~/.claude/start/sessions/`,
file `YYYY-MM-DD-topic.md`; `LOCAL.md` may name another. It starts with
this header, so that months later the sessions can be counted instead
of remembered. The fields up to `drifts_list` are the `end` output,
copied as is, and so are `task_was`, `prep_minutes` and `failed` when
`end` prints them. You fill in the last two.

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
task_was:               # only if printed: the labels before a goal change
prep_minutes:           # only if printed: work before the clock
failed:                 # only if printed: why the session failed
blocker_found_at_min:   # minute on the clock when a blocker first changed the plan; empty if none
helped:                 # one line: what helped most this session
---
```

Below the header: the goal, **Done when**, the five wrap-up points and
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
| "The note says how it is done." | A note is a claim. Find the trace. |
| "I'll research the options first." | First: how did they do it last time? |
| "The page lists it." | Check the exact item. |
| "The fact is from spring, but it should hold." | Older than a month is a hypothesis. |
| "It is accepted, so we are done." | Clean up: the old fact still lives somewhere. |
| "They said go, so I pass the evidence gate." | An open row stops you, in delegated mode too. |
| "They said close, that means accepted." | Ask once. No clear yes is not accepted. |
| "One check failed, but it is mostly there." | A ❌ cannot be accepted. |
| "They are away, I'll pause the clock." | No pause. Run `fail`. |
| "The message is short, skip the table." | The table is in every message. |
