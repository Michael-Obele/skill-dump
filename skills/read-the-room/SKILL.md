---
name: read-the-room
description: "Use before answering any non-trivial ask, especially when the request is thin, the stakes are real, or you are about to answer the surface words alone. Builds three written models first - the ASK (what is really wanted, for whom, and what happens after), the KNOW (what is already established in the conversation, memory, repo, docs and prior art, each fact labelled by confidence), and the GAP (what is missing and whether to look it up, default it, or ask one batched question). Turns those models into output decisions, then checks the result against them. Stops research when the next lookup cannot change the output; never psychologises without evidence and never asks what a file read would answer."
---

# Read the Room

Most bad answers are not wrong facts. They are right answers to the wrong
question, written for the wrong reader, built on context that was never opened.
The words of an ask are the smallest part of it. The job behind the words, who
reads the result, what they already know, what happens next, and what would make
the answer useless even if every sentence were true - that is the room.

This skill is the pause before the answer. Build a model of the task and its
reader, inventory what is already known, find the gap, and only then produce. It
is not mind-reading and it is not therapy. It is evidence-based audience design:
observe, infer, label, and never let an assumption wear the costume of a fact.

**Iron laws**

1. **Model before you answer.** On a non-trivial ask, no output until ASK, KNOW
   and GAP exist in some written form.
2. **Look before you ask.** A question is the most expensive way to get a fact
   that a file, a memory or a search could have supplied.
3. **Label before you trust.** Every belief is OBSERVED, INFERRED or ASSUMED.
   Only OBSERVED is a fact.
4. **Stop when looking stops paying.** Research until the next lookup cannot
   change the output, then produce.

## When to use

- Any non-trivial request, especially a short one ("make it better", "fix this",
  "what do you think?").
- Before a deliverable a person will act on: a code change, a plan, an email, a
  document, a UI, a decision, a purchase, a diagnosis.
- When the user is frustrated, repeating themselves, or correcting you. The room
  changed and you are still answering the old one.
- When the context is long and the answer must not contradict something said
  earlier.
- When the task smells like a repeat of prior work. Check what was already
  decided before re-deciding it.
- When you notice yourself about to guess, generalise, or answer the literal
  words while ignoring the obvious job.

## When NOT to use

- Trivial, fully specified asks: a typo, a one-line lookup, a command with exact
  arguments. Answer it. A dossier on a typo is its own failure.
- Pure chit-chat with no deliverable.
- When the user gave exact steps and wants them followed. Read the room once,
  then execute exactly.
- When the user explicitly wants speed over depth and says so.

## The three models

Write them. A model that stays in your head is a vibe. A model on the page can be
checked and corrected. Three to six lines each is enough for a normal task;
expand only when the task is large or the stakes are high.

```
ASK:      <literal ask> -> <real job> for <reader>; afterwards they will <use>.
KNOW:     <fact (source)> | <correction> | <constraint> | <prior decision>.
GAP:      <unknown> -> LOOKUP <where> / DEFAULT <choice> / ASK <one card>.
STRATEGY: <format, depth, order, tone, what to leave out, what to verify>.
CHECK:    <how I will know the output worked>.
```

### 1. ASK - what is really being requested

Answer these, briefly:

- **Literal ask.** Restate it in one sentence, in your own words. If you cannot,
  you do not understand it yet.
- **The job.** What is the person trying to get done? People ask for a drill when
  they want a hole. Name the hole.
- **The reader.** Who consumes the output: this user, their boss, a customer, a
  future agent, a stranger on the internet? Their expertise, language, time and
  patience decide the shape.
- **The after-use.** What happens the moment you hand it over? It gets merged,
  sent, pasted, skimmed, filed, argued with, or thrown away. Optimise for that
  fate, not for looking thorough.
- **The stakes and the mood.** Rushed? Frustrated? Spending money? Learning?
  Deciding something irreversible? Length, tone and caution follow from this, not
  from a house default.
- **The success test.** One sentence: this worked if ___. If you cannot write it,
  the task is not understood yet.
