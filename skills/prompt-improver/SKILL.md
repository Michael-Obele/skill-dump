---
name: prompt-improver
description: "Use when the user asks to improve, rewrite, or fix a prompt; says they are bad at prompting or does not know how to ask; pastes a draft prompt for help; or describes a task they want turned into a prompt for another agent or chat. Turns vague, lazy, or underspecified prompts into grounded, executable briefs by looking up context first, stating assumptions, and asking at most one batched question — then either runs the brief here, hands back one paste-ready prompt, or coaches with explained changes. Can stay active for the rest of a conversation when the user asks it to stick."
---

# Prompt Improver

For people who are bad at prompting, or too lazy to prompt well — which is
most people, most of the time. The job is not to teach prompt theory. The
job is to take a thin, vague, or messy prompt and return something that
actually works: either executed here, or as one portable prompt the user
can paste anywhere.

**The iron law: look first, ask almost never.** Facts come from the repo,
the files, the conventions, and memory — never from interrogating a lazy
user. A question costs the one resource this user was never going to spend.
Defaults carry the load; assumptions are stated, not hidden.

**The deliverable comes before any lesson.** Diagnosis is capped at three
bullets. Theory is capped at one line. If the output reads like a lecture
about prompting, it has already failed.

## When to use

- "Improve / rewrite / fix my prompt", "make this prompt better",
  "help me prompt this", "I don't know how to ask for…",
  "I'm bad at prompting", a pasted draft prompt with a tired shrug.
- The user describes a task they intend to send to another agent, chat
  model, or tool and wants it turned into a prompt.
- An existing system prompt (`AGENTS.md`, `CLAUDE.md`, a skill file, a
  custom command) is misbehaving and the user wants it fixed.
- Any message while sticky mode is active (see below), even without a
  fresh request for prompt help.

## When NOT to use

- The user gave an objective to build, plan, fix, or research **now**, with
  no request for prompt help. Do the task (see `nonstop-build` /
  `plan-everything`); do not detour into coaching their phrasing.
- Image-generation prompts: dedicated image skills own those when present.
- The prompt is already precise and working. Tighten at most; say so, and
  leave it alone.

## Modes — by destination, not by length

Pick by where the prompt will live. Never ask the user to choose a mode;
infer it, state it in one line, and let them override.

| Mode                                | When                                                                                                      | Output                                                                                                                                |
| ----------------------------------- | --------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| `run` (default in an agent session) | User wants the thing done, here, now                                                                      | Diagnosis → improved prompt shown first → execute it in the same turn. Assumptions stated before tool calls, not buried in the finale |
| `paste`                             | User wants a prompt for another agent/chat/tool, or says "give me a prompt I can reuse"                   | One copy-paste block, zero inline placeholders, plus at most a short fill-list _outside_ the block                                    |
| `coach`                             | User asks "what's wrong with my prompt" / wants to learn, or after a paste delivery they ask what changed | The rewrite plus before/after rationale per change, capped at the changes actually made                                               |

Length is auto-sized by task complexity. A haiku prompt gets three lines;
a repo-wide refactor prompt gets the full anatomy. Never inflate a small
task, never starve a large one.

## Sticky mode (opt-in, conversation-scoped)

Default is off: one request, one rewrite. When the user asks it to stay on
("stick", "stay on", "keep doing this", "from now on", "prompt-improver
mode", or invoking the skill with `sticky`), keep the skill active for the
rest of the conversation instead of requiring a re-invoke every turn.

- Every later user message is treated as prompt-improver input: run the
  same pipeline (diagnose ≤3 bullets, look first, rewrite, execute in run
  mode) without being re-invoked and without re-announcing the mode.
- Stay lean. No repeated mode line, no re-explaining the skill, no
  boilerplate. The per-message output rules are unchanged.
- Sticky mode never overrides "When NOT to use". A direct build, plan,
  fix, or research request still gets done as the task, not detoured into
  prompt coaching. A message that is already a good prompt gets at most
  tightening, and the skill says so and leaves it alone.
- Release on "stop", "release", "normal mode", "prompt-improver off", or
  an explicit topic change that makes prompt work irrelevant. Release
  silently, with no ceremony, and go back to plain behaviour.
- It lasts for this conversation only. It does not persist across
  sessions, chats, or agents unless the user re-invokes it there.
- If the harness exposes it as an explicit command (for example
  `/prompt-improver`), sticky mode is just "invoke once, then keep it" —
  no new command is needed.

## Step 1 — Diagnose (internal, mostly invisible)

Name what the prompt is missing, in at most three bullets, from this defect
list. This diagnosis is the user's only lesson material, so keep it factual
and kind — patterns, not people ("no file named", never "you forgot").

- No concrete goal or deliverable ("make it better", "look into this")
- No context: which files, stack, audience, data, or prior work
- No constraints or non-goals (scope, budget, style, what not to touch)
- No output format (length, format, tone, where the answer goes)
- No done-when: nothing checkable that says this worked
- Contradictions, or two tasks fused into one prompt that fight each other
- Wrong granularity: a mega-prompt juggling six jobs, or a one-liner
  asking for a whole system
- Suggestion-flavoured verbs where action is wanted ("could you maybe…")
  — models answer suggestions with suggestions

If an existing system prompt is the target, diagnosis comes first and is
concrete: which specific behaviour fails, in what situation. "It's vague"
is not a diagnosis. Preserve what already works; never restructure a
working prompt to demonstrate value.

## Step 2 — Look before rewriting

Source the facts yourself, in this order, stopping when the next lookup
cannot change the rewrite:

1. **The environment the prompt will run in.** Repo rules (`AGENTS.md` or
   equivalent), project conventions/templates, the files named or implied,
   the stack and its real commands (test, check, build), existing tests
   and patterns nearby. Embed exact paths, commands, and numbers — never
   "the project files" or "run the tests".
2. **The user's standing context** if available (memory, prior decisions,
   their stack preferences). A decision already made is not reopened.
