---
name: plan-everything
description: "Use when writing, reviewing, or finishing any plan, spec, roadmap, or milestone list: 'plan this', 'write up the approach', 'spec it out', 'how should we build X', or any AI-Plans style plan folder. Especially when about to write 'MVP', 'v1', 'phase two', 'future work', 'TBD', 'spike later', or leave a decision to the implementer. Plans the whole product completely, now: coverage with no blank cells, branch-complete decisions with numeric gates, exact commands and costs, and a completeness audit before calling the plan done."
---

# Plan Everything

A plan is half-assed when a fresh builder must invent scope, wait for a later
version, or ask a question the planner could have settled. This skill plans
the **whole** product, completely, in the present tense.

**The iron law: version numbers are not a planning strategy.** There is no
v1, no v2, no phase two, no MVP slice with the rest trailing behind it. There
is one complete product, built in dependency order through gated milestones.
Milestones sequence the work; they never slice the product.

**Effort is never a scope reason.** An AI builder does not get tired, busy,
or out of coding hours, so "this takes 40 hours" sizes the work — it does
not amputate the settings screen, the failure path, or the packaging. Plan
as if the builder is tireless but fallible: depth goes into correctness,
failure modes, and verification, not into brevity.

Depth costs tokens, not downloads. Planning everything now never means
_running_ anything now: spikes, installs, large downloads, recordings, and
dev servers stay behind their ask-gates (see Boundaries). The plan specifies
them completely so that asking is one tiny confirmation, not discovery.

Violating the letter of the completeness rules is violating their spirit.
A plan with one blank cell, one bare open question, or one "later" is a
draft, and must say so in its status — it is not done.

## When to use

- Writing or reviewing a plan, spec, roadmap, design doc, or milestone list,
  in an AI-Plans style folder or any other repo.
- The user says "plan this", "spec it out", "how should we build X", or
  hands over an idea with undecided choices inside it.
- You catch yourself writing MVP, v1/v2, phase one/two, "core now, X later",
  "future work", "nice to have", "stub now, harden later", "TBD", or
  "the implementer can decide".
- Reviewing a plan for completeness: "is this half-assed?", "what are we
  missing?", "is this ready to build?"

## When NOT to use

- A trivial change with an obvious form. A two-line plan is fine for a
  two-line job; completeness scales, ceremony does not.
- Recording an already-taken decision, or a status report. Those are
  records, not plans.
- A request whose product **is** an experiment (a benchmark, a user test, a
  spike report). Then the complete scope is the experiment itself, planned
  to the same depth — including what each outcome would cause next.

## Step 0 — Frame the truth before drafting

1. **Objective verbatim + ask table.** Copy the request into the plan's
   working notes word for word. One row per distinct thing requested: the
   line, your reading, and where the plan covers it. Completion is scored
   against this table (see the audit).
2. **Intent from evidence, in order:** memory of this person, then the
   repo's own rules (`AGENTS.md` or equivalent — they override your
   defaults), then the request itself. Never invent scope, counts, versions,
   or capabilities. If a word in the request is a homonym with two readings
   and the wrong one is expensive, that is a decision to surface (below),
   not a guess to bake in.
3. **Stack and conventions source.** Name the target stack and point at the
   conventions the builder must follow (the repo's `AGENTS.md` /
   instructions template). Discover them; never invent a procedure the repo
   already documents. If no repo exists yet, the plan _chooses_ the stack
   as a numbered decision with alternatives — and the choice is made in the
   plan, not left to build day.
4. **Non-goals are product boundaries, not effort cuts.** "Not a media
   server" is a boundary. "Not in v1 because effort" is deferral wearing a
   costume. Every non-goal gets a one-line reason tied to what the product
   _is_; effort, hours, and versioning are never valid reasons.

## Research first — facts are the planner's job

- Verify every load-bearing fact in this session: library APIs, versions,
  config keys, download sizes, prices, endpoint shapes, benchmark numbers.
  Record each in the research file with its source and access date, and
  search against your own hypothesis as well as for it.
- Label every claim in the plan: **verified** (with source), **decided**
  (with alternatives and trade-off), or **open** (with the resolution plan
  below). A guess written in the same voice as a verified fact is a defect.
