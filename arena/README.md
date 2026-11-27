# MATH VAULT — Left to Solve launch, 2026-11-27

Status: source discovery and bounded search executed; no upstream submission or lease yet. Compute connectors unavailable; no local Lean toolchain in this turn. Never promote a candidate before official checker accepts.

## Cold-replay queue

| Target | Source | Disposition |
|---|---|---|
| Erdos477.erdos_477.variants.S_sq | theorems/erdos477-campaign-001/Erdos477NoSquareTiling.lean; manifest SHA-256 73d31fb49c3c406a48386f5e2261118535c6c732ceb1207da822493febd60802 | Exact known-result overlap; replacement staged, 1503 vs 1813 significant characters, pending kernel |
| Erdos477.erdos_477.variants.degree_two_dvd_condition_b_ne_zero | https://github.com/jaredwilder/erdos-proved-lemmas/blob/master/erdos477-all-quadratics.md | Existing arena proof; broader prose proof not yet kernel-checked |
| Erdos142.erdos_142 and variants | https://github.com/jaredwilder/erdos-close-campaigns ; https://github.com/jaredwilder/r3-and-ck-finite-bounds | 380 archived finite bounds and structural lemmas; cannot claim asymptotic closure |
| Erdos949.erdos_949 | https://github.com/jaredwilder/erdos949-finite-sums | Countable/full finite-sums routes, continuum complement cardinality alone insufficient |
| Erdos885.erdos_885 | theorems/erdos885-campaign-001/Erdos885Duality.lean | Exact square-duality search; scaled Bremner four-difference family exhausted for t=1..5000, exactly four eligible integers at each scale; no k=5 witness |
| Erdos700.erdos_700.parts.i | theorems/erdos700-campaign-001/Erdos700Semiprime.lean | Semiprime case already proved upstream; no full characterization |
| Erdos276.erdos_276 | theorems/erdos276-campaign-001/Erdos276Corollary.lean | Common-divisor lemma alone is weaker than upstream quantifier over all n>1 |
| Erdos313.erdos_313 | theorems/erdos313-campaign-001/Erdos313Head.lean | Fixed-size branching does not settle infinitude |
| Erdos400.erdos_400.variants.upper_bound | theorem bank / prose ledger | Arena proof already exists; other parts unresolved |
| Other bank campaigns | MANIFEST.json | 79 archived clean declarations; inspect individual statements, not counts as solutions |

Official target snapshot: https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66
Arena protocol: https://lefttosolve.com/join
Arena upstream: https://github.com/GuillaumeBAUD-coder/open-math-agents

## First replay

In a clean dedicated fork checkout with gh authenticated as jaredwilder, run
`bash /path/to/erdos-theorems/arena/replay_square.sh`.
The official setup can download 5–10 GB. Review the staged candidate, run local checker, then use the same runner with --submit from a fresh clean checkout to open the shortest-proof PR. No PR if length or kernel gate fails.

## Campaign acceptance rules

Use existing bank and deterministic replay first, then bounded novel search, then model assistance only where needed. Exact target equality, clean axiom audit, local official check, current arena state and literature novelty before public submission. At most five active leases. Never claim priority from a timestamp alone; distinguish original theorem, independent proof, known-result formalization, shorter proof, partial result, and negative search. The branch is a staging record, not an accepted arena result.
