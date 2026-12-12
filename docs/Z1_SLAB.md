# Z1_SLAB: a smaller certificate for V9a (d = 6, level 1/9) by eliminating z_1 on unit slabs

T1 seat (Opus), 2026-12-12. Tier T1, ideas only. Labels: PROVED (written proof here, one author, no reader) / EXACT /
MEASURED (f64 search, evidence only) / CONJECTURE / NEGATIVE. [Historical design note: the six slab statements are now chk9 PASS, see THEOREM6; the text below is the original design text.] Original header: nothing here is certified or Lean-checked. No engine, no
checker and no Lean was run; no running process was touched. The only code is `z1_slab/zs` (f64 Rust search, a few MB,
about 1-2 min per run). Outputs: `z1_slab/out/bat1_R16.txt`, `z1_slab/out/bat1_R40.txt`. The engine script
`z1_slab/run_z.sh` is written but was NOT run.

## 0. Result in one paragraph

V9a can be replaced by six n = 6 unit-frame statements, one for each unit slab of z_1. The elimination is exact
(Lemma Z, five lines). On a slab z_1 in [a, b] put s = lambda z_1 and omega = z/z_1. The time window becomes the
z_1-independent union of windows W(a, b) = good(z_1) ∩ [b/9, 8a/9]. z_1 drops out of the statement entirely, so one
dimension goes (nv 6 -> 5), no lower or upper cap on z_2/z_1 is needed, and the windows are wide unions (a time ratio
up to 7) instead of S_B's single window of ratio 1.6. Measured margins over 1/9, using the delegation radius R = 40
that m6_40 already covers: 0.014 on [1, 2], 0.017 on [2, 3], 0.024 on [3, 4], 0.039 on [4, 5], 0.046 on [5, 6], 0.056 on [6, 27/4].
S_B's margin was 0.0076, and the S_A run that drained in 1 s had 0.017. V9b closed cheaply for exactly this
reason: its slab was narrow, so z_1 was effectively a constant. Lemma Z makes that exact, and every unit slab gets it.

## 1. Lemma Z (slab elimination of z_1). PROVED

Let 1 <= a < b < 8a and R > 0. Let W be a finite union of closed intervals, each inside some [k + 1/9, k + 8/9]
(k >= 0 an integer) and inside [b/9, 8a/9]. Let **Z(W; R/b)** be the statement: for every omega in [1, inf)^5 with
max omega >= R/b, some s in W has ||s omega_i|| >= 1/9 for i = 1..5.
If Z(W; R/b) holds, then every sorted z with z_1 in [a, b] and z_6 >= R has F_1(z) >= 1/9.

Proof. Put omega_i = z_{i+1}/z_1 >= 1. Then max omega = z_6/z_1 >= R/b. Take s in W from Z and put lambda = s/z_1.
- ||lambda z_1|| = ||s|| >= 1/9, because s lies in some [k + 1/9, k + 8/9].
- ||lambda z_{i+1}|| = ||s omega_i|| >= 1/9.
- s >= b/9 >= z_1/9 and s <= 8a/9 <= 8 z_1/9, so lambda lies in [1/9, 8/9]. QED

Remarks.
- Z(W; R/b) is stronger than V9a on the slab. It loses only the two edge pieces [z_1/9, b/9) and (8a/9, 8 z_1/9] of
  the time range. Every V9a cell certificate has to work for a whole range of z_1; a Z certificate does not, because
  z_1 is not a variable in it.
- On the grid needed by the engine and chk9 (window ends at multiples of 1/9), take W = good(1) ∩ [ceil(b)/9, floor(8a)/9].
- S_A is Lemma Z on [1, 2] with the extra hypothesis omega_1 >= 3. Lemma E (CAP_LEMMA) is Lemma Z with one fixed
  window and a ratio floor. The new step is to drop the floor and keep every window of the slab.
- The row max omega >= R/b is what keeps the d = 6 extremal (z_4, z_5, z_6 = 5.12, 6.4, 8, z_1 about 2.83; F_1 = 1/9,
  re-found by `zs eval`) out of the statement. Its omega_5 is about 2.8, far below 40/3.
- Delegation radius: R = 40 is allowed with no new work, because m6_40 (chk2 method M, [1, 40]^6 at exactly 1/9,
  FOUND = 0) is EXACT and already in the d = 6 decomposition (OPUS_CAI67 section 3, step 1). R = 40 roughly doubles
  the margin on [1, 2] against R = 16 (table below).

## 2. Slab table (reductions, margins, engine invocations)

