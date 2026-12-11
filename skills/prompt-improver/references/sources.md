# Sources — where each rule in `prompt-improver` came from

The request: help people, including engineers, who are bad at prompting or
too lazy to prompt well. The user named one skill they liked —
[Swip](https://www.skillsdirectory.com/skills/gstbdstudio-swip)
(`gstbdstudio/swip`, read in full 2026-12-10) — and asked for ours to be
different. This file maps what was taken from each source and where this
skill deliberately departs from Swip.

## Table of contents

- The map
- How ours differs from Swip (the skill the user liked)
- Conflicts reconciled

## The map

| Source                                               | Taken into `prompt-improver`                                                                                                                                                                                                                                                                                                                                                        |
| ---------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `gstbdstudio/swip` (liked reference)                 | Rewrite-then-execute in the same session; match the user's language; brevity as a virtue (do not inflate); a hard cap on clarifying questions; revise from feedback instead of restarting                                                                                                                                                                                           |
| `github/awesome-copilot` `prompt-optimizer`          | Paste-mode discipline: no inline placeholders — bake real content in, or make the prompt itself ask for inputs next turn; one copy-paste block as the deliverable; explain the _why_ behind instructions; positive framing; literal scope ("every section, not just the first"); examples for format; a self-check line for high-stakes outputs; structure proportional to the task |
| `joshuadavidthomas/agent-skills` `improving-prompts` | Diagnose the concrete failure before changing anything; preserve what already works (do not restructure for the sake of it); changes tied to a named problem, shown before/after in coach mode. Used for the system-prompt route (`AGENTS.md`, `CLAUDE.md`, skill files)                                                                                                            |
| `executive-loop`                                     | Look before you ask: frame the request, source context just in time, external checks over self-critique. Grounding a rewrite in the actual repo/files instead of inventing context                                                                                                                                                                                                  |
| `discretion`                                         | The decide-or-ask gate and ladder: silent decide / act-and-tell as defaults; one batched card with recommendation + default-for-silence for genuine forks; never drip questions; never ask twice                                                                                                                                                                                    |
| `grilling` (bound, not copied)                       | Frontier thinking borrowed at one-shot scale only: ask the whole first frontier in one card. Its rounds-until-empty loop is the opposite of lazy-user friendly and is explicitly not used                                                                                                                                                                                           |
| `to-questionnaire`                                   | Gap-first questioning: when a question is unavoidable, aim it at the knowledge gap, most important first, one idea per question                                                                                                                                                                                                                                                     |
| `whole-product`                                      | Intent confirmation: when the ask is thin, state your reading in one card and let one correction settle it. Ask table discipline                                                                                                                                                                                                                                                    |
| `plan-everything` (this repo)                        | Completeness fields baked into every rewrite: goal, context, constraints/non-goals, done-when checkable criteria, verification step. Audit mindset: no TBD-shaped holes                                                                                                                                                                                                             |
| `nonstop-build` (this repo)                          | Execution discipline embedded into coding-agent rewrites: look facts up instead of asking, do not stop at an MVP or a progress summary, verify with a named command and read the output                                                                                                                                                                                             |
| `write-plainly` (this repo)                          | Plain words in everything the user reads; match their language and voice                                                                                                                                                                                                                                                                                                            |
| Baoyu image skills (local)                           | Boundary: image-generation prompts already have dedicated improvers locally; this skill routes those there when present instead of duplicating them                                                                                                                                                                                                                                 |

## How ours differs from Swip

Swip (`gstbdstudio/swip`) is a good small skill: rewrite a messy prompt into
an Act-as role brief in light or complex mode, confirm with the user, then
execute. Ours differs on purpose in five structural ways:

| Axis             | Swip                                                                                     | `prompt-improver`                                                                                                                                                                                                                |
| ---------------- | ---------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Modes            | Length: `light` (short) vs `complex` (full)                                              | Destination: `run` (rewrite + execute here), `paste` (portable prompt for any agent), `coach` (rewrite + explained changes). Length is auto-sized by task complexity; the user never picks a mode unprompted                     |
| Confirmation     | Mandatory gate: never execute until the user confirms the rewritten brief                | No confirm gate in `run` mode: act-and-tell with assumptions listed. Confirmation only for genuine one-way forks or when the user asked for rewrite-only                                                                         |
| Grounding        | Context-free: the rewrite comes from the prompt text alone, filled with a chosen persona | Environment-grounded: reads the repo, its `AGENTS.md`/conventions, and relevant files first, and embeds exact paths, commands, stack, and verification steps in the rewrite. Persona is an optional spice, not the structure     |
| Diagnosis        | Clarify with 1–3 questions when too vague to pick a role                                 | Diagnose first (≤3 missing-piece bullets, no lecture), look up every fact that can be looked up, ask at most one batched card and only for owner forks                                                                           |
| Paste discipline | Brief is chat markdown between the agent and this user                                   | `paste` mode ships one copy-paste block with zero inline placeholders (bake content in, or have the target model ask next turn), plus a separate short fill-list outside the block when 1–3 things genuinely remain for the user |

Tone also differs deliberately: Swip is casually self-deprecating with an
Indonesian `gue` narrator rule specific to its author. Ours is plain and
respectful in the user's own language and register — no shaming framing,
no lecture, no prompting theory dump. The user's own words ("I'm bad at
prompting") are triggers, never labels echoed back at them.

## Conflicts reconciled

- **`prompt-optimizer` says “no placeholders, ever”; grounding sometimes
  leaves 1–3 genuine unknowns** (a product name, a deadline). Reconciled:
  the prompt block itself never contains blanks; unknowns become either
  defaults chosen from context (stated), a next-turn ask written into the
  prompt, or a fill-list _outside_ the block (paste mode only).
- **`improving-prompts` says “ask for a concrete issue before touching a
  system prompt”; lazy users hate questions.** Scoped routing resolves it:
  the diagnose-first gate applies to existing system prompts
  (`AGENTS.md`, skill files), where blind rewrites cause real damage. For
  one-shot task prompts, diagnosis is internal and defaults carry the load.
- **`grilling` wants rounds until the frontier is empty; lazy users will
  not answer round two.** One card maximum, recommended answers attached,
  default-for-silence — the frontier concept at one-shot scale.
- **Teach vs do not lecture.** Coach material is capped: a ≤3-bullet
  diagnosis before the rewrite and an optional one-line pattern note after.
  The deliverable is always the improved prompt or the executed work, never
  a lesson.
- **Preserve the user's voice vs add structure.** Paste-mode rewrites keep
  the user's examples, wording, and language where they work; structure is
  added around them, not over them.