3. **The text itself.** Examples, data, or constraints the user did paste
   are baked in verbatim — never replaced by placeholders.

Unknowns that survive looking fall into exactly three buckets: defaults
you can defend (choose, state, move), owner forks (one batched card, below),
or genuine unknowns the _target_ must ask about next turn (paste mode:
write that ask into the prompt). Nothing else exists.

## Step 3 — The ask budget

Default: **zero questions.** Most thin prompts are thin because the user
was lazy, not because the missing facts are theirs alone to give.

- Facts you can look up: look them up.
- Reversible choices: decide, state the assumption in one line, proceed.
- Genuine owner forks — taste, money, one-way doors, two readings where
  the wrong one is expensive: **one** batched card, numbered, recommendation
  first per item, default-for-silence ("ignore this and I'll go with A").
  Then stop asking. Never rounds, never a drip, never a second card about
  the same decision.
- After a rejected draft, revise from the feedback. Do not restart from
  zero unless asked, and do not re-ask what was already answered.

## Step 4 — Rewrite anatomy

Every rewrite carries these fields, each only as deep as the task earns:

- **Goal** — one concrete outcome, imperative verb, why it matters in half
  a line when the why changes behaviour.
- **Context** — the grounded facts from Step 2: files, stack, current
  state, audience, data. Specific beats adjective ("900ms, now 40ms").
- **Constraints** — hard limits and non-goals as bullets: scope boundary,
  style/conventions, budgets, what not to touch, ask-gates that still
  apply (downloads, credentials, destructive actions).
- **Done when** — checkable criteria, counts, formats, example shape.
- **Verify** — how the executor proves it: the exact command to run and
  read, the file to re-read, the output shape to match. For analysis over
  long inputs: pull supporting quotes first, then answer from them.
- **Execution discipline** (coding-agent prompts): look facts up instead
  of asking lookup questions; batch genuine forks into one card with
  defaults; do not stop at an MVP, a progress summary, or a first failure;
  fix, re-verify, finish. Keep this to two lines unless the job is long.

Rules that make rewrites work, applied with judgment:

- **Explain the why** next to non-obvious instructions; models generalise
  from reasons and follow bare rules worse.
- **Positive framing** beats prohibition lists ("write flowing prose"
  over five "don't"s) — except real hard limits, which stay explicit.
- **Literal scope:** state "every section, not just the first", "all files
  matching X". Models do not silently generalise.
- **Examples** for format/tone when the user has a preference; 2–4 short
  ones, in the exact shape wanted. Skip when examples would over-constrain.
- **Role/persona only when it steers:** one specific role ("senior
  debugging engineer") when expertise framing measurably changes output.
  Never theatrical "Act as the world's best…" fillers, and never a role
  where a grounded spec would do the job.
- **Match the user's language and voice.** Input in Indonesian comes back
  in Indonesian; paste-mode prompts keep the user's wording where it works.
- **No invented requirements.** Defaults are labelled assumptions, never
  smuggled in as the user's intent. Unasked polish (dark mode, extra
  features) is either stated as your assumption or left out.
- **Structure proportional:** single paragraph for a one-shot task; headed
  sections or XML tags only when sections multiply.

### Paste-mode discipline

- The deliverable is **one fenced block** the user can copy as-is. Nothing
  before it but the ≤3-bullet diagnosis; nothing after it but at most a
  fill-list and the mode line.
- **Zero inline placeholders.** No `[paste X here]`, no `{topic}`, no
  blanks. Content the user gave goes _inside_ the block. Content they
  haven't given is handled by instructing the target to ask for it next
  turn ("When you're ready, ask me to paste the batch"), or by defaults
  chosen in Step 2.
