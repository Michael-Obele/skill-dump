# Sources — where each rule in `nonstop-build` came from

No existing skill does "build non-stop until the objective is verifiably
complete" on its own. A search of 160 installed skills for non-stop / loop /
autonomous phrasing found the behaviour scattered across eight skills. This
file is the mix-and-match map: what was taken from each, and what was
deliberately left behind.

## Table of contents

- The map
- What each source contributed
- What was rejected, and why
- Conflicts reconciled

## The map

| Source skill                                         | Taken into `nonstop-build`                                                                                                                                                                                                                                            |
| ---------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `subagent-driven-development`                        | Continuous execution rule; fresh worker per task; per-task spec + quality review; final whole-branch review; durable progress ledger; DONE / DONE_WITH_CONCERNS / NEEDS_CONTEXT / BLOCKED handling; one batched fix dispatch; file handoffs instead of pasted history |
| `swarm-orchestration`                                | Environment tiers (parallel / sequential / solo); budget cap set upfront; idempotency keys; one delegation level only; drift watch over long handoff chains                                                                                                           |
| `implement-spec`                                     | Task graph and frontier: there is always a next ready task until the graph is empty; newly unblocked work is kicked off immediately                                                                                                                                   |
| `executive-loop`                                     | Frame / Source / Decide / Act / Check / Exit supervision; external checks instead of self-critique; premature disengagement and strategy-hopping as named failure modes; effort sized per step by reversibility                                                       |
| `discretion`                                         | The decide-or-ask gate (any "ask" wins); act-and-tell ladder; one batched question card with a recommended default; never ask twice                                                                                                                                   |
| `whole-product`                                      | Score the original ask verbatim at the end (met / partial / not met / unverified); never move the goalposts; discover the repo's real commands instead of inventing them; evidence ranked above claims                                                                |
| `check-work` + `forge-verify` + `forge-review-gates` | Evidence bundle (command, exit code, output); "0 tests collected" is a finding, not a pass; baseline attribution for failures; a check that could not run is UNVERIFIED, never PASS; review sized by risk, re-review the delta only                                   |
| `implement`                                          | Typecheck and narrow tests regularly; full suite once at the end; review before reporting done                                                                                                                                                                        |
| `diagnosing-bugs`                                    | The stall-breaker: build one tight red-capable feedback loop before theorising; ranked falsifiable hypotheses; one variable at a time; minimise the repro                                                                                                             |
| `ponytail`                                           | Shortest path that satisfies the objective; no speculative scaffolding; one runnable check per non-trivial path; ship the lazy version and name what was skipped instead of stalling                                                                                  |
| `chief-of-staff`                                     | Coordinator protects its context; heavy work delegated; communicate by context pointers, not pasted transcripts                                                                                                                                                       |
| `planner` + `writing-plans`                          | Right-sized tasks (smallest unit with its own test cycle and review gate); no placeholder steps; plan self-review for spec coverage; verify checkable facts in-session instead of hedging                                                                             |
| `wayfinder`                                          | Fog of war: do not pre-slice work you cannot yet state sharply; the frontier graduates as answers land; an explicit out-of-scope list so the loop stops at the destination                                                                                            |
| `loop-me`                                            | Push right: do maximal work before involving the human, so any checkpoint is late, rare, and decision-ready                                                                                                                                                           |
| `polya-how-to-solve-it`                              | Understand → plan → carry out → look back, looping back when stuck; persist with a plan long enough to give it a fair chance, then abandon it cleanly                                                                                                                 |
| `tdd`                                                | Vertical tracer-bullet slices: one test, one minimal implementation, repeat                                                                                                                                                                                           |
| `cavecrew`                                           | Compressed worker outputs (investigate → build → review) so coordination context survives a long run                                                                                                                                                                  |

## What was rejected, and why

- **`loop-me` / `grilling` as the interaction model.** Both are human-in-the-loop
  interview loops. Non-stop building needs the opposite default: act first,
  ask once at the end or at a genuine one-way door.
- **`wayfinder`'s one-ticket-per-session cap.** Right for decision fog;
  wrong for execution. Execution drains the whole frontier.
- **`subagent-driven-development`'s "repeat until approved" without a cap.**
  Kept the loop, added a round cap with escalation, and a budget cap from
  `swarm-orchestration`, so non-stop cannot become runaway spend.
- **`ultrathink`'s open-ended perfectionism.** "Iterate relentlessly" with no
  stopping rule is how a build never ends. `nonstop-build` pairs persistence
  with the verbatim ask score: done means every line met, not "insanely great".
- **Mandatory subagents.** `subagent-driven-development` assumes a subagent
  tool. `nonstop-build` defines solo behaviour explicitly (separated role
  passes, ledger on disk) so it works in harnesses with no delegation at all.
- **Mandatory companion skills.** Every companion behaviour is written into
  this skill in condensed form or named as optional. A published skill must
  not break in a harness where its companions are not installed.

## Conflicts reconciled

- **Never stop vs escalate cleanly.** Resolved with an exhaustive stop list:
  done, escalated one-way door, blocked after the stall protocol, budget cap,
  or user interrupt. Everything else is a reason to change approach, not to end.
- **Review everything vs review cost.** Resolved by risk sizing from
  `forge-review-gates`: trivial changes get the project gate only; review
  batches at task completion, never per edit; re-review deltas only.
- **Fix until PASS vs overwork.** Resolved as: one batched fix dispatch per
  round, at most three rounds per task, then escalate with evidence.
- **Decide alone vs ask.** Resolved by the `discretion` gate: facts and
  reversible choices are the agent's; irreversible, expensive, destructive,
  or taste-and-money decisions go up as one batched card.
- **Coordinator never codes vs solo harness.** Tiered: if delegation exists,
  the coordinator orchestrates and workers build; if it does not, the agent
  builds directly and separates its own implement/review passes on disk.
