# EQUALITY: exact value of F_1 at the Delta^1_6 extremal (Job 2)

Date 2026-12-12, seat T2 Sonnet.

## The point (source)
`programme/lean-mathlib/LRSpectrumFull/CoveringEffective.lean` line 483: `p6 = [642780, 803475, 514224, 369499, 283329, 462079]`,
with the unit runner `100000`; theorem `CoveringAtInfinity.level_six` (line 656, header comment "the six-speed point has one-round
level exactly 1/9", time 40000/289251 attains it). Hence
z = (642780, 803475, 514224, 369499, 283329, 462079)/100000 = (6.4278, 8.03475, 5.14224, 3.69499, 2.83329, 4.62079),
all coordinates in [1, inf), sorted: 2.83329 < 3.69499 < 4.62079 < 5.14224 < 6.4278 < 8.03475. This matches Z1_SLAB.md section 4 (`zs eval 2.833 3.694 z_3 5.12 6.4 8`, z_3 in [4.62, 4.65]).
The OPUS_ADVANCE text calls it w_6 (CAI). The `level_six` Lean statement was NOT re-built here (no Lean run); what is claimed below is my own Rust computation.

## Definition used
F_1(z) = sup_{t in [0,1]} min( ||t||, ||t z_1||, ..., ||t z_6|| ), i.e. the unit runner is included (u_0 = 1), as in the checker frame.

## Method (EQUALITY/src/main.rs, Rust, exact i128 fractions, overflow-checked)
g(t) = min of piecewise linear functions. All kinks (t z_i in Z/2, t in {0,1/2,1}) are enumerated; on every interval between
consecutive kinks each ||t z_i|| is one line; the maximum of a min of lines is attained at an interval endpoint or at a
pairwise crossing inside the interval. All such candidates are evaluated exactly (g computed from scratch with exact
fractions at each candidate). No floating point decides anything (f64 appears only in a display string).

## Output (EQUALITY/eq_output.txt, verbatim)
```
EXACT F_1(z) = 1/9 (~0.111111111111)   equals 1/9: true
argmax times t (exact): 40000/289251  50000/289251  140000/289251  175000/289251
g(40000/289251) = 1/9
neighbours evaluated: 72, below 1/9: 0, min value: 1/9
```
So F_1(z) = 1/9 EXACTLY, attained at the four times t = 40000/289251, 50000/289251, 140000/289251, 175000/289251
(the same four times as `E6` in the Lean file). EXACT (own program).

Neighbour check: 72 points obtained by shifting one coordinate by +-1,2,3 units of 1e-5 (36 points) and by +-1,5,50 units of 1e-7 (36 points)
were evaluated exactly; none is below 1/9 (all are >= 1/9; the minimum equals 1/9). This is a sanity check consistent
with F_1 >= 1/9 on [1,inf)^6, not part of any proof.

## Reproduce
`cargo build --release` in EQUALITY, then `programme/private/INVENTION_2026_12/LP_CHAINS/n6_exact/small_job0.sh 200 LOGDIR eq EQUALITY/target/release/eqf1`
(logs/eq.out). Hashes of source and binary: EQUALITY/hashes.txt.

## Limits
The program checks the stated definition of F_1 at this point; whether that definition is the one in Theorem 6's statement is a
reading of OPUS_CAI67 / Z1_SLAB (checked against Z1_SLAB's frame: omega_i = z_{i+1}/z_1, lambda in [1/9, 8/9]).
