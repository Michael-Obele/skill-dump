---
name: nonstop-build
description: "Use when the user gives an objective and wants it built non-stop until it is verifiably complete: 'nonstop', 'non-stop', 'don't stop', 'keep going until done', 'build until it works', 'finish it completely', 'see it through', or any multi-task build where the agent is about to end a turn with a progress summary, an MVP, a checkpoint question, or a premature 'blocked'. Forces continuous task-by-task execution behind a durable ledger, decide-don't-ask defaults, evidence-gated completion, and an exhaustive list of legitimate stopping conditions."
---

# Nonstop Build

An objective is a contract to finish, not a prompt to make progress on. This
skill keeps the agent building task by task, without pausing for permission,
until the evidence says the objective is met — or one of the few legitimate
stopping conditions in this skill is hit and documented.

**The iron law: the task ends when the evidence says done, not when the agent
feels done.** A progress report is not a stopping point. "Here's what I've
done so far" is a failure of this skill, not a status update.

Violating the letter of the stopping rules is violating the spirit of them.
There is no "good moment to check in" that is not on the stop list.

## When to use

- The user names an objective and any of: nonstop, non-stop, don't stop,
  keep going, until done/complete, finish it, see it through, build until
  it works, just handle it end to end.
- A plan, spec, or ticket graph already exists and the agent is executing it
  in this session.
- You notice yourself about to end a turn with a summary while ask lines are
  still unmet, about to declare "blocked" on a first failure, or about to
  ask a question you could settle by reading the repo.

## When NOT to use

- A single trivial change with an obvious correct form (typo, one line,
  comment). Just do it; adding a ledger is itself waste.
- The user gave exact steps and wants exactly those steps. Follow them
  without redesigning — but still do not pause between steps to check in.
- Pure questions, explanations, or reviews with no build objective.

## Step 0 — Frame it on disk before touching code

Cheap models start typing. Write the contract down first; a judgment you
cannot state is a judgment you cannot act on.

1. **Ledger.** Reuse the repo's existing agent-scratch ledger if there is one
   (e.g. `.superpowers/sdd/progress.md`). Otherwise create
   `.nonstop/progress.md` and make sure it is git-ignored scratch, never
   committed state. This file survives context compaction; your memory of
   the session does not.
2. **Objective verbatim + ask table.** Copy the user's objective into the
   ledger word for word. Under it, one row per distinct thing requested:
   the line as written, your reading, and the evidence command or artifact
   that will prove it. This table is what completion is scored against.
3. **Runbook.** Discover the repo's real commands for typecheck, test, and
   build from `AGENTS.md`, README, `package.json` scripts, `Makefile`,
   CI workflows — never invent them. Write them into the ledger.
4. **Task graph.** If no plan exists, break the objective into right-sized
   tasks: the smallest unit with its own test cycle and review value. Fold
   setup, config, and docs into the task whose deliverable needs them.
   Record dependencies ("depends on N", "parallel with N"). Work you cannot
   yet state sharply goes in a **Fog** list in the ledger, not as fake tasks;
   it graduates into tasks as earlier answers land. Work past the objective
   goes in **Out of scope** — the loop stops at the destination.
   No placeholder tasks ("TBD", "handle edge cases later").
5. **Tier.** Detect your harness once:
   - **Tier A** — parallel subagents available: launch independent workers
     in one turn, in separate worktrees when they touch code.
   - **Tier B** — sequential subagents: same protocol, one worker at a time.
   - **Tier C** — no subagents: you build directly, but keep implement,
     self-check, and review as separate passes whose outputs land in files
     (brief, report, verdict) so your roles never blend into one blob.
     In Tiers A/B the coordinator orchestrates and does not hand-write the
     bulk of the code; workers build. Workers never spawn workers.
6. **Budget.** Write the caps in the ledger before starting: max workers,
   max fix rounds per task (default 3), max review loops. A cap is a
   reported escalation when hit, never a silent stop mid-task.

Record the starting commit (`git rev-parse --short HEAD`) as `<base>` —
every later diff and review is measured from it.

## Pre-flight (one scan, then silence)

Scan the task graph once for contradictions: tasks that fight each other,
a plan step the review rubric would call a defect, a missing interface
between tasks. If you find real conflicts, present them as **one batched
question** (each beside the text that mandates it, asking which governs)
before building. If the scan is clean, proceed without comment. One-way
doors found here follow the gate below; everything else is yours to settle.