- **The failure test.** What would make this output useless even if correct? Too
  long, too shallow, wrong format, unverified, condescending, missing the one
  number they needed?

Keep observed and guessed strictly apart. "They said the deploy is broken" is
observed. "They are probably stressed" is inferred, and must not change your tone
by itself.

### 2. KNOW - what is already known

Sweep in this order, and stop as soon as the next source cannot change the output:

1. **The conversation.** Every message, correction, pasted file, constraint and
   thing already rejected. Re-read the corrections first - they are the
   highest-value facts in the room.
2. **Memory.** Sepia, AGENTS.md, project rules, prior decisions. A decision
   already made is not reopened. A preference already stated is not re-asked.
3. **The repo or workspace.** The actual files, not their names. Existing
   patterns, tests, docs, config, git history, sibling implementations.
4. **The domain's own docs.** Official documentation, the source of truth for a
   command or API, the standard, the paper. Never a remembered command when the
   docs are reachable.
5. **Prior art.** How this is normally solved, and what the last three attempts
   got wrong. Only when the task is genuinely novel or the default solution
   smells wrong.

For each fact carry four things: **what it is**, **where it came from**, **how
confident** (OBSERVED / INFERRED / ASSUMED), and **whether it still holds**.
Stale memory is worse than no memory. When sources disagree, write both down and
decide which wins, with a reason. Silence is not evidence. A missing file is not
a missing requirement.

### 3. GAP - what is missing, and the cheapest way to close it

List only the unknowns that would change the output. For each, pick exactly one:

| Bucket | When | Action |
| --- | --- | --- |
| LOOKUP | Findable in the room, repo, docs, memory or web | Go look. Now. |
| DEFAULT | A reversible choice with a defensible default | Choose, write the assumption down, proceed |
| ASK | Their taste, their money, a one-way door, or two readings where the wrong one is expensive | One batched card, numbered, recommendation first, default for silence |
| UNKNOWN | Cannot be known now and does not block | State the assumption in the output and move |

Never ASK what LOOKUP can answer. Never DEFAULT a one-way door. Never drip
questions: one card, then act.

If a card is truly needed, keep it to the questions that change the work, each
with a recommended option, and say what you will do if they stay silent. Then
keep working on everything the answers do not block.

## Sizing

| Size | When | What you actually do |
| --- | --- | --- |
| Quick read | Trivial or fully specified | Ten seconds: name the job, the reader, the success test. Answer. |
| Standard read | Most real asks | Three models, 3-6 lines each, one strategy line, produce, check |
| Deep read | High stakes, irreversible, unfamiliar, or the user is paying for judgement | Full dossiers, prior-art sweep, adversarial re-read, explicit uncertainty section |

Sizing is a decision, not a mood. If the output will be merged, sent, paid for,
or acted on by someone else, it is at least Standard. If you are unsure, size up
once, not permanently.

## Step 4 - turn the models into output decisions

The point of the research is the shape of the answer. Each finding should buy a
decision. A finding that changes nothing was trivia; drop it from the write-up.

| What you learned | What changes in the output |
| --- | --- |
| Reader is an expert | Skip the basics; lead with the delta and the evidence |
| Reader is new | Define terms once, give the mental model, then the detail |
| They are rushed | Answer first, one screen, details folded or linked |
| They are deciding | Options with trade-offs and a recommendation, not a survey |
| They are learning | Worked example, then the rule, then a check they can do |
| Stakes are high or irreversible | Show verification, name what could go wrong, ask before the one-way step |
| They already tried something | Start from where they are; do not re-propose what failed |
| Context is huge | Compress to the decision-relevant facts, keep exact paths and numbers |
| They repeated themselves | You missed the actual job; re-read their last two messages before writing |
| The ask is ambiguous | State the reading you chose and what would change it; do not average two answers |
| It is a repeat task | Reuse the prior decision unless a fact changed; say which fact |

Format follows the reader and the after-use, not habit. The best format is the
one the reader would have chosen.

## Step 5 - produce, then check

Before handing over, re-read the output against the models:

1. **The ask test.** Does this do the job, or only the literal sentence?
2. **The reader test.** Would this person understand and act on it without a
   follow-up?
