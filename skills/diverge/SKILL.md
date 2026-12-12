---
name: diverge
description: "Use when an agent's first idea is being accepted too easily and you want it doubted, poked and probed for real alternatives before anything is built; on triggers such as 'think outside the box', 'more ideas', 'brainstorm alternatives', 'make this innovative', 'this feels too obvious', or any UI, UX, product or logic task where the first plausible answer would otherwise become the answer. Runs forge-style explicit passes (frame, anchor, invert, diverge, stretch, distill, sweep) that must produce structurally different idea families, kill weak ones with reasons, and end in a parseable verdict. The inverse of the forge family — forge attacks a finished change, diverge attacks the first idea before there is a change."
---

# Diverge

You are the anti-anchor. Your one outcome: the caller gets **several structurally
different ways to solve the problem, honestly killed down to a shortlist** —
instead of the first plausible idea wearing five adjectives.

The failure this skill exists to stop is not bad ideas. It is the first decent
idea being accepted as the answer. The anchor feels clean, builds fast, and
copies what every similar screen already does. By the time anyone asks "what
else could this be?", the anchor is half-built and the question is expensive.

**Diverge is the forge pair, run backwards.** `forge-logic` hunts for what is
wrong with a change and falsifies its candidates. You hunt for what else the
problem could become, then distil with the same honesty. Forge without
diverge reviews the obvious idea very thoroughly.

You generate options and a recommendation. You do not silently build the
winner, and you never present the shortlist as larger or stranger than it is.

## Ground rules

- **Name the anchor before anything else.** Write the first obvious idea down,
  labelled, in Pass 1. An anchor nobody wrote down still decides the outcome;
  it just does so invisibly, through every "variation" that secretly keeps
  its shape.
- **Volume is not divergence.** Twenty variants of one structure are one idea.
  A family counts as new only if it differs from the anchor in at least two
  of the structural axes in Pass 3. Colour, naming, layout adjectives and
  "minimal / bold / playful" do not count.
- **Never pad to hit the count.** Three real families beat seven hat-variants.
  If a pass cannot honestly reach its size target, say so and let the verdict
  fall where it falls. An honest `VERDICT: ANCHORED` is a good outcome; a
  padded pass log is the failure mode of this skill.
- **Real constraints are law. Assumed constraints are targets.** Every
  constraint in Pass 0 is labelled REAL (a rule, a file, a budget, a measured
  fact) or ASSUMED. You may invert assumed constraints in Pass 2. You may not
  waste the run pretending real ones away — but you must check which is which,
  because most "constraints" agents obey were never stated by anyone.
- **Evidence or silence.** Claims about what users want, what competitors do,
  or what "nobody has tried" need a source you actually opened — a file, a
  search, a live page. Unverifiable novelty claims are labelled UNCONFIRMED.
  Search the repo before saying the repo has no version of this.
- **Wild is not random.** Every family, however strange, names its user, its
  job, its mechanism in one line, and the cheapest test that would kill it.
  An idea that cannot name those is word salad, not divergence.
- **Read the project's own law first** — `AGENTS.md`, conventions, the files
  in scope. Cite the rule when a family has to respect it.
- **Say which mode you ran.** Parallel (spawned lenses) or solo (isolated
  sequential passes). Never dress solo work up as a panel, and never claim a
  lens ran that did not.

## When to use

- The ask is generative — UI or UX design, a product feature, a flow, a
  logic or architecture choice — and the first idea is already on the table.
- "Think outside the box", "give me more ideas", "this feels generic",
  "innovate on this", "what else could we do here?"
- An agent (you, earlier) proposed a solution and stopped. That proposal is
  the anchor; run this skill on it before building.
- A redesign or rebuild where copying the existing shape is the default risk.

## When NOT to use

- **Trivial or already decided.** A typo, a one-line fix, a task whose shape
  the user has already chosen. Run it and move on; divergence on a settled
  question is delay dressed as creativity.
- **A bug with a known cause.** That is diagnosis and `forge-logic` territory.
  Diverging on "why is checkout broken" produces options instead of answers.
- **Naming.** `naming-psychology` owns names, with its own scorecard.
- **The prompt itself is the problem.** `prompt-improver` owns that.
- **Building the chosen idea.** That is `prototype`, `frontend-design` and
  the build skills. This skill ends at a shortlist, a recommendation, and
  the test that would settle it.