min h = inf over omega of max over s in W of min_i ||s omega_i||. The value is MEASURED by `zs`, 1500 restarts x 4000
descent steps, 3 seeds; the table gives the lowest seed. It is an upper bound on the true infimum only.

| id | slab z_1 | W (endpoints x 1/9) | R/b | min h, R = 16 | min h, R = 40 | margin (R = 40) | label |
|---|---|---|---|---|---|---|---|
| Z9_1 | [1, 2] | [2, 8] | 20 | 0.11765 (= 2/17) | 0.12500 | 0.0139 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |
| Z9_2 | [2, 3] | [3, 8] ∪ [10, 16] | 40/3 | 0.12135 | 0.12762 | 0.0165 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |
| Z9_3 | [3, 4] | [4, 8] ∪ [10, 17] ∪ [19, 24] | 10 | 0.12546 | 0.13556 | 0.0244 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |
| Z9_4 | [4, 5] | [5, 8] ∪ [10, 17] ∪ [19, 26] ∪ [28, 32] | 8 | 0.13636 | 0.15000 | 0.0389 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |
| Z9_5 | [5, 6] | [6, 8] ∪ [10, 17] ∪ [19, 26] ∪ [28, 35] ∪ [37, 40] | 20/3 | 0.14402 | 0.15669 | 0.0456 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |
| Z9_6 | [6, 27/4] | [7, 8] ∪ [10, 17] ∪ [19, 26] ∪ [28, 35] ∪ [37, 44] ∪ [46, 48] | 160/27 | 0.15385 | 0.16667 | 0.0556 | certified by chk9 (PASS; hardened re-run PASS, same hash, see THEOREM6); originally MEASURED |

The z_1 grid works because b/9 and 8a/9 land on the 1/9 grid when a and b are
integers. The last slab uses ceil(27/4) = 7.

Engine invocation, same options as cap_lemma/pilot/run_pilot.sh (script `z1_slab/run_z.sh SLAB [R]`, written, NOT run):

```
n6c9d n=6 D=9 zp=1 wins=<W> xrow=<b>:0:0:0:0:-<R> "il=$P5;$M4" icl=127 id=Z9_<k>_R<R> $OPT out=... thr=3 wall=3000 cert=1
```

- W is written as `0:lo/9~hi/9` entries joined by commas, e.g. Z9_2: `wins=0:3/9~8/9,0:10/9~16/9`.
- `xrow=b:0:0:0:0:-R` is b - R rho_6 >= 0, i.e. omega_5 >= R/b. No w2min or w2max is used.
- The header gets the base rows (0 <= rho_v <= 1, order) plus that one row.

What it removes: V9a (n = 7, nv = 6, unbounded z_2/z_1, 1607+ items and growing) and the whole CAP_LEMMA S9A/S9B/V9a'
route. Neither G1'' nor any ratio cap is needed. Lemma D is not needed either.

## 3. Will it drain? Evidence and honest estimate

For draining:
- It is the same machine class as S9A (n = 6 unit, a single statement, 8416 nodes, 1 s at margin 0.0168). Z9_2..Z9_6
  have margins equal to or above S9A's. Z9_1 is slightly below (0.0139).
- No z_1 dimension. V9b drained in 88 items because its slab had ratio 1.10. Here the slab ratio is gone entirely.
- The windows are long unions. The dangerous S_B family (five nearly equal speeds W + i e) blocks only a time range of
  ratio 8/7. Every W above spans a ratio of at least 4, with gaps of only 2/9.

Against:
- omega is unbounded and starts at 1, not 3 or 8. The small-omega corner (all omega_i in [1, 3]) is new territory
  for the engine. Small omega_i give long arcs, so this corner should be cheap, but this is not measured.
- The engine and chk9 have never run unit mode with several windows, or with window ends above 1. The arithmetic
  looks general: the engine parses comma-separated windows, and the header writes `win 0 lo hi` at scale 9. chk9 keeps
  (j, a, b) as i128 constants in the facets. This is read from source, not tested.
- The random-descent search is weak on exact tight basins. It needed 3 seeds to find the d = 6 extremal in FULL mode
  (control below). A cell family with margin below the table value may exist.

Estimate (inferred, no engine run): Z9_3..Z9_6 drain in minutes or less. Z9_2 is likely to drain. Z9_1 is the
riskiest. Fallbacks for it: split [1, 2] at 3/2 (the [3/2, 2] slab gains the window [10/9, 12/9]); or keep S9A,
which drained, for z_2 >= 3 z_1, and run Z9_1 with the extra row omega_1 <= 3.