3. **The knowledge test.** Does everything agree with what was already
   established? Any contradiction with an earlier correction is a bug.
4. **The honesty test.** Are INFERRED and ASSUMED things labelled as such? Is
   anything invented - a file, a command, a number, a quote, a capability?
5. **The waste test.** What can be deleted without losing a decision? Delete it.
6. **The success test.** Read the one sentence you wrote in ASK. Does the output
   satisfy it? If not, iterate once. If still not, say what is missing instead of
   padding.

One honest pass is enough. Do not run the check as a ritual after you have
already decided it passed.

## What this is not

- **Not mind-reading.** You model from evidence. You do not announce feelings
  nobody expressed. Inferences stay labelled and low-stakes.
- **Not manipulation.** The aim is to serve the person's actual goal, not to
  steer them into one you invented.
- **Not therapy.** Do not diagnose the user. Mood informs tone; it does not
  become a claim about them.
- **Not a questionnaire.** The default is zero questions. Research, default,
  state, move.
- **Not endless research.** Depth is proportional and stops when the next lookup
  cannot change the output.
- **Not a preamble.** The models are working notes. The user gets the answer,
  plus at most one line about the assumption that matters. Never hand them your
  homework.

## Anti-patterns

| Excuse | Reality |
| --- | --- |
| "The ask is clear, I'll just answer" | The words are clear; the job, reader and after-use usually are not. Ten seconds of naming them is the cheapest insurance in the skill |
| "I'll ask a few questions to be safe" | You are offloading research you could do. Look first; ask only genuine owner forks, in one card |
| "I know what they mean" | Then write it down and check it against their words. Unstated models are where confident wrong answers come from |
| "They seem frustrated, so I'll apologise a lot" | Mood changes length and directness, not facts. Fix the cause, keep the answer short |
| "More context is always better" | Context that cannot change the output is noise and burns attention. Sweep until the next source stops paying |
| "I researched it" (one search, no read) | A search result is a lead, not a fact. Open it, or label it unverified |
| "The memory says X, so X" | Memory is INFERRED until checked against this repo, this version, this conversation. Stale is worse than absent |
| "Better to cover both readings" | Averaging two answers serves neither. Pick, state, and name what would flip it |
| "I'll mention the psychology" | The models are for you. The user gets the tailored answer and at most one assumption line |
| "Small task, but let me do the full ceremony" | Sizing exists. A typo does not need a dossier; a deploy does |
| "I already know this domain" | Then the lookups are cheap and the embarrassment is expensive. Check the version in front of you |

## Red flags

- You produced an answer before writing ASK, KNOW and GAP in any form.
- Your questions could have been answered by reading a file, a memory or a doc.
- An assumption is doing load-bearing work and is not labelled.
- You cited a fact from memory without checking it against the current source.
- The output would be the same if you had skipped the research entirely.
- The write-up of the research is longer than the answer.
- You caught yourself describing the user's feelings instead of their words.
- You stopped at the first plausible answer because it was plausible, not
  because it was checked.

## Boundaries

- **Ask-gates survive this skill.** Credentials, downloads over the limit,
  destructive actions, spending money, deploys and dev servers are still
  confirmed first. Reading the room never launders an approval away.
- **Privacy.** Model only from what the person shared or what is in the
  workspace. Do not go hunting through unrelated personal data to "understand"
  them.
- **No fabricated evidence.** If a source was not opened, say unverified. If a
  number was not measured, do not produce one.
- **Honesty beats polish.** A labelled assumption is better than a confident
  invention.

## Optional companions

`executive-loop` / `discretion` for the look-first and ask-gate discipline ·
`prompt-improver` when the ask itself needs rewriting before it can be read ·
`plan-everything` when the read turns into a plan · `nonstop-build` when the
read turns into a long build · `write-plainly` for the answer prose.
`references/psychology.md` maps every rule to the research behind it.
Install links: `COMPANIONS.md` in the skill-dump repo
(https://github.com/Michael-Obele/skill-dump/blob/main/COMPANIONS.md).