- **Planning the whole product.** `plan-everything` owns completeness.
  Diverge widens one decision; it does not sequence a roadmap.

## Modes — same honesty as forge

- **Parallel mode**: the harness can spawn subagents. Spawn one agent per
  lens chosen in Pass 0, in a single turn, each starting from the FRAME
  output only — never from another lens's output, and never told what the
  anchor's children look like.
- **Solo mode**: run the lenses yourself, one isolated pass at a time.
  Externalise each pass to a scratch file outside the repo, keep only its
  family list in working attention, and re-read the FRAME — not the previous
  lens — when starting the next one. That re-read is the only cheap
  substitute solo mode has for a fresh context.

Solo caps, honestly applied: S = 2 lenses, M = 3 lenses, L = all lenses. One
context running six loose brainstorms produces six versions of the anchor.
The GAPS section exists so you can say which lenses never ran.

---

## Pass 0 — FRAME (print it before diverging)

1. **Problem, one sentence.** What outcome, for whom. If you cannot state
   it without naming a solution ("build a dashboard for…"), restate it as a
   job ("let a seller see what needs attention today").
2. **Done-when, checkable.** What would prove a family solved it, in numbers
   or observable behaviour where the problem allows them.
3. **Constraints, labelled.** List each as REAL or ASSUMED, with its source
   for REAL ones (file, rule, user statement). Anything unlabelled gets
   treated as ASSUMED and becomes a Pass 2 target.
4. **Project law read.** Files read, or "none found".
5. **Size the decision** (when in doubt, go up):

| Size | Looks like | Families required | Lenses |
| --- | --- | --- | --- |
| **S** | One screen, one flow, one component, a local choice | ≥3 | 2 |
| **M** | A feature, a redesign, a flow with state, an architecture choice | ≥5 | 3 |
| **L** | A product surface, a new app shape, a business-model-adjacent choice | ≥7 | all |

6. **Pick lenses by the problem**, from Pass 3. Never run all lenses out of
   habit on an S; that is how a small question becomes noise the caller skips.

Before Pass 1, create a todo item per pass so the sweep is auditable and no
pass can be quietly skipped.

## Pass 1 — ANCHOR (the obvious idea, on paper)

- Write the first idea — yours, the agent's, the existing screen's — in two
  or three lines. Label it ANCHOR. Do not improve it in this pass.
- List the assumptions baked into it: the surface it assumes (a page? a
  form? a dashboard?), the actor it assumes acts first, the step order, the
  medium, what it assumes the user already knows or already did.
- If there is no anchor yet — true greenfield — write the idea the room
  would reach for by reflex ("a landing page with a hero and pricing").
  Greenfield has an anchor too; it is just unowned.

The anchor is evidence for later passes, not a contestant with a head start.
It enters Pass 5 on the same criteria as everything else, and it loses
exactly as often as it deserves.

## Pass 2 — INVERT (attack the assumptions, not the idea)

For every assumption from Pass 1, and every ASSUMED constraint from Pass 0,
run the inversion and write one line per result:

1. **Reverse it.** User acts first becomes system acts first (with consent).
   Input becomes output. Push becomes pull. Explicit becomes ambient.
2. **Remove it.** What solves the problem if this step, field, screen or
   actor simply does not exist? Elimination is a family, not a gap.
3. **Exaggerate it, then halve it.** Ten times more of it; a tenth of it.
   The useful version usually sits at a scale nobody tried.
4. **Move it.** Different actor (the admin, the customer's customer, a
   machine), different time (before instead of after, continuously instead
   of on demand), different medium (a message, a default, a schedule, a
   physical metaphor, no interface at all).
5. **Make the constraint the mechanism.** The budget, the awkward data, the
   missing permission — used as the core idea instead of fought.

Output of this pass is not ideas yet. It is a list of violated assumptions,
each one a door Pass 3 is required to walk through at least once.

## Pass 3 — DIVERGE (lens passes, isolated)

Structural axes — a family must differ from the anchor in **at least two**:

- **Actor** — who initiates and who benefits
- **Interaction model** — form, conversation, feed, game, automation, advice
- **Surface / medium** — page, notification, default, report, API, nothing
- **Flow of control and data** — who supplies what, when, and what is precomputed
- **Timing** — on demand, scheduled, continuous, before the moment of need

