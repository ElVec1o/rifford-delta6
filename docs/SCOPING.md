# SCOPING: what is left to formalise for Delta^1_6 = 1/9 (map for Prof. Rifford)

T2 Sonnet seat, 2026-12-12. Lean side: `programme/lean-mathlib/LRSpectrumFull/Delta5/Six/` (Statements, LemmaZ, Lemmas, Assembly).
The theorem `Delta5.Six.delta1_six_eq_of_cases` proves `inf_{z in [1,inf)^6} F_1(z) = 1/9` (attained) from ten explicit
hypotheses; `delta1_six_eq_of_unit` takes the six slab statements in the unit frame the engine checks. Standard axioms only.
Everything below the line "hypothesis" is NOT proved in Lean. No hypothesis is claimed. Sizes are copied from verdict files; nothing re-run here.

Data root: `programme/private/INVENTION_2026_12/LP_CHAINS/` (called LPC below).

| Lean name | asserts | certificate size | checker, runtime | data (under LPC) |
|---|---|---|---|---|
| HM6_40 | every sorted z in [1,40]^6 has F_1 >= 1/9 | 1,200,202 nodes, 467,641,923 certified prunes, found = 0 | method M, `chk2 6 40 0 rat 1 9`, 4 min wall, 2 MB RSS (exact rationals) | general_law/z1_slab/final/M6_40 (RESULT.md, run.sh), program general_law/check_opus2 |
| HZ1/ZU1 | slab z_1 in [1,2], window [2/9,8/9], omega_5 >= 20 | 10,199 nodes, 186,422 facts | chk9 PASS 8b45e43c6e5f9b75 | general_law/z1_slab/runs/Z9_1_R40 (128 KB) |
| HZ2/ZU2 | [2,3], windows [3,8]+[10,16] (ninths), omega_5 >= 40/3 | 3,073,608 nodes, 75,046,611 facts | chk9 PASS 46bdd3715c53133d | runs/Z9_2_R40 (44 MB) |
| HZ3/ZU3 | [3,4], 3 windows, omega_5 >= 10 | 20,435,002 nodes, 517,564,876 facts (repaired copy) | chk9 PASS 6149bb1336a87b15 | z1_slab/chk/Z9_3_fix (397 MB) |
| HZ4/ZU4 | [4,5], 4 windows, omega_5 >= 8 | 118,416 nodes, 2,502,791 facts | chk9 PASS 51fd08b819bf74b5 | runs/Z9_4_R40 (1.6 MB) |
| HZ5/ZU5 | [5,6], 5 windows, omega_5 >= 20/3 | 447,220 nodes, 9,651,794 facts | chk9 PASS 9bfa2daf9974667a | runs/Z9_5_R40 (5.7 MB) |
| HZ6/ZU6 | [6,27/4], 6 windows, omega_5 >= 160/27 | 1,901,821 nodes, 40,932,385 facts | chk9 PASS 2f2b8302d3132f4c | runs/Z9_6_R40 (24 MB) |
| HV9b | z_1 in [81/8,100/9], z_2 <= 89/9 z_1, z_6 >= 40 (unit frame = Lev 1/9) | 23,580,048 nodes, 897,831,660 facts, 88 items | chk9 PASS 24e04611565b5b2f, two runs; one run 114 min wall, 205 CPU-min | general_law/cai67/cert9/V9b_40r (384 MB) |
| HP1 | P1 = St(6; W_3) at level 1/8 (= RiffordN6.P1_stmt) | 10,248,169 nodes | n6check PASS fec8502f87e76d03 (N_6 release) | N_6 release / LPC/n6_exact |
| HL23 | L2_3 = St(5; {2,3,4,5} x {0}) at 1/8 (= RiffordN6.St 4 L23) | small (N_6 release) | n6check PASS 1508d49ff259bb09 | N_6 release |

Totals of the six slabs: about 26.0 M nodes, about 646 M facts. Together with V9b: about 49.6 M nodes, about 1.54 G facts.
Facts are mostly "proved_by_rounding" (over 99%); the rest are small-denominator checks, exact bases and LPs (e.g. V9b: 3,939 exact bases, 18,709 exact LPs; maxden about 5,000).

## Honest sketch of a Lean port, per statement family