- A hedge — "confirm whether X supports Y" — is an instruction to go and
  look now, not a sentence to hand back. Unknown stays unknown only when
  looking is genuinely impossible, and then it becomes a branch-complete
  open question (below), never a silent gap.
- **Metered-cost facts are planned, not fetched.** For anything the build
  or a spike will download: record the exact upstream URL, the expected
  size taken from the upstream manifest, and the checksum to verify at run
  time. Never hardcode a size from memory; state where the runner fetches
  it. Executing any large download is ask-gated (Boundaries) — planning it
  in full costs nothing.

## Coverage before prose — no blank cells

Before writing narrative, build the coverage matrix for _this_ product.
Lanes scale to the product kind; a CLI has no marketing surface, a web app
has no daemon. Every cell is in exactly one state:

- **Covered** — specified in a named file (say which).
- **Excluded** — with a one-line reason tied to the product boundary.
- **Gap** — with a resolution plan: the research task or spike that closes
  it, its numeric decision criteria, its owner, and both branches planned.

Nothing is blank. Lanes to consider, each time:

| Lane                      | Settled by specifying                                                                                    |
| ------------------------- | -------------------------------------------------------------------------------------------------------- |
| Surfaces                  | Every screen, window, CLI command, API, or surface a person meets; its one job; how they know it worked  |
| States                    | Empty, loading, partial, error, disabled, success, offline, overlong — per surface                       |
| Flows                     | First run, auth/accounts if any, core journey, settings, deletion, export, support path, upgrade/removal |
| Data                      | Schema, storage, migrations, backups, retention, what happens on corrupt/missing data                    |
| Interfaces                | Internal contracts and public APIs: exact shapes, versioning, failure behaviour                          |
| Failure modes             | Per component: how it fails, what the user sees, how it recovers, what is never silently lost            |
| Trust boundary            | Auth, permissions, secrets handling, input validation, privacy of stored data                            |
| Craft and accessibility   | Visual direction, tokens, keyboard/focus/contrast/reduced-motion floor                                   |
| Performance               | Budgets with numbers (latency, memory, size), measured where, on what reference machine                  |
| Copy                      | Naming, error and empty-state wording, units and numbers formatting                                      |
| Platform and distribution | OS/desktop matrix actually supported, packaging, install/uninstall, update path                          |
| Operations                | Diagnostics/doctor output, redacted logs, telemetry if any (default none), rollback                      |
| Legal                     | Licences of everything bundled or adapted, privacy disclosures, consent for recording/upload             |
| Verification              | Test seams, the end-to-end journey charter, evidence per claim                                           |

Completeness is not bloat: every planned item traces to the ask table, a
research fact, or a named product pattern. Invented features to look
thorough are gold-plating — the same defect as omission, sign flipped.

## The no-version rule

Banned as scope structure, anywhere in the plan:

- `v1` / `v2`, `MVP`, `minimum viable`, `phase one/two`, `core now, X later`,
  `future work`, `later`, `eventually`, `post-launch`, `nice to have` as a
  parking lot, `stub now, harden later`, `version two will add`.

Allowed, and different:

- **Milestones in dependency or risk order**, each ending runnable with a
  gate. Building the engine before the UI it renders is sequencing.
  Shipping engine-only as "the product" is slicing.
- **Spikes** as fully planned evidence tasks (below) that pick _defaults_
  between planned branches — never existence.
- **Hardening, packaging, docs, and acceptance** as milestones inside the
  same plan and the same release. The last milestone is never "polish if
  time remains"; it is where the product becomes shippable.

Tests to run on any suspect sentence:

1. **Delete-the-word test.** Delete every v1/v2/MVP/phase/later from the
   plan. Anything that becomes unplanned was deferral — plan it now.
2. **Later test.** Every "later/future/eventually" must resolve into one of:
   a milestone in this plan, an out-of-scope boundary with its reason, or a
   branch-complete open question. There is no fourth option.
3. **Implementer test.** Read each milestone as a fresh agent with no memory
   of this conversation. Every question it forces you to ask is a plan
   defect — convert it into a decision, a research result, or a branch
   before the plan is done.

## Decisions — branch-complete, numbered

Number decisions `D1, D2…` and risks `R1, R2…` (likelihood + mitigation).
Each decision names the alternatives considered (strongest argument for
each), the reason, and the trade-off. A decision recorded as "undecided"
inside the decided list is a defect; undecided items live in Open questions.