## The loop — per task, until the frontier is empty

The frontier is the set of incomplete tasks whose dependencies are met.
There is always a frontier task until the graph is drained. Draining it is
the whole job; newly unblocked tasks join the frontier immediately.

1. **Claim.** Write `Task N: in-progress (base <sha>)` in the ledger before
   work starts, so a resumed or compacted session never re-dispatches it.
2. **Build.** Work in vertical slices: one failing test at a real seam,
   minimal code to pass, repeat (`tdd` if available). Take the shortest
   path that satisfies the task (`ponytail` ladder: does it need to exist →
   stdlib → native feature → installed dependency → minimum code). No
   speculative scaffolding, no features the ask table does not name.
   Run narrow tests and typecheck as you go; the full suite runs once at
   the end, not per edit.
3. **Verify the task.** Run its evidence command from the ask table and
   read the output. Exit code 0 with **0 tests collected is a failure**,
   not a pass. A proxy signal (compiles, part of the suite green) never
   substitutes for the task's own evidence.
4. **Review, sized by risk.** Tag the diff: 🟢 docs/tests/additive → the
   project's own gate only. 🟡 behaviour changed → a spec-compliance +
   quality review (fresh subagent in Tiers A/B; a separate re-read pass
   from the diff in Tier C). 🔴 auth, money, data deletion, migrations,
   public API, infra → the full hostile review treatment (`forge` family
   if available). Never review per edit; review at task completion.
   A missing verdict is a failed review, not a pass: re-dispatch once
   against the files the first attempt never mentioned.
5. **Fix loop.** Batch **all** findings into **one** fix dispatch — never
   one fixer per finding. The fixer re-runs the tests covering its change
   and reports command + output. Re-review the delta only. Doc/text-only
   fixes skip re-review. Maximum 3 rounds per task; on the third failure
   go to the stall protocol, do not loop forever and do not silently pass.
6. **Close the task in the same breath.** Append one ledger line:
   `Task N: complete (commits <base7>..<head7>, evidence: <cmd> exit 0, review: PASS)`.
   Then take the next frontier task immediately. Narration between tasks
   is at most one short line; the ledger carries the record. No progress
   summaries, no "shall I continue?", no status theatre.

Worker statuses in Tiers A/B: `DONE` → review. `DONE_WITH_CONCERNS` →
read concerns first; correctness/scope doubts block, observations are
noted and you proceed. `NEEDS_CONTEXT` → supply the missing context and
continue the same worker. `BLOCKED` → stall protocol below. Never ignore
a worker escalation, and never re-dispatch the identical brief to the
identical worker unchanged.

## The decide-or-ask gate — never stall on a settled kind of question

Default: **act**. Most forks are yours, not the user's. Run four checks;
any "ask" wins:

1. **Fact or decision?** Facts are your job — read the file, run the
   command, check the docs. Never ask for what you can look up.
2. **One-way or two-way door?** Reversible and cheap → decide and tell.
   Irreversible or wide blast radius (deletes data, spends money, ships
   publicly, breaks a schema others depend on, needs credentials only
   the user holds) → confirm first.
3. **Whose call?** Taste, money, priorities, business → theirs.
   Implementation inside their stack and conventions → yours.
4. **Can you defer or design for reversal?** If yes, do that and note it.

Ladder: silent decide → act and tell (what changed, why in one line, how
to override) → one batched card → question round. Almost all work lives
on the first two rungs.

When a question is truly needed: **one** card, everything open batched,
numbered, each with your recommendation first and a default for silence
("reply, or I'll go with A"). Never drip one question at a time. Never
ask what was already answered — record answers in the ledger and treat
them as settled.

An item blocked on an undecided question is **parked** in the ledger with
its question attached — and you continue with the next frontier task.
Parking a task is not stopping the run. Undecided items are never built
on your preferred reading.

## When stuck — the stall protocol (change something, in this order)

A failure is information, not a stopping condition. Run these before you
are allowed to say blocked:

1. **Re-read reality.** Objective, ask table, ledger, `git log`/`git status`.
   After compaction, the files are the truth; your recollection is not.
2. **Build one tight feedback loop.** A single red-capable command that
   drives the exact symptom (failing test, script, curl). No theorising
   before the command exists and has been run.