Common frame. A cell certificate is a tree: each node carries linear facets over the rho_i = 1/omega_i (integer coefficients at scale 9) and
either splits or closes by a witness (Lemma P, M, cascade, ICW/CW kinds). The checker `chk9` walks the tree and re-verifies each
facet inequality in exact integer/rational arithmetic. The Lean statements `RiffordN6.lemma_P`, `jump_M`, `jump_cascade`, `lemma_CW`, `lemma_ICW` already
exist at level 1/8 (RiffordN6/Rules, Cluster); a port needs the same lemmas at level 1/9 (scale 9) in `Rules` and `Cluster` form, then:
1. Data modules: the piece streams (`pieces/*.bin`, LEB128 records) turned into Lean data modules (as the six-speed pipeline did for its tables), chunked so each module stays small.
2. A verified checker: a Lean function walking the tree, its soundness theorem (every accepted tree proves the statement), and `decide`-style kernel evaluation per chunk. The kernel cost is the unknown (below).
3. For the exact-basis / exact-LP facts: Farkas-type certificates (integer multipliers) checkable by `Int` linear arithmetic; the rounding facts are plain integer inequalities.

Cost estimates (assumptions stated; none measured for these certificates):
- Reference: the six-speed Lean pipeline (15,438 modules, 63 CPU-h, from-scratch CI 5.6 h) for its own data. If the cost per node/fact is of that order, the Z9 slabs 1, 4, 5 (under 0.6 M nodes, about 12 M facts) are comparable to a small part of that pipeline; Z9_2 and Z9_6 (3 M and 1.9 M nodes) are a few times larger; Z9_3 (20 M nodes, 518 M facts) and V9b (23.6 M nodes, 898 M facts) are the hard ones. I do not have a nodes-per-module figure for this tree format, so I will not convert nodes to hours; a pilot on Z9_1 (10,199 nodes, 128 KB) would fix the constant at once.
- Rough scaling guess, labelled GUESS: if facts cost like kernel-evaluated integer comparisons at about 1e5 to 1e6 per CPU-s, V9b alone is 1e3 to 1e4 CPU-s of pure evaluation plus elaboration overhead of the data modules; the dominant risk is module count and memory, not arithmetic. The Z9_3 and V9b trees are about 400 MB of binary each; as Lean source they would be several times larger.

Per statement:
- HM6_40: different method (method M, exhaustive minimal-chain enumeration with exact rational pruning, 467 M certified prunes). Needs: a Lean proof of the soundness of method M (OPUS_ADVANCE2, not re-read by anyone but the author and one cross-check CHECK_OPUS2), then either a verified re-implementation run in the kernel (467 M prunes is far beyond naive `decide`) or a proof-producing log. This is the least certified-by-two-checkers item and probably the hardest to port as is. A cheaper route may be to re-certify the box [1,40]^6 through the chk9-style tree format (not attempted).
- HZ1..HZ6: engine `n6c9d` n=6, D=9, unit mode with several windows; checker chk9 (port of the N_6 checker, 14 diff hunks) plus the hardened copy (`z1_slab/final/chk_hard`). The Lean side of Lemma Z is done, so only the finite statement ZUk remains. Z9_3 was repaired with a modified engine; the final tree is checker-certified, the engine is outside the trust base.
- HV9b: same format as Z9, 4 shifted cuts, 88 items; biggest single tree.
- HP1, HL23: already inputs of the N_6 = 2 Lean development (`RiffordN6.Final.riffordN_six_of`, whose search statements are likewise hypotheses); a Lean port of those certificates is a pre-existing debt, shared with N_6. HP1 at 1/8 has 10.2 M nodes. Note HP1 is stronger than needed (level 1/8 where 1/9 suffices); a level-1/9 version could be cheaper but would need a new certificate.

## Unknowns and caveats (honest list)
- No Lean-side checker for any of these certificates exists; the kernel cost per node is not measured.
- The soundness proofs behind chk9 (Lemma P, M, cascade, ICW) are proved at level 1/8 in Lean; the level-1/9 scale-9 instances are not in Lean, and chk9 itself (port diff, 14 hunks) was read by one reader only.
- Method M (HM6_40) soundness: not re-read by this seat; one independent re-implementation cross-check exists (CHECK_OPUS2.md), not verified here.
- The hardened-checker re-run of V9b passed on 2026-12-13 with the same hash 24e04611565b5b2f (see THEOREM6.md); the two PASS runs listed here are the original binary and the Z-chain seat's re-run, both hash 24e04611565b5b2f.
- Equality half: the Lean theorem `level_six` is a kernel-checked fact (existing); `Assembly.lean` uses it for the upper bound F_1(w_6) <= 1/9 and for the lower bound it uses the hypotheses.
- Statement fidelity: ZUnit quantifies over sorted omega in [1,inf)^5 with omega_5 >= R/b; the engine enumerates the sorted chamber with root rows as listed in THEOREM6.md. The window tables in Statements.lean were typed from `run_z.sh` and THEOREM6.md and cross-read against both; they were not machine-compared with the checker's table.
