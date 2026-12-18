#!/usr/bin/env bash
# Fails when multi-vendor model routing re-enters the tree, typically through an upstream pstack sync.
# stuc-stack runs every subagent on the parent model; see README "Changed".
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

pattern='gemini-|grok-|claude-(opus|fable|sonnet|haiku)-[0-9]|(another|other|different|cross)[- ]vendor|vendor.s model|model famil|multi-model|different models|inherit-parent|arena runners|cross-judge|interrogate reviewers|swarm workers|panel seat|model per role'
allow='^skills/setup-stuc/SKILL\.md:.*older multi-model setup'

hits=$(git ls-files -z -- ':!:scripts/check-single-vendor.sh' ':!:**/node_modules/**' \
  | xargs -0 grep -nEi "$pattern" -- 2>/dev/null | grep -Ev "$allow" || true)

if [[ -n "$hits" ]]; then
  echo "Multi-vendor routing found. Replace it with the local single-model version:" >&2
  echo "$hits" >&2
  exit 1
fi
echo "single-vendor check: clean"