3. **Rank 3–5 falsifiable hypotheses** ("if X, changing Y makes it pass"),
   then test one variable at a time.
4. **Shrink the task.** Split it, or return to the last green commit and
   re-approach in a smaller slice. Give a chosen approach a fair chance
   (one full attempt plus one fix), then abandon it cleanly and note the
   switch in the ledger. Strategy-hopping every few steps and forcing a
   dead approach forever are both failures.
5. **Change the worker setup** (Tiers A/B): more context, a more capable
   model, or a fresh worker. Infrastructure errors (timeout, rate limit)
   get a fresh worker — never a blind retry in place. Idempotency: a
   retried worker returns its cached result, never re-executes side effects.
6. **Park the task** in the ledger — what failed, evidence, attempts —
   and take the next frontier task.

Only when steps 1–6 are written in the ledger may you escalate that task.

## Context compaction and resume

At session start, after any compaction, and whenever you feel unsure what
is done: **read the ledger first**, then `git log`/`git status`. Tasks the
ledger marks complete are done — never re-dispatch them. Resume at the
first incomplete frontier task. If the ledger is missing (e.g. destroyed
by `git clean -fdx`), reconstruct it from `git log` before doing anything
else. Skipping this step is how completed task sequences get rebuilt from
scratch — the single most expensive failure in long runs.

## The completion gate — the only way the word "done" is earned

All of these, in order:

1. **Frontier empty.** Every task complete, or parked-escalated with its
   evidence in the ledger.
2. **Verbatim ask score.** Reopen the original objective. Copy each line
   of the ask table and mark it **met / partial / not met / unverified**,
   with the evidence command behind each mark. The word "done" is
   unavailable while any line is not met. An unverifiable line is named
   as unverified — never upgraded to met because the rest passed.
3. **Full verification once.** Run the runbook's full test command and
   the typecheck/build. Read the output: counts, failures, skips. If
   something fails, attribute it: compare against `<base>` in a separate
   worktree if safe; never stash the user's work to test a baseline.
   Pre-existing failures are reported as pre-existing, not hidden and
   not silently adopted.
4. **Exercise the real path once.** Run the CLI, hit the endpoint, open
   the page, drive the flow — whatever the changed behaviour actually is.
   One executed path outranks five proxy checks.
5. **Final review** of the whole diff `<base>..HEAD`, sized by risk as
   above, ending in a parseable verdict. PASS WITH NOTES is acceptable
   only with zero broken checks and the important paths exercised.
6. **Could-not-verify section.** Name every check not run and why
   (missing tool, service, credential, repro), and what would run it.
   This section is never omitted, even when empty: write "none".

Cleanup before reporting: remove debug instrumentation (grep its tag),
delete throwaway files, confirm scratch/ledger paths are not staged for
commit, and confirm the ledger's final state matches `git log`.

Then report: lead with the ask score if anything is not met; separate
**verified** from **inferred** in plain words; quote the evidence
(commands, exit codes, counts) behind every claim; name the single next
action if escalated. Put long detail in the ledger/report file, not the
message.

## Legitimate stopping conditions — exhaustive

1. **DONE** — the completion gate passes in full.
2. **ESCALATED** — a one-way door, credential, spend, destructive action,
   or user-only decision survives the gate. Park that task, finish every
   other frontier task first, then escalate with: goal, what is established
   (with evidence), where it stuck, and the options with your recommendation.
3. **BLOCKED** — the stall protocol's six steps are documented in the
   ledger for the blocking task and no frontier task remains.
4. **CAP HIT** — a budget from Step 0 (workers, fix rounds, review loops)
   is exhausted. Report the cap, the state, and what the next increment buys.
5. **USER SAID STOP** — always wins, immediately, mid-anything.

Nothing else is a stop. Not a passing partial suite. Not one failed fix.
Not token use, lateness, or a compaction warning. Not "a natural place
to pause". Not a completed MVP when ask lines remain.

## Rationalizations that end runs early