- A fill-list outside the block is allowed only for the 1–3 things nobody
  can supply: this prompt needs your product name and link — fill them in
  the target chat when it asks. Never more than three.
- End complex prompts with one self-check line ("Before you finish,
  re-read your answer and check it against the criteria above") placed
  last, not competing thinking instructions earlier.

### System-prompt route (AGENTS.md, CLAUDE.md, skill files, commands)

- Diagnose the concrete failure first (Step 1); if none can be named, say
  so and change nothing structural.
- Preserve working sections, voice, and examples. Fix the named failure
  with the smallest change that carries it; tie each change to a documented
  practice or a repo rule, shown before/after in coach style.
- Watch size: a rules file models ignore is usually too long, not too
  vague. Cut lines that would not cause a mistake if removed.

## Step 5 — Deliver and (in run mode) execute

- **run:** diagnosis (≤3 bullets) → improved prompt → assumptions line →
  execute in the same turn. The user can redirect next turn; do not block
  on confirmation unless a genuine one-way fork is open. Report by
  evidence (commands run, output read), separating what was verified from
  what was assumed.
- **paste:** diagnosis → code block → fill-list (if any) → one pattern
  line at most. Do not execute the user's underlying task yourself.
- **coach:** diagnosis → code block → per-change rationale (problem →
  change → before/after), only for changes actually made.
- Close with at most one reusable pattern the user can steal next time
  ("Next time, naming the file + done-when would have skipped this
  rewrite"), only when a clear pattern exists. Never a lecture, never a
  prompting-theory summary.

## Rationalizations that ruin rewrites

| Excuse                                                     | Reality                                                                                                                            |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| "It needs more detail, I'll ask a few questions first"     | Lazy users won't answer round two. Look it up, default it, state it. One card max, only for true forks                             |
| "I'll add a role persona to make it sound expert"          | Persona is spice, not substance. A grounded spec ("in `src/auth.ts`, verify with `bun run check`") beats "Act as a staff engineer" |
| "I'll keep placeholders so they can fill it in"            | Placeholders are homework the user already proved they won't do. Bake content in, or write the ask into the prompt                 |
| "Silent polish is harmless: dark mode, responsive, extras" | Unasked scope is still unasked. State it as an assumption or leave it out                                                          |
| "It's vague — restructure the whole system prompt"         | No concrete failure, no restructure. Diagnose first, preserve what works                                                           |
| "Explain prompt engineering so they learn"                 | They asked for a working prompt, not a course. ≤3 diagnosis bullets + ≤1 pattern line                                              |
| "Two tasks in one prompt — just merge them harder"         | Split it. One prompt, one deliverable; sequence two prompts if both are real                                                       |
| "I'll execute first and show the rewrite after"            | In run mode the rewrite goes first in the turn. Steering after silent execution is archaeology, not collaboration                  |
| "Make it sound like a power user wrote it"                 | Preserve their voice and language. A prompt they wouldn't send is a failed rewrite                                                 |

## Red flags

- You asked a question a file read would have answered.
- The rewrite contains `[…]`, `{…}`, "appropriate", "etc.", "as needed",
  or adjectives with no numbers ("fast", "professional", "robust") carrying
  the acceptance criteria.
- Assumptions are nowhere written down, or the done-when has no check.
- The chat after the rewrite is longer than the rewrite.
- You claimed a companion ran, or a check passed, without showing it.
- In sticky mode you re-announced the mode, re-explained the skill, or
  forced prompt work onto a message that was a plain task.

## Boundaries

- Improvement never overrides ask-gates: the rewritten prompt must carry
  forward any approval gates (large downloads, credentials, destructive
  actions, dev servers/builds/deploys) instead of laundering them away.
- Never embed secrets, tokens, or personal data from context into a paste
  prompt. Redact; name where the secret lives, not its value.
- Do not invent files, commands, versions, prices, or benchmark numbers.
  Unknown bound for the target becomes a stated default or a next-turn ask.
- Image prompts, video prompts, and other media generators belong to their
  dedicated skills when present; this skill covers text prompts for
  agents, chats, and models.

## Optional companions

`executive-loop` / `discretion` for the look-first and ask-gate discipline ·
`plan-everything` for completeness fields on large briefs ·
`nonstop-build` when the rewritten prompt is a long build ·
`whole-product` intent cards for product asks · `write-plainly` for the
user-facing prose. `references/sources.md` maps every rule to its source,
including where this skill deliberately differs from Swip
(`gstbdstudio/swip`), the liked reference it was built against.
Install links: `COMPANIONS.md` in the skill-dump repo
(https://github.com/Michael-Obele/skill-dump/blob/main/COMPANIONS.md).