An open question is a checkbox with all six fields — a bare question is a
blank cell wearing a checkbox:

```markdown
- [ ] **<exact question>** (owner: <user | agent spike S#>, settles at <milestone>)
  - Evidence: <what will be measured/read, exact fixture or source>
  - Criteria: <numeric rule written now, e.g. "pick lowest WER with download <= 800 MB">
  - Default if unmeasurable: <the branch taken, and why it is safe>
  - Branch A (<if X>): <specified enough to build — interfaces, states, failure behaviour>
  - Branch B (<if not X>): <same depth>
```

Rules: criteria are written _before_ the evidence exists, never fitted
afterwards. A spike may kill a specific risky mechanism only when the plan
already specifies the fallback experience completely — gates prune
mechanisms, not product scope. Facts are settled by looking; only genuine
owner forks (taste, money, one-way doors) go to the user, batched into one
card with your recommendation and a default, using the decide-or-ask gate.

Fog is allowed, omission is not: work that cannot yet be stated sharply
goes in a **Not yet specified** list — what is suspected, what it depends on,
and which milestone or answer graduates it into a task. It is revisited at
every gate, never silently dropped.

### Spike protocol (when evidence must be produced, not read)

A spike is a planned evidence task, specified as deeply as a build milestone:

- **Inputs/fixtures:** exact sets (e.g. recording sets A–F with contents and
  why each exists), reference data, and who produces human-only inputs.
- **Candidates and costs:** every candidate with its source URL, expected
  download size from the manifest, checksum to verify, and disk-space check.
  Large downloads are announced with measured size and confirmed before
  running — the plan says this; it does not run it.
- **Measurements:** exact list per candidate (what, units, on what reference
  hardware, through which real code path — a CLI stand-in does not gate a
  library-binding decision).
- **Gates:** numeric pass thresholds and tie-breaks, written now (G1, G2…).
- **Report contents:** required tables, per-gate verdicts, and an explicit
  "unmeasured" section. No claim upgrades without evidence.
- **Stop rule:** timebox and the fail action (stop and report vs fall to the
  planned branch). A failed gate executes a planned branch; it never
  improvises one.
- **Branches:** both outcomes specified in architecture/decisions before any
  spike runs, so the spike only ever picks a default or an order.

## The plan files (two audiences)

When the repo has a plan-folder convention (AI-Plans does), follow it
exactly. In brief, standalone version:

```
plans/<short-name>/
├── README.md          human door: summary plus the whole picture in brief (~150 lines)
├── research.md        verified facts with sources
├── architecture.md    components, data, interfaces, failure modes
├── decisions.md       D-numbers, R-numbers, open questions as checkboxes
├── milestones.md      bite-sized tasks, a gate per milestone
└── <topic>.md         protocol, schema, ux, deployment, spike — as earned
```

Only `README.md` is required; file count follows the coverage matrix, and
every skipped lane is an excluded-with-reason row, not an absent thought.

- **`README.md` is for the human:** plain words, short sentences (use
  `write-plainly` if available), whole file about 150 lines, first 15 lines
  say what this is. Required shape: frontmatter, title + one-line pitch,
  summary carrying what/why/shape/catch/decided/open/decision-needed,
  what-the-agent-will-build list, document map (file + when to open it),
  numbered next steps. It stands alone: Michael decides from it without
  opening anything else, and no fact that would change the decision is
  dropped from it.
- **Spec files are for a fresh builder** with no memory of this conversation:
  open and close with a back-link to the README; state decisions, then
  rules, then failure cases; tables for enumerable things, a diagram for
  flows/state; shell commands for anything the agent must run; exact paths,
  commands, and numbers (`bun install`, never "install the dependencies").
- **Specify behaviour; do not paste implementations.** Describe what a
  function, table, or endpoint must do — prose, schema, interface shape.
  Whole source files go stale and hide intent. (Decision-rich fragments
  like a state machine may be inlined when prose cannot carry them.)
- No em/en dashes as punctuation in files a person reads; specific beats
  adjective ("900ms, now 40ms"); write from shared context only; if two
  plan documents conflict, record it in decisions and ask which governs —
  never quietly pick one.

## Milestones — sequencing, never slicing

