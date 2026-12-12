# THEOREM6: corrected Theorem 6 (Delta^1_6 = 1/9), replacing OPUS_CAI67 section 3

Seat T2 Sonnet, 2026-12-12. This file replaces the text of OPUS_CAI67.md section 3 (which still names V9a_16 and says
"CONDITIONAL on two running certificates"; reader report READER2 B8). Labels per input:
PROVED (written proof, read by a reader), EXACT (exact arithmetic, output read), CHECKED-BY-OUR-CHECKER (a certificate that our own
checker chk9 / n6check accepts), CITED (taken from a source not re-derived here), LEAN (built module, axiom print read in the log).

**Lean status (updated after READER3).** The reduction (the five-case decomposition, Lemma Z, Lemmas A6 and U, the sorting step, and the
unconditional upper bound F_1(w_6) <= 1/9) is built in Lean 4 in the development tree, with axioms propext, Classical.choice and Quot.sound only
(no sorry, no native_decide). The final theorem is `delta1_six_eq_of_cases` (also `delta1_six_eq_of_unit`) with ten explicit hypotheses
(HM6_40, HZ1..HZ6, HV9b, HP1, HL23). It is built in the development tree, not in a from-scratch CI run. The ten hypotheses are not proved in Lean.

## Statement
Delta^1_d := inf_{z in [1,inf)^d} F_1(z) (Lean `oneRoundConst`); F_1 is Rifford's F_N at N = 1 with the unit runner included.

**Theorem 6.** For every z in [1, infinity)^6, F_1(z) >= 1/9, where F_1(z) = sup_{t in [0,1]} min(||t||, ||t z_1||, ..., ||t z_6||)
(the unit runner is included; equivalently some lambda in [1/9, 8/9] has ||lambda z_i|| >= 1/9 for i = 1..6 and ||lambda|| >= 1/9, as in the
checker frame). Equality is attained: F_1(w_6) = 1/9 exactly at
w_6 = (642780, 803475, 514224, 369499, 283329, 462079)/100000 (EQUALITY/RESULT.md). Hence Delta^1_6 = 1/9.

## Proof (z sorted, z_1 >= 1)
| case | region | closed by | label |
|---|---|---|---|
| 1 | z_6 <= 40 | method M, `chk2 6 40 0 rat 1 9` (m6_40) | decided by our exact search program chk2 (method M); no re-checkable certificate (below) |
| 2 | z_1 in [1, 27/4], z_6 >= 40 | Lemma Z + six slab statements Z9_1..Z9_6 (R = 40) | Lemma Z PROVED+READ; six statements CHECKED-BY-OUR-CHECKER |
| 3 | z_1 in [27/4, 81/8] | z_2 <= (89/9) z_1: Lemma A6 with p = 1 (423/64 < 27/4); else Lemma U (47/7 < 27/4) | Lean-reduced; inputs P1, L2_3 CHECKED-BY-OUR-CHECKER (n6check, N_6 release) |
| 4 | z_1 in [81/8, 100/9], z_6 >= 40 | z_2 > (89/9) z_1: Lemma U; else V9b_40 (unit frame, chk9) | Lemma U Lean-reduced given L2_3 (CHECKED-BY-OUR-CHECKER, N_6 release); V9b_40r CHECKED-BY-OUR-CHECKER (repaired copy) |
| 5 | z_1 >= 711/64 | Lemma A6 with p >= 2 (z_2 <= (89/9) z_1) or Lemma U | Lean-reduced; inputs P1, L2_3 CHECKED-BY-OUR-CHECKER |

Coverage of the z_1 axis for z_6 >= 40: [1, 27/4] (2), [27/4, 81/8] (3), [81/8, 100/9] (4), [711/64, infinity) (5); 711/64 = 11.109 < 100/9 = 11.111, so cases 4 and 5 overlap and there is no gap. z_6 <= 40 is case 1 for all z_1.
The slabs of case 2 cover [1, 27/4] as [1,2], [2,3], [3,4], [4,5], [5,6], [6,27/4]. V9a_16 is no longer an input.

## Case 1: m6_40 (Job 1, M6_40/RESULT.md)
Program: `general_law/check_opus2/bin/chk2` (method M; NOT n6_exact/chk2), sha256 9edbd835d0d62bffb401f53b1ce228b1e28edbd75386728dd9a68915671fd128.
Command: `small_job0.sh 400 LOGDIR m6_40 chk2 6 40 0 rat 1 9`. Output verbatim: `d=6 R=40 mode=rat theta~0.111111111111 mmax=36 nodes=1200202 found=0 certified_prunes=467641923 uncertified_explored=0 closing_uncertified=0 ...`,
byte-identical to the earlier log. Controls on the same binary: [1,16]^6 at 0.11111112: found=1 (20-arc chain); [1,16]^6 at 1/9: found=0, 11,813 nodes.
Label: one search program of ours, no re-checkable certificate; reproduced byte-identical (same binary re-run); control found=1 on a false statement ([1,16]^6 at 0.11111112).
Soundness of method M was read once (CHECK_OPUS2 section 1, a T2 seat: "Soundness of method M: CORRECT"). The second implementation (cellsx) was compared only on [1,16]^6 at 0.11111111, not on [1,40]^6 at exactly 1/9; no independent re-implementation was run on [1,40]^6 at 1/9. The box contains the extremal point, where equality holds exactly.

