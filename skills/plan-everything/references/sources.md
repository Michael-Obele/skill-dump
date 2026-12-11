# Sources — where each rule in `plan-everything` came from

The request: plans must not be half-assed. No “v1 now, the rest later” — plan
the whole product completely, now, because an AI builder does not get tired,
busy, or out of typing-hours. Execution gates that are real (metered
downloads, credentials, human recordings, dev servers) still gate _running_
things; they never gate _planning_ things.

## Table of contents

- The map
- What each source contributed
- Corpus evidence from AI-Plans
- Conflicts reconciled

## The map

| Source                                             | Taken into `plan-everything`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| -------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `AI-Plans/AGENTS.md` (the house contract)          | Two audiences: `README.md` human door (~150 lines, plain words, first 15 lines say what it is) vs sibling builder spec files nobody reads front-to-back. Folder layout. Spec rules: behaviour not pasted implementations, numbered decisions `D*` and risks `R*`, a gate per milestone, exact paths/commands/numbers, open questions as checkboxes, every claim labelled verified/decided/open. Working agreement: never start dev server/build/deploy unasked; do not commit; run `planctl check` before calling a plan finished; delete nothing, archive instead. |
| `AI-Plans/plans/_template/`                        | The skeleton: frontmatter (`title`, `status`, `owner`, `tags`, `estimated_time`, `prototype`), summary carrying the whole meaning in brief, what-the-agent-will-build list, document map, imperative next steps.                                                                                                                                                                                                                                                                                                                                                    |
| `AI-Plans/plans/portage/` (complete-plan exemplar) | Measured numbers over adjectives in research; success criteria as checkboxes; a spike gate with numeric thresholds _and a fully planned fallback branch_ (“the transport flipped” was a plan change recorded in decisions, not a workaround); human-only steps marked in-line (“Michael runs this”, agent has no sudo); acceptance cases lifted from real first-run evidence.                                                                                                                                                                                       |
| `AI-Plans/plans/patter/` (deep spike protocol)     | Spike planned as deeply as the build: recording sets as fixtures, candidate table with download sizes to verify from the manifest at run time (never hardcoded), exact measurement list, numeric gates G1–G5, required report contents including “anything unmeasured, stated as unmeasured”. Also the anti-example: “version 1”, “phase two” GNOME pill, and helpers deferred as “phase two research” are exactly the deferral language this skill bans.                                                                                                           |
| `AI-Plans/instructions-template.md`                | The stack conventions a plan must name for its builder instead of leaving them to invention: Bun only, TypeScript, Svelte 5 runes, remote functions over page actions, Drizzle/Neon hand-authored schema, Valibot, Better Auth, `tmcp` action-enum tools with the contract in server instructions plus a bundled skill, WCAG AAA, short-or-no comments, `bun check`, prettier on edited files only. The plan points at the applicable template/AGENTS; it never contradicts it silently.                                                                            |
| `whole-product`                                    | Coverage matrix discipline: every lane × surface cell is covered, deliberately excluded with a reason, or a named gap with a resolution plan — nothing blank. Truth/or intent taken from memory, repo, then the ask, in that order. Evidence ranked above claims; never move the goalposts or upgrade an unverified claim.                                                                                                                                                                                                                                          |
| `writing-design-docs`                              | The five vagueness defects as a completeness audit: unresolved placeholders, missing acceptance criteria, undefined references, no verifiable output, outcome without implementable direction. Open questions get owners. Costs named next to benefits.                                                                                                                                                                                                                                                                                                             |
| `writing-plans`                                    | Right-sized tasks (smallest unit with its own test cycle), exact commands with expected output, plan self-review: spec coverage, placeholder scan, cross-task name/type consistency. Adapted: its “complete code in every step” is overridden by the AI-Plans behaviour-not-implementations rule (see Conflicts).                                                                                                                                                                                                                                                   |
| `planner`                                          | Research before design; verify checkable facts in-session and name the source; a hedge (“confirm whether X supports Y”) is an instruction to go and look, not a sentence to hand back. Read-only terminal evidence while planning.                                                                                                                                                                                                                                                                                                                                  |
| `wayfinder`                                        | Fog handling: work that cannot yet be stated sharply lives in “not yet specified” and graduates into tickets as answers land — stated, owned, and revisited, never silently dropped. Out-of-scope work never graduates.                                                                                                                                                                                                                                                                                                                                             |
| `to-spec`                                          | Exhaustive numbered user stories as a coverage device; testing decisions named explicitly; out-of-scope section required.                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| `to-tickets` + `implement-spec`                    | Vertical, complete slices with blocking edges and a frontier — sequencing by dependency, which is the allowed replacement for version slicing.                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `brainstorming` (adapted)                          | Intent and approaches before design; research/memory/repo first so questions are few. Its one-question-at-a-time drip is replaced by the batched decide-or-ask card.                                                                                                                                                                                                                                                                                                                                                                                                |
| `executive-loop` + `discretion`                    | The decide-or-ask gate for plan forks: facts are the planner’s job, one-way doors and taste/money are the owner’s, everything reversible is decided and told with a default.                                                                                                                                                                                                                                                                                                                                                                                        |
| `loop-me`                                          | “Push right”: maximal work before involving the human. Definition of done borrowed and sharpened: a fresh builder could build the whole thing without asking one question.                                                                                                                                                                                                                                                                                                                                                                                          |
| `polya-how-to-solve-it`                            | Understand → plan → carry out → look back, looping back when the plan turns out wrong; working backwards from the acceptance criteria.                                                                                                                                                                                                                                                                                                                                                                                                                              |
| `ponytail` (guardrail)                             | Completeness is not licence to invent scope. YAGNI cuts features nobody asked for; it never cuts planned completeness inside the asked-for scope.                                                                                                                                                                                                                                                                                                                                                                                                                   |

