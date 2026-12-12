#!/usr/bin/env bash
# Install every skill in this repo plus its verified public companions,
# globally (-g) and non-interactively (-y), via the skills CLI.
#
# Read this before running: it downloads skill files from GitHub.
# Run it on an unmetered connection. Re-running is safe (idempotent adds
# update in place). Companion provenance and the local-only list:
# ../COMPANIONS.md
set -euo pipefail

echo "== This repo (Michael-Obele/skill-dump) =="
for skill in \
  conversion-psychology \
  discretion \
  diverge \
  executive-loop \
  mobile-product-page-ui \
  naming-psychology \
  nonstop-build \
  plan-everything \
  prompt-improver \
  polya-how-to-solve-it \
  ultrathink \
  write-plainly; do
  echo "-- $skill"
  npx skills add Michael-Obele/skill-dump --skill "$skill" -g -y
done

echo "== Verified public companions =="
# mattpocock/skills (folders verified via GitHub API, 2026-12-10)
for skill in \
  tdd \
  diagnosing-bugs \
  implement-spec \
  to-spec \
  to-tickets \
  wayfinder \
  research; do
  echo "-- mattpocock/skills: $skill"
  npx skills add mattpocock/skills --skill "$skill" -g -y
done

# obra/superpowers
for skill in \
  subagent-driven-development \
  writing-plans; do
  echo "-- obra/superpowers: $skill"
  npx skills add obra/superpowers --skill "$skill" -g -y
done

echo "-- DietrichGebert/ponytail: ponytail"
npx skills add DietrichGebert/ponytail --skill ponytail -g -y

echo
echo "== Local-only companions (no public source; copy from a backup of ~/.agents/skills) =="
echo "whole-product, forge family (forge, forge-verify, forge-logic,"
echo "forge-security, forge-quality, forge-contract, forge-review-gates),"
echo "check-work, swarm-orchestration, planner, writing-design-docs,"
echo "deep-research, social-media-posting"
echo
echo "Done. See COMPANIONS.md for provenance and the publishing decision."