## Case 2: Lemma Z and the six slab statements (Z1_SLAB.md, READER2.md)
**Lemma Z** (Z1_SLAB.md section 1; PROVED; re-checked by the reader READER2 case 2): for 1 <= a < b < 8a, W a finite union of closed intervals each inside some
[k+1/9, k+8/9] and inside [b/9, 8a/9], if Z(W; R/b) holds (for every omega in [1,inf)^5 with max omega >= R/b some s in W has ||s omega_i|| >= 1/9, all i) then every sorted z with
z_1 in [a,b], z_6 >= R has F_1(z) >= 1/9 (take lambda = s/z_1).
Statements (windows scale 9; root row x: b - R rho_6 >= 0 i.e. omega_5 >= R/b; engine command in `z1_slab/run_z.sh`, n6c9d n=6 D=9 zp=1 ... thr=3 wall=3000 cert=1):

| id | slab | W | extra root row (scale 9) | cert dir |
|---|---|---|---|---|
| Z9_1_R40 | [1,2] | [2/9,8/9] | 18 - 360 rho_6 | z1_slab/runs/Z9_1_R40 |
| Z9_2_R40 | [2,3] | [3/9,8/9] + [10/9,16/9] | 27 - 360 rho_6 | runs/Z9_2_R40 |
| Z9_3_R40 | [3,4] | [4/9,8/9] + [10/9,17/9] + [19/9,24/9] | 36 - 360 rho_6 | chk/Z9_3_fix (repaired copy) |
| Z9_4_R40 | [4,5] | [5/9,8/9] + [10/9,17/9] + [19/9,26/9] + [28/9,32/9] | 45 - 360 rho_6 | runs/Z9_4_R40 |
| Z9_5_R40 | [5,6] | [6/9,8/9] + [10/9,17/9] + [19/9,26/9] + [28/9,35/9] + [37/9,40/9] | 54 - 360 rho_6 | runs/Z9_5_R40 |
| Z9_6_R40 | [6,27/4] | [7/9,8/9] + [10/9,17/9] + [19/9,26/9] + [28/9,35/9] + [37/9,44/9] + [46/9,48/9] | 243 - 1440 rho_6 | runs/Z9_6_R40 |

The checker's table (spec() `Z9_`) pins windows and root row for each id and rejects a header that differs (READER2 A2 compared with run_z.sh). W for slab k lies in [b/9, 8a/9]: e.g. slab 6 uses ceil(27/4)/9 = 7/9 and 8*6/9 = 48/9.
Z9_3 note: the original Z9_3 run ended with one UNRES item; the repaired copy `chk/Z9_3_fix` replaces two done.log lines after re-running two items with a modified engine (`chk/eng_fix`, resfix3*.sh). The engine variant is outside the trust base; the checker alone certifies the final tree (READER2 section on Z9_3 repair).

Verdicts (full mode, thr=2, table `cai67/cert9/certified9.tab`, original ported chk9 `chk/target2/release/chk9` and hardened copy `final/chk_hard/target/release/chk9`):
| id | PASS hash (original ported chk9) | hardened chk9 re-run | nodes |
|---|---|---|---|
| Z9_1_R40 | 8b45e43c6e5f9b75 | PASS, same hash | 10,199 |
| Z9_2_R40 | 46bdd3715c53133d | PASS, same hash | 3,073,608 |
| Z9_3_R40 (Z9_3_fix) | 6149bb1336a87b15 | PASS, same hash | 20,435,002 |
| Z9_4_R40 | 51fd08b819bf74b5 | PASS, same hash | 118,416 |
| Z9_5_R40 | 9bfa2daf9974667a | PASS, same hash | 447,220 |
| Z9_6_R40 | 2f2b8302d3132f4c | PASS, same hash | 1,901,821 |
All six: `matches the checker's table`, pinned, failures = 0, dead = close_empty = 0 (chk_hard/VERDICTS.md, verdict_*.txt). V9b_40r: PASS under the ported chk9 (two runs, hash 24e04611565b5b2f); re-check under the hardened chk9 pending (see the V9b_40r entry in the section on cases 3 to 5).