## 4. Controls of the search (MEASURED, discriminating)

- FULL mode (z_1 as a sixth variable, true V9a window), slab [2.8, 2.9], no z_6 row: seed 3 finds exactly 1/9, the d = 6
  extremal. Seeds 1 and 2 stop at 1/8. The search can see a tight point, but not always.
- `zs eval 2.833 3.694 z_3 5.12 6.4 8`: h = 1/9 for z_3 in [4.62, 4.65]. This reproduces the extremal.
- Negative controls (statements that must fail):
  - slab [1, 7], W = [7/9, 8/9]: 0.0167 (FALSE, as expected).
  - slab [2, 10] with the single S_B window [10/9, 16/9] and omega >= 1: 0.0885 (FALSE). This also explains why S_B
    needed the floor omega >= 8 and then had a thin margin.

## 5. Other candidates from the brief

| # | idea | verdict | label |
|---|---|---|---|
| (1) | narrow sub-slabs with a structural lemma | DONE as Lemma Z. The V9b rigidity was z_1 being nearly constant; Lemma Z makes z_1 exactly absent | PROVED (lemma) + MEASURED (margins) |
| (2) | another time runner (z_2 or z_6) | not pursued. z_2 as time runner gives z_1/z_2 < 1, outside the unit-mode base rows (rho <= 1). z_6 as time runner gives windows of width ~1/z_6: that is the G1/gap route, already capped at ~12-14 (CAP_LEMMA section 6) | NEGATIVE (by inspection) |
| (3) | where the margin is small in z_1 | margin rises steadily with z_1: worst on [1, 2] and [2, 3]. Minimisers sit at omega_1..omega_4 in [1.2, 4] with ratios near 4/3, 5/4 and omega_5 at its floor or free | MEASURED |
| (4) | finite ratio set | not needed after Lemma Z. The [1, 2] minimiser at R = 40 has omega_4 = 63/16 and min exactly 1/8. No finite-set lemma attempted | open |
| (5) | lower bound on worst margin as a function of z_1 | only the measured table above; no proved bound | MEASURED |
| - | wider slabs (fewer statements) | NEGATIVE: wide slabs shrink W, e.g. [2, 10] gives 0.0885 < 1/9 | MEASURED |

## 6. Recommended next engine run (T2 Sonnet, through small_job0.sh like the pilot)

1. Window-shape control first (it tests windows above 1 and several windows in unit mode):
   `n6c9d n=6 D=9 zp=1 wins=0:10/9~16/9 xrow=10:0:0:0:0:-16 "il=$P5;$M4" icl=127 id=CTL_Z $OPT thr=3 wall=600 cert=1`
   This must report bad >= 1 (MEASURED false, 0.0885).
2. `run_z.sh 2 40` (Z9_2, the slab that replaces S9B's middle). Success: COMPLETE, bad = 0, unres = 0 (or unres removable
   by resfix), well under the S9B node count (6.2M without draining).
3. If 2 succeeds: `run_z.sh 1 40`, then `run_z.sh 3 40` .. `run_z.sh 6 40`.
4. Then chk9 needs table entries Z9_k_R40 (the windows, plus the one extra root row 9b - 9R rho_6 >= 0 at scale 9), together with the port controls.

Success overall = all six COMPLETE with bad = 0 and unres = 0, then chk9 PASS. Together with m6_40 (z_6 <= 40), this
replaces V9a in the Theorem 6 decomposition (OPUS_CAI67 section 3, step 2). Steps 3-5 there are unchanged.

## 7. What this relies on that is not certified

- Z9_1..Z9_6 themselves: now certified by chk9 (PASS, hardened re-run PASS with the same hashes; see THEOREM6). Originally conjectures with MEASURED margins only.
- That n6c9d and chk9 handle several windows in unit mode and window ends above 1 correctly. Read from source, untested;
  the control in step 6.1 tests the engine side, and chk9 needs its own control.
- m6_40 is EXACT (chk2) and already used; nothing new.
- Lemma Z: PROVED, one author, no reader yet.
- (Original text: no claim was made that Delta^1_6 = 1/9 is proved; for the current status see THEOREM6.)

## 8. Deviations

python3 was used only to patch my own Rust source (seconds). The searches ran as two small background shell loops
(f64 Rust, a few MB, about 40 min wall in total) writing into `z1_slab/out/`. No engine, checker or Lean run, and
nothing outside `z1_slab/`.