## Corpus evidence from AI-Plans

A grep across `AI-Plans/plans/*.md` (2026-12-10) found the deferral pattern
this skill exists to stop: **99 “MVP” mentions, 38 “version 1”, 36
“phase two”**. Patter (2026-12-09) is the current example: the GNOME pill and
auto-insert helpers are “phase two”, the engine pick waits for a spike, live
preview exists “only if D9 spike passed”. The spike protocol itself is
excellent — the flaw is only that deferred scope is planned thinly. This
skill keeps the spike depth and removes the thinness: both branches planned.

## Conflicts reconciled

- **`writing-plans` wants complete code in the plan; AI-Plans forbids pasted
  implementations.** House rule wins at home: specify behaviour, schemas,
  interfaces, and exact commands so a capable fresh agent can build it;
  whole source files go stale and hide intent. Outside AI-Plans, follow the
  target repo’s own plan convention.
- **`brainstorming` says YAGNI ruthlessly; the user says plan everything.**
  Both, scoped correctly: YAGNI deletes invented features outside the
  objective. Inside the objective, completeness is non-negotiable — effort,
  hours, and “later” are never scope reasons.
- **`whole-product` says undecided stays unbuilt; the user says decide
  nothing later without planning it.** Reconciled as branch-complete
  planning: an undecided choice gets both branches specified, numeric
  decision criteria written now, a named owner/evidence source, and a
  default — so nothing is unplanned, only unpicked.
- **Spike gates vs no deferral.** A spike is allowed as a fully planned
  evidence task with numeric gates; it may pick defaults and order between
  planned branches. It may not be a vague “figure it out later”, and
  _running_ it (downloads, recordings, installs) stays ask-gated.
- **Effort estimates vs completeness.** `estimated_time` stays in
  frontmatter as information. It is never a lever to cut scope: an estimate
  that says 40 hours plans 40 hours of the whole product; it does not
  amputate the settings screen.
- **Deep plans vs metered data.** Planning deeper costs tokens, not
  downloads. The plan records exact URLs, expected sizes from upstream
  manifests, and checksums to verify at run time — but executes no
  download, install, or spike until the owner says go.