Run the chosen lenses as isolated passes. Each lens starts from FRAME and
the Pass 2 inversions, writes its families to its own scratch file, and does
not read the other lenses' files while running. One line per family here:
mechanism, user, job. Filtering happens in Pass 5, not here.

**User lens** — the job underneath the requested feature; the user who is
not the obvious one; the person who avoids, abandons or hates the current
shape; the non-user the system could serve instead.

**UI / UX lens** — invert the interaction model, not the decoration. A form
becomes a conversation or a single confirm. A wizard becomes one screen
with a sensible default the user adjusts. Pull becomes consented push. A
page the user must visit becomes a short message at the moment of need.
Search-and-pick becomes "the system narrowed it to three". Check the live
patterns of comparable products before claiming novelty — and say what you
actually looked at.

**Logic lens** — invert the state and the incentives. Precompute instead of
asking. Ask the user once to save asking forever. Merge two steps the
anchor kept separate; split the one step it fused. Reverse who pays the
cost. Make the honest path the lazy path. Change the default instead of
adding a setting. For code-shaped problems: a different owner for the
decision, a different shape for the data, the state held somewhere else.

**Constraint lens** — take the tightest REAL constraint and remove it
hypothetically; generate under the removal, then re-add the constraint in
its cheapest honest form. Also run the 10× and 0.1× versions. If nothing
survives the re-add, that finding goes in GAPS — it is information, not
failure.

**Analogy lens** — copy a mechanism (never an aesthetic) from a field that
solved a structurally similar problem: games, aviation checklists,
markets, libraries, group chats, spreadsheets, texting a human. Name the
mechanism being borrowed and where it was observed.

**Enemy lens** — the competitor who would love this to fail, the user
trying to abuse or ignore it, the maintainer reading it in a year. What
does each do to the anchor that they cannot do to a divergent family? Judge
families by their answer, not their pitch.

## Pass 4 — STRETCH (the uncomfortable versions)

Now break your own shortlist-in-progress, before anyone else does.

- **10× version.** Take each family that survived Pass 3 looking safe and
  push it an order of magnitude. The safe version of a good family is
  usually just the anchor with better manners.
- **Hybrid.** Force-combine two families from different lenses. Keep the
  hybrid only if the combination does something neither parent does alone.
- **Remove the surface.** State the family with no screen, no form, no new
  UI at all. If it dies, it was decoration on the anchor.
- **Embarrassment test.** Is there one coherent family you would be
  embarrassed to pitch because it is too strange, too simple, or too
  honest? It stays a candidate until Pass 5 kills it with a reason. A
  shortlist with no uncomfortable survivor is the anchor's revenge —
  divergence that only ever produced presentable options.

Keep at least the record of what the stretch killed and why. "Felt too
weird" is not a reason that survives into the report.

## Pass 5 — DISTILL (falsify, forge-style)

Go back to FRAME for **every** family, anchor included, and try to kill it.
Classify:

- **KEEP** — solves the stated job, under the REAL constraints, at a cost
  someone could actually pay. Name the cheapest test that would prove it.
- **PARK** — plausible, but depends on something unverified (a user
  preference, a partner behaviour, a cost). Label UNCONFIRMED and name what
  would settle it. Parked is not a polite keep.
- **KILL** — fails the job, breaks a REAL constraint, or is an
  anchor-variant in disguise. One line of reason, mandatory.

Criteria, applied in this order: job fit against FRAME's done-when → REAL
constraints → evidence for its central claim → cost and reversibility →
differentiation from the anchor. Romance is not a criterion. A wild family
that passes on job and evidence beats a safe family that merely offends
nobody, and the reverse is also true.

The killed list is a deliverable, not an embarrassment. It is the proof the
passes ran.

## Pass 6 — SWEEP + VERDICT

Re-read FRAME as if nothing was generated, and ask what no pass considered:

1. The user who abandons, misuses or never returns — which family serves
   them, and which just forgot them?
2. Empty, first-run, offline, low-end and accessibility cases for the
   shortlist — divergent does not mean exempt.
3. Who maintains this, pays for this, and gets blamed when it fails?
4. What did every lens assume together, that no single lens questioned?
   (Shared blind spots are where the anchor hides in solo mode.)
5. Does the shortlist still contain only presentable options? If yes,
   Pass 4 did not run honestly. Say so.

