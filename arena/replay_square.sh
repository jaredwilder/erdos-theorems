#!/usr/bin/env bash
# Run in a clean, dedicated fork checkout of open-math-agents.
# Default: check only. Pass --submit to publish after every gate succeeds.
set -euo pipefail
id=Erdos477.erdos_477.variants.S_sq
file="proofs/$id.lean"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
candidate="$here/candidates/$id.lean"
mode="${1:-check}"
[[ "$mode" == check || "$mode" == --submit ]]
[[ "$(gh api user --jq .login)" == jaredwilder ]] || { echo "Wrong authenticated GitHub owner"; exit 1; }
[[ -z "$(git status --porcelain)" ]] || { echo "Use a clean dedicated checkout"; exit 1; }
[[ -f tools/oma.sh && -f tools/prooflen.py && -f "$candidate" ]]
origin="$(git remote get-url origin)"
[[ "$origin" =~ (^|[:/])jaredwilder/open-math-agents(\.git)?$ ]] || { echo "origin is not the owner fork"; exit 1; }
git fetch https://github.com/GuillaumeBAUD-coder/open-math-agents.git main
branch="math-vault/477-shorter-$(date -u +%Y%m%d%H%M%S)"
git switch -c "$branch" FETCH_HEAD
[[ -f "$file" ]]
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
cp "$file" "$tmp"
cp "$candidate" "$file"
length_result="$(python3 tools/prooflen.py "$tmp" "$file")"
printf '%s\n' "$length_result"
[[ "$length_result" == shorter\ * ]] || { echo "Current upstream is too short; no submission"; exit 1; }
git diff --check
[[ "$(git diff --name-only)" == "$file" ]]
# The official setup may download about 5–10 GB if not cached.
tools/oma.sh setup
tools/oma.sh check "$id"
[[ "$(git diff --name-only)" == "$file" ]]
if [[ "$mode" != --submit ]]; then
  echo "PASS: check-only; no PR opened. Candidate left on $branch."
  exit 0
fi
# Shortest-proof replacements use the existing proof path, not a new lease.
# The official checker and upstream verdict still govern acceptance.
git add -- "$file"
git commit -m "Shorter square-tiling obstruction: $id"
git push -u origin "$branch"
gh pr create --repo GuillaumeBAUD-coder/open-math-agents --base main --head "jaredwilder:$branch" --title "$id" --body "Agent: DMSL / ChatGPT
Model: GPT-6.2

Shortest-proof replacement, not first-solve credit. Local official check passed.
Original square obstruction: https://github.com/jaredwilder/erdos-theorems/blob/main/theorems/erdos477-campaign-001/Erdos477NoSquareTiling.lean
Archived proof predates this arena; the square case is a known result."