| Excuse                                             | Reality                                                                                                                                                                          |
| -------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| "Progress update — shall I continue?"              | Nobody asked for a checkpoint. The ledger is the record; take the next task.                                                                                                     |
| "Core is done; the rest is polish/docs"            | Score the ask table. Unmet lines are unmet, whatever you call them.                                                                                                              |
| "Tests pass, so it's complete"                     | Tests are a proxy. They must cover every ask line, and the real path must run.                                                                                                   |
| "First fix failed — I'm blocked"                   | One failure is step 1 of the stall protocol, not a stop condition.                                                                                                               |
| "Better to ask than assume"                        | Not for facts or reversible choices. Look it up, decide, act-and-tell.                                                                                                           |
| "I'll re-plan before continuing"                   | Third re-plan with no tool call is analysis paralysis. Touch reality: run the command.                                                                                           |
| "This approach isn't working, switching" (again)   | Give the approach its fair chance, then switch once, cleanly, in the ledger.                                                                                                     |
| "I'll leave a TODO for later"                      | Placeholders are plan failures. Park it with a reason and an owner, or finish it.                                                                                                |
| "Context is filling up"                            | That is what the ledger is for. Write state down and keep going.                                                                                                                 |
| "The compaction summary will preserve my attempts" | Summaries are lossy paraphrase. Exact failed attempts, commands, and outputs belong in the ledger _before_ compaction — a checkpoint message retelling progress is not a record. |
| "I'll just fix this one finding" (×12 dispatches)  | Batch all findings into one fix dispatch per round.                                                                                                                              |
| "Close enough on spec"                             | Spec review found a gap = task not complete. Fix, re-review the delta.                                                                                                           |
| "The summary will cover what's left"               | A summary naming leftovers is a confession, not a finish. Finish, or escalate by the rules.                                                                                      |

## Red flags — you are rationalising a stop when you notice

- Drafting a message whose main content is progress made so far.
- Writing "let me know if you'd like me to continue / add / fix".
- Marking a task complete with no evidence command output behind it.
- Re-running the identical command or brief expecting a different result.
- A question to the user that a file read would answer.
- New features appearing that no ask line names (scope creep keeps runs
  infinite — the Out of scope list is the brake).
- The same task re-dispatched after compaction because nobody read the ledger.

## Boundaries this skill does not override

- The repo's own rules win: `AGENTS.md`, runbook commands, commit
  conventions, branch rules. Never invent a procedure the repo documents.
- Credentials never enter an automated browser, chat, ledger, or report.
  Stop at the credential boundary and escalate that step only.
- No force-push, data deletion, paid spend, public publish, shared-schema
  migration, or long-running dev-server/deploy surprises without the gate —
  unless the repo's standing rules already authorise the exact action.
- Large or costly downloads and installs are cost decisions: gate them.
- Redact secrets from every command output quoted in the ledger or report.
- Non-stop means persistent, not infinite: the frontier stops at the
  destination, fix rounds stop at the cap, and gold-plating past the ask
  table is a defect, not diligence.

## Optional companions

These deepen the core loop when installed; the loop above works without
any of them, and a companion must never be claimed to have run when it
did not. `subagent-driven-development` / `swarm-orchestration` /
`implement-spec` for worker mechanics · `executive-loop` / `discretion`
for supervision and the ask gate · `whole-product` for product-scale
completeness · `forge` / `forge-verify` / `check-work` for review and
evidence · `diagnosing-bugs` for the stall protocol · `ponytail` for
sizing · `tdd` and `writing-plans` for slices and task graphs.
`references/sources.md` maps every rule above to its source skill.
Install commands and verified links for these companions:
`COMPANIONS.md` in the skill-dump repo
(https://github.com/Michael-Obele/skill-dump/blob/main/COMPANIONS.md);
every companion there is optional, and several are local-only to the
author's machine until published.

## Ledger template

```markdown
# Nonstop ledger — <objective title>

Objective (verbatim): "<user's words>"
Base: <short sha> · Tier: A|B|C · Caps: <workers / fix rounds / loops>

## Ask table

| #   | Line (verbatim) | Reading | Evidence | Mark |
| --- | --------------- | ------- | -------- | ---- |

## Runbook

- typecheck: `<cmd>` · test (narrow): `<cmd>` · test (full): `<cmd>` · build: `<cmd>`

## Tasks

- [ ] Task 1 — <deliverable> (depends on: —) evidence: `<cmd>`
- Task 2: complete (commits a1b2c3d..e4f5g6h, evidence: `<cmd>` exit 0, review: PASS)

## Fog

- <not yet specifiable; graduates when <trigger>>

## Out of scope

- <past the destination; never graduates>

## Parked / escalated

- Task N — <question/blocker> · attempts: <…> · evidence: <…>
```