- Each milestone is a vertical slice: a narrow but _complete_ path through
  every layer it touches (schema, logic, UI, tests), ending runnable and
  checkable. Horizontal layer-by-layer lists ("all models, then all APIs,
  then all UI") are how halves get stranded.
- Name dependencies and build order, with the reason ("engine before its UI,
  because debugging a renderer and a transfer engine at once is two bugs").
- Per milestone: tasks as a table with a **done-when gate**, exact commands
  with expected output, and a gate paragraph — what must be true, with
  evidence pasted, before the next milestone starts. Evidence ranked:
  executed journey > measured value > integration test > unit test >
  reading source > someone's claim.
- Mark human-only steps in place, as checklists: record these clips, run
  this `sudo` command (agent has no sudo), approve this download size,
  create this account in your own browser. Never embed credentials, and
  never leave a human step as a surprise mid-milestone.
- The final milestones are always planned at full depth: hardening and
  failure-mode walkthrough, packaging/distribution for every supported
  platform, user-facing docs/help, licences and attributions, upgrade and
  removal/cleanup, and a whole-product acceptance journey from install to
  uninstall with evidence per step. The word "done" stays unavailable
  while any gate item is unmet.

## Completeness audit — before calling any plan done

Run all of these; a plan that fails one is a draft and its status says so.

1. **Later-language grep.** Search the folder for
   `v1|v2|MVP|phase|future|later|eventually|TBD|TODO|stub|placeholder|appropriate|nice to have|post-launch`.
   Disposition every hit: in-scope milestone, out-of-scope boundary with
   reason, or branch-complete open question. Zero undispositioned hits.
2. **Vagueness scan.** No unresolved placeholders; every requirement has a
   testable acceptance condition; every named type/endpoint/table is
   defined somewhere; every task produces inspectable output; no outcome
   without implementable direction ("handle errors appropriately" is a
   defect — define appropriate).
3. **Fresh-agent question inventory.** List every question a builder would
   have to ask. Each becomes a decision, a research result, or a branch —
   or the plan states plainly that it is not finished.
4. **Reverse coverage.** Every ask-table line maps to a file and a milestone
   gate; every milestone traces back to an ask line or a coverage lane.
   Orphan scope and orphan promises both fail.
5. **Coverage matrix re-check.** No blank cells; every exclusion carries its
   boundary reason; every gap carries owner, evidence, criteria, default.
6. **Consistency.** Names, numbers, signatures, and thresholds agree across
   files. Conflicts are recorded in decisions, not silently resolved.
7. **Housekeeping.** README within budget and standing alone; frontmatter
   complete; document map links resolve and describe when to open each
   file; back-links present; status honest. Run the repo's own plan
   checker if it has one (AI-Plans: `bun scripts/planctl.ts check`) —
   using already-installed local tooling only, never installing anything
   to obtain a checker.

## Rationalizations that produce half plans

| Excuse                                                                      | Reality                                                                                                                                                                        |
| --------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| "v1 core now, the rest in v2"                                               | Versioning is deferral. Sequence by dependency in milestones; ship one complete product.                                                                                       |
| "MVP to validate the idea"                                                  | Validation is research or a spike with numeric gates. Do not dress half a product as a whole one — if the product _is_ the test, plan the test completely.                     |
| "We'll figure out the engine during the build"                              | Both branches now, criteria now, spike protocol now. The spike picks a default; it does not invent scope.                                                                      |
| "Final helper per desktop left undecided until validated"                   | Name the candidate matrix, the per-desktop validation fixtures, the criteria, and the fallback (e.g. clipboard mode) per desktop — then validation is execution, not planning. |
| "Packaging deferred to a post-validation phase"                             | Packaging is a milestone in this plan, gated like every other. Unvalidated packaging is listed unmeasured at acceptance, not deleted from scope.                               |
| "This is too big to plan fully now"                                         | That is the Fog list plus branch-complete questions — stated, owned, criteria attached. Size enlarges the plan; it never licences blanks.                                      |
| "Leave it to the implementer"                                               | The implementer is a fresh agent with no memory of you. Anything it must invent is a planning defect (implementer test).                                                       |
| "Estimate says 40 hours, so cut the settings screen"                        | Estimates size work; they do not cut scope. Plan 40 hours of the whole product.                                                                                                |
| "Nice-to-have / future work section"                                        | A parking lot is a deletion with extra steps. In scope with a milestone, out of scope with a boundary reason, or branch — pick one per item.                                   |
| "Hardening later, once it works"                                            | Failure modes are spec'd per component now and gated in milestones; the acceptance journey includes them.                                                                      |
| "Open question: which distros / retention default / sample phrases?" (bare) | A bare question transfers thinking to the builder. Attach owner, evidence, numeric criteria, default, and both branches.                                                       |
| "We can ask the user during the build"                                      | Owner forks are batched now, one card, recommendation first, default for silence. Decisions left dangling block the frontier later.                                            |

## Red flags — the plan is half-assed when you notice

- Any version, phase, MVP, or "later" language surviving the audit grep.
- A coverage lane with no file, no reason, and no owner.
- An open question with no criteria, no default, or no branches.
- `estimated_time` used anywhere as an argument for excluding scope.
- A milestone whose gate is "works" with no command, output, or measurement.
- Human-only steps (downloads, recordings, credentials, sudo) discovered
  mid-plan instead of checklisted in place.
- Research claims with no source, or sizes/prices quoted from memory.
- A README that teases instead of carrying the whole picture in brief.

## Boundaries planning does not override

- **Ask-gated execution stays ask-gated:** dev servers, builds, deploys,
  installs, and downloads (announce the exact measured size and get a
  go-ahead before any large one; never let plan depth become a reason to
  start a spike). Planning specifies these steps completely; running them
  waits for the owner.
- Credentials never appear in a plan, a browser automation, or a report.
  Human steps that need them are checklists for the owner's own browser.
- Redact secrets from every quoted output; voice recordings and personal
  data are fixtures kept out of git, named as such in the plan.
- Follow the repo's working agreement on commits and status: a planner
  does not commit, publish, or delete plans unless the repo workflow or
  the user asks. Plans move to archive; they are not deleted.
- One-way doors in the _product_ (data deletion, public launch, schema
  others depend on) are confirmed with the owner as numbered decisions —
  planned in full either way, with the fallback branch written.

## Optional companions

Load when installed; the audit above stands without them, and none may be
claimed to have run when it did not. `whole-product` for product-scale
coverage · `writing-design-docs` for proposal anatomy ·
`writing-plans`/`planner` for task sizing and research discipline ·
`wayfinder` for fog across many sessions · `to-spec`/`to-tickets` for
stories and slicing · `executive-loop`/`discretion` for decide-or-ask ·
`write-plainly` for the human README · `research`/`deep-research` for
verified facts. `references/sources.md` maps every rule to its source,
including the AI-Plans corpus evidence (`plans/portage`, `plans/patter`,
`plans/_template`, the repo `AGENTS.md` and `instructions-template.md`).
Install commands and verified links for these companions:
`COMPANIONS.md` in the skill-dump repo
(https://github.com/Michael-Obele/skill-dump/blob/main/COMPANIONS.md);
every companion there is optional, and several are local-only to the
author's machine until published.

## Templates

Coverage matrix (one row per lane, per surface group):

```markdown
| Lane          | Covered in                      | Excluded because                                      | Gap + resolution (owner, evidence, criteria, default)                                            |
| ------------- | ------------------------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------------------------ |
| States        | ux.md §2                        | —                                                     | —                                                                                                |
| Operations    | —                               | single-user local tool; no server, nothing to operate | —                                                                                                |
| Engine choice | architecture.md §4, spike.md S1 | —                                                     | owner: spike S1; evidence: sets A–F WER; criteria: lowest WER ≤800 MB; default: smaller download |
```

Milestone gate row:

```markdown
| #   | Milestone        | Done when (gate)                                                                                                   |
| --- | ---------------- | ------------------------------------------------------------------------------------------------------------------ |
| M3  | <vertical slice> | `<exact command>` exits 0; <measured value> recorded in decisions.md; <failure case> demonstrated, evidence pasted |
```

Spike gate block:

```markdown
**Gate G# (<decision it settles>):** <numeric thresholds + tie-break>.
Report states: <required tables>. Unmeasured: <named, never upgraded>.
Fallback if failed: <planned branch, decisions.md D#> — stop and report, do not improvise.
```
