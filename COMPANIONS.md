# Companion skills — install links and commands

Every skill in this repo works **standalone**. Some reference companion
skills that deepen them when installed (a fuller review panel, a worker
protocol, a research discipline). This file is the map from each repo skill
to those companions, with install links verified on 2026-12-10.

Verification method: public GitHub repository contents were listed via the
GitHub API on 2026-12-10 and the skill folders confirmed present. Install
uses the `skills` CLI (`npx skills add`), the same mechanism
[skills.sh](https://skills.sh) documents: `-g` installs globally for all
projects, `--skill <name>` selects one skill, `-y` skips prompts.
Skill pages follow the skills.sh id pattern
`https://skills.sh/<owner>/<repo>/<skill>` (per the skills.sh API docs);
several Matt Pocock skills were also confirmed directly on the skills.sh
leaderboard. Commands for companions that could **not** be verified in a
public repo are not invented here — they are listed under
[Local-only companions](#local-only-companions) with the honest status.

## In this repo

These twelve skills install from this repo. Three of them are also companions
to each other (`executive-loop` and `plan-everything` lean on `discretion`;
`plan-everything` uses `write-plainly` for its human README).

```bash
# One skill, global (all projects):
npx skills add Michael-Obele/skill-dump --skill nonstop-build -g

# Or every skill in this repo, global:
npx skills add Michael-Obele/skill-dump --skill '*' -g -y
```

## Who uses whom

| Repo skill        | Companions it references (all optional)                                                                                                                                                                                           |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `executive-loop`  | `discretion` (this repo)                                                                                                                                                                                                          |
| `nonstop-build`   | `discretion`, `executive-loop` (this repo); `subagent-driven-development`, `writing-plans`, `diagnosing-bugs`, `tdd`, `implement-spec`, `whole-product`, `forge`, `forge-verify`, `check-work`, `ponytail`, `swarm-orchestration` |
| `plan-everything` | `discretion`, `executive-loop`, `write-plainly` (this repo); `whole-product`, `writing-design-docs`, `writing-plans`, `planner`, `wayfinder`, `to-spec`, `to-tickets`, `research`, `deep-research`                                |
| `write-plainly`   | `social-media-posting` (for posting, not writing)                                                                                                                                                                                 |
| `prompt-improver` | `discretion`, `executive-loop`, `plan-everything`, `nonstop-build`, `whole-product`, `write-plainly` (all optional; last three in this repo where listed)                                                                         |
| `diverge`         | `prompt-improver` (this repo, hand-off only); `prototype`, `frontend-design`, `impeccable`, `forge-logic` (all optional, local-only where listed below)                                                                          |
| all others        | none — self-contained                                                                                                                                                                                                             |

## Verified public companions

| Companion                     | Used by                        | Source (verified 2026-12-10)                                                                                                 | Global install                                                           |
| ----------------------------- | ------------------------------ | ---------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------ |
| `tdd`                         | nonstop-build                  | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/tdd)             | `npx skills add mattpocock/skills --skill tdd -g`                        |
| `diagnosing-bugs`             | nonstop-build                  | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/diagnosing-bugs) | `npx skills add mattpocock/skills --skill diagnosing-bugs -g`            |
| `implement-spec`              | nonstop-build                  | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/implement-spec)  | `npx skills add mattpocock/skills --skill implement-spec -g`             |
| `to-spec`                     | plan-everything                | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/to-spec)         | `npx skills add mattpocock/skills --skill to-spec -g`                    |
| `to-tickets`                  | plan-everything                | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/to-tickets)      | `npx skills add mattpocock/skills --skill to-tickets -g`                 |
| `wayfinder`                   | plan-everything                | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/wayfinder)       | `npx skills add mattpocock/skills --skill wayfinder -g`                  |
| `research`                    | plan-everything                | [mattpocock/skills](https://github.com/mattpocock/skills) · [skills.sh](https://skills.sh/mattpocock/skills/research)        | `npx skills add mattpocock/skills --skill research -g`                   |
| `subagent-driven-development` | nonstop-build                  | [obra/superpowers](https://github.com/obra/superpowers)                                                                      | `npx skills add obra/superpowers --skill subagent-driven-development -g` |
| `writing-plans`               | nonstop-build, plan-everything | [obra/superpowers](https://github.com/obra/superpowers)                                                                      | `npx skills add obra/superpowers --skill writing-plans -g`               |
| `ponytail`                    | nonstop-build                  | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail)                                                        | `npx skills add DietrichGebert/ponytail --skill ponytail -g`             |

Notes:

- The Matt Pocock skills live under category folders in that repo
  (`skills/engineering/…`); the CLI discovers them by skill name, which is
  why `--skill <name>` works without paths.
- `obra/superpowers` also ships `executing-plans` and
  `dispatching-parallel-agents`, which pair with
  `subagent-driven-development` if you install it.
- Add `-y` to any command for non-interactive installs, and `-a <agent>`
  (e.g. `-a claude-code -a opencode`) to target specific agents. Without
  `-a`, the CLI asks which agents to link into. Global installs land in the
  shared `~/.agents/skills/` with per-agent symlinks — one canonical copy,
  several agent doors.

## Local-only companions

These are referenced by repo skills but had **no public source** when
checked on 2026-12-10 (Michael-Obele's public GitHub repos were listed;
none publishes them). They exist on Michael's machine under
`~/.agents/skills/`. Repo skills that name them are written to degrade
gracefully: the core loop stands without them, and they must never be
claimed to have run when they did not.

| Companion                                                                                                            | Used by                        | Status                                                                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `whole-product`                                                                                                      | nonstop-build, plan-everything | Local only. Carries a `version: 2.1.1` / `license: unlicensed draft` frontmatter — needs a licence chosen before publishing.                            |
| `forge`, `forge-verify` (+ `forge-logic`, `forge-security`, `forge-quality`, `forge-contract`, `forge-review-gates`) | nonstop-build                  | Local only (the Anvil review family).                                                                                                                   |
| `check-work`                                                                                                         | nonstop-build                  | Local only. Copies circulate on third-party skill directories, but no canonical public GitHub source was verified, so no install command is given here. |
| `swarm-orchestration`                                                                                                | nonstop-build                  | Local only.                                                                                                                                             |
| `planner`                                                                                                            | plan-everything                | Local only (adapted to a specific `.pi/plan.md` + MCP setup).                                                                                           |
| `writing-design-docs`                                                                                                | plan-everything                | Local only.                                                                                                                                             |
| `deep-research`                                                                                                      | plan-everything                | Local only (references a specific MCP toolset).                                                                                                         |
| `social-media-posting`                                                                                               | write-plainly                  | Local only (needs the Aghara MCP connection).                                                                                                           |

Fresh-machine path for these: copy the folders from a backup of
`~/.agents/skills/`, or publish them (see below). Everything else in this
file installs from public sources in one command each.

## Publishing the local-only set (decision for Michael)

Adding the local-only skills to this repo would make the whole set
reinstallable from one address: `npx skills add Michael-Obele/skill-dump
--skill whole-product -g`, etc. Before that, each needs:

1. A licence (the repo is MIT; `whole-product` currently says
   `license: unlicensed draft`).
2. De-privateering: references to machine-local paths, personal MCP
   servers, and personal standing rules replaced with portable wording
   (the skills already mostly do this — detector pass still needed).
3. A README table row per skill, in the existing format.

Until that decision is taken, this file documents them as local-only
rather than pretending a download exists.

## One-shot fresh-machine install

`scripts/install-companions.sh` in this repo runs every verified command
above (this repo's twelve skills plus the ten verified public companions,
all global, non-interactive) and prints the local-only list for manual
copying. It downloads skill files from GitHub — run it on unmetered
connection, and read it before running it.