## Case 3 to 5 inputs (P1, L2_3: CHECKED-BY-OUR-CHECKER; Lean reduction)
**Lemma A6** (OPUS_CAI67 section 1; PROVED by the author, RE-DERIVED by the reader READER2 B3, B5, B6) from P1 = St(6; W_3) at level 1/8 (N_6 release, n6check VERDICT PASS, hash fec8502f87e76d03; CHECKED-BY-OUR-CHECKER, not an external citation). Lemma W' (FABLE_N6C 3.1) is not used: READER2 B6, READER3, and the Lean proof does not invoke it.
**Lemma U** (FABLE_N6F 1.3, RE-DERIVED by the reader) from L2_3 = St(5; {2,3,4,5} x {0}) at 1/8 (hash 1508d49ff259bb09; N_6 release, n6check PASS; CHECKED-BY-OUR-CHECKER).
**V9b_40r**: unit frame, 81/8 <= z_1 <= 100/9, z_2 <= (89/9) z_1, z_6 >= 40, 23,580,048 nodes; the verdict prints items=88 (done.log has 89 lines, the seed line being one of them); original chk9 PASS hash 24e04611565b5b2f (cert9/V9b_40r.verdict), re-run by the T2 seat of the Z-chain (chk/v9b_mine.verdict, 114 min) PASS same hash.
Repair record (READER3 item 5): V9b_40r is not the engine's raw output. V9b_40 ended with unres = 2 (item 39199f9306a231ed). V9b_40r is the copy after `resfix` (cai67/r2_resV9b.sh, which reruns with `resfix=39199f9306a231ed`): 2 grafts; done.log line 89 changed from unres 2 to 0 (one log line edited); done.log hash 2c0e79119ccfb1e4 -> 3c85b305d46351a5 (done.log.orig kept beside done.log). Same treatment as Z9_3: repaired copy, the engine is outside the trust base, the checker alone certifies the final tree. (No separate NOTE file exists for V9b_40r; cert9/V9a_16.NOTE.txt concerns only the stopped V9a_16 run, superseded by the Z9 slabs.)
Hardened re-check of V9b_40r: PENDING. Expected hash 24e04611565b5b2f. TODO-FILL when verdict_V9b_40r.txt is non-empty (print the hdrhash too). If the hash is not reproduced, the claim must be withdrawn until resolved. Public wording: "V9b_40r: PASS under the ported chk9 (two runs, hash 24e04611565b5b2f); re-check under the hardened chk9 pending".
The eight D = 9 lists L1a..L2_3 (chk9 PASS, `cai67/cert9`) are menus for Lemma ICW inside the Z9 and V9b certificates (the table `certified9.tab`).

## Equality (Job 2, EQUALITY/RESULT.md)
w_6 = p6/100000 with p6 = [642780, 803475, 514224, 369499, 283329, 462079] (Lean `CoveringEffective.lean` p6, theorem `level_six`). My exact-fraction Rust program (every kink and every pairwise crossing enumerated,
i128 fractions, overflow-checked) gives F_1(w_6) = 1/9 exactly, attained at t = 40000/289251, 50000/289251, 140000/289251, 175000/289251. EXACT (own program). The upper bound F_1(w_6) <= 1/9 is Lean-proved without hypotheses (`F1d_w6_le`, using `level_six`, replayed in the same build).

## Status of the whole
Jobs 1 and 2 succeeded (case 1 re-run and saved; equality exact). Given that, and given the inputs labelled above, the evidence assembled here is:
**Delta^1_6 = 1/9 is a computer-assisted proof, not peer reviewed.** The Lean-built reduction (development tree, standard axioms, not a from-scratch CI run) reduces the lower bound to ten finite statements; the ten statements are accepted only by our own checkers (chk9 for Z9_1..Z9_6 and V9b_40r, n6check for P1 and L2_3, chk2 for the box [1,40]^6). Two certificates (Z9_3, V9b_40r) were completed by a modified engine; the checker alone certifies the final trees. The soundness arguments of these checkers at level 1/9 (Lemmas P, M, cascade, ICW) are written proofs, read by one reader; nobody re-derived Lemma P, Lemma M or the cascade at delta = 1/9. No independent implementation or referee has checked them. Do not call this verified. The hardened-checker re-run of V9b_40r is pending (TODO-FILL above).

## What remains unread or unverified
- Soundness proofs behind chk9/n6check (Lemma P, Lemma M, cascade, Lemma ICW) were read by READER2 (only the port diff and the six verdicts), not by me; the original N_6 checker is trusted from the N_6 release.
- Method M and chk2 (case 1): soundness read once (CHECK_OPUS2 section 1: CORRECT); the run was reproduced; no independent re-implementation at [1,40]^6 and 1/9.
- P1 and L2_3 at 1/8 are N_6 release inputs (CHECKED-BY-OUR-CHECKER), not re-run; the V9b_40r hardened re-run is pending.
- Z9_3 and V9b_40r: repair by a modified engine (outside trust base; the final trees are checker-certified).
- chk9 latent hazard H4 (DEAD then CLOSE 1) is closed in the hardened copy by rejection; no certificate here exercises it (dead = close_empty = 0 in every verdict), and I have no synthetic certificate that exercises it, so the new rejection is untested by a positive control.
- The reader mutation controls z1_rename, z4_perm, z4_narrow, z4_rowR and the Z control z2_dropwin now REJECT at the unpinned-id gate, so under the hardened binary they no longer exercise the walk (the earlier binary rejected them inside the walk: READER2 A6).
- Lean covers the reduction only, not the ten finite statements. No independent referee.