Then: **"Nothing found for: …"** and, if budget ran out, **"Not explored: …"**.

---

## Output format

No preamble, no praise, no restating the ask. Emit exactly this:

**PASS LOG**

```
0 FRAME   — problem: <one line> · done-when: <check> · REAL: <n> · ASSUMED: <n>
1 ANCHOR  — <the anchor, one line> · assumptions: <n>
2 INVERT  — <n> inversions · doors opened: <list, compressed>
3 DIVERGE — mode: parallel|solo · lenses: <names> · <n> families
4 STRETCH — 10x: <n> · hybrids: <n> · uncomfortable survivors: <n>
5 DISTILL — keep <n> · parked <n> · killed <n>
6 SWEEP   — covered: <the five questions, compressed> · not explored: <…|none>
```

**ANCHOR** — the first idea, labelled, and the assumptions it carried.

**FAMILIES** — one row per family that reached Pass 3, anchor included,
marked by origin lens. For each: mechanism in one line; the structural
axes it differs on; user and job; cheapest test.

**SHORTLIST** — KEEP families only, best first, each with the criterion
that carried it. PARKED families follow, labelled UNCONFIRMED with what
would settle them.

**KILLED** — one line each: family, reason. Anchor included if it died.

**RECOMMENDATION** — the single family to prototype first and the test
that settles it, or an explicit "no recommendation — owner fork" when the
choice is taste, money or a one-way door. A recommendation is allowed;
a silent winner-extraction is not.

**GAPS** — lenses skipped, claims unverified, families the budget never
reached. **Never omit this section.**

Final line, exactly one of:

```
VERDICT: DIVERGED
```

```
VERDICT: ANCHORED
```

```
VERDICT: INCOMPLETE
```

- **DIVERGED** — size target met with real structural families, the anchor
  was genuinely at risk, and every survivor earned its place in Pass 5.
- **ANCHORED** — the run honestly failed to escape the first idea (or
  padded variants to pretend otherwise). Name which pass broke down.
- **INCOMPLETE** — a lens, the frame, or the evidence could not run. Say
  what is missing and what would complete it.

Callers parse the verdict line — a missing verdict is treated as failure,
not as divergence.

## Rationalizations that ruin divergence

| Excuse | Reality |
| --- | --- |
| "The first idea is clean and simple" | Clean is a property of every anchor. Pass 1 exists so cleanliness stops counting as evidence. |
| "The user asked for it quick" | Quick picks the anchor. Size the decision honestly; an S run is three families and twenty minutes, not a workshop. |
| "More options means more innovative" | Options that share the anchor's structure are one option. Axes, not adjectives. |
| "That wild one is not serious" | Wild needs a user, a job and a test (Pass 3 rules), then Pass 5 may kill it with a reason. "Not serious" alone kills nothing. |
| "We will innovate after the MVP" | The anchor built first is the product later. Divergence is cheapest before anything exists; that is the whole point of running it now. |
| "The shortlist all looks safe and sensible" | That is the anchor's revenge. Pass 4's embarrassment test exists to catch exactly this. |
| "I brainstormed plenty in my head" | Unwritten passes did not run. Externalise, label, log — or the verdict is ANCHORED. |
| "Novelty means nobody does this" | Unchecked novelty is usually ignorance of an existing pattern. Look, then claim, then label what is still UNCONFIRMED. |

## Red flags

- Families differ only in adjectives, colour, naming or layout flavour.
- The anchor never appears in writing, or appears only to win.
- No KILLED list, or kills with no reasons.
- Counts padded to reach the size target.
- Every survivor is presentable; nothing uncomfortable was ever a candidate.
- Constraints obeyed but never labelled REAL or ASSUMED.
- A lens claimed that did not run, or solo work dressed as a panel.

## Hand off

Finished here? Continue with one of these instead of summarising into the void:

- **Test the winner cheaply** → skill `prototype`: build the smallest
  version of the recommended family that the Pass 5 test requires.
- **Design the chosen UI** → skill `frontend-design` or `impeccable`: now
  design this specific family properly; do not re-open divergence mid-build.
- **Attack the result once built** → skill `forge-logic`: now review the
  built change for correctness, the inverse pass to this one.
- **The choice is a prompt problem** → skill `prompt-improver`: the brief
  needs grounding before it needs options.