# The one-round constant Delta^1_6 = 1/9 for six runners: computer-assisted proof, certificates, and a conditional Lean 4 theorem

2026-12-12. Author: Vico Bonfioli. Licence: CC-BY-4.0 (`LICENSE.md`). **Not peer reviewed.** Version 1.0.0 (local staging, not yet published).
Companion for Prof. Rifford and any interested reader to the result **Delta^1_6 = 1/9**, obtained by our own checkers (not by Lean), together with a Lean 4 file set that assembles the argument **conditionally** on ten explicit hypotheses.

## Statement

For every z in [1, infinity)^6, F_1(z) = sup over t in [0,1] of min(||t||, ||t z_1||, ..., ||t z_6||) is at least 1/9, and equality is attained at
w_6 = (642780, 803475, 514224, 369499, 283329, 462079)/100000. Hence Delta^1_6 = 1/9. Written proof and labels per input: `docs/THEOREM6.md`.

## Status table

| Item | State |
|---|---|
| Conditional Lean theorem `delta1_six_eq_of_cases` (`lean/.../Six/Assembly.lean`) | proved in Lean from the ten hypotheses below; the file states that nothing else is assumed (no `sorry`, no `native_decide`, no new axiom). **Not built stand-alone in this repository** (see "Lean files") |
| Lemma Z (slab elimination of z_1, `Six/LemmaZ.lean`), Lemmas A6 and U (`Six/Lemmas.lean`) | proved in Lean in the development tree, conditional where the lemma statements say so; not rebuilt here |
| Equality half (F_1(w_6) = 1/9) | Lean: via `level_six` (module `LRSpectrumFull.CoveringEffective`, covering-at-infinity release); also exact-fraction Rust program `src/equality`, output `data/eq_output.txt` (`docs/EQUALITY.md`) |
| Ten explicit hypotheses HM6_40, HZ1..HZ6, HV9b, HP1, HL23 | **hypotheses in Lean, not proved in Lean**; each is discharged only by a computation in the list below, or by the Rifford N_6 release (HP1, HL23) |
| Computer-checked by our own checkers only | see next table; no independent referee, no Lean proof of these computations |
| Fidelity of the Lean hypothesis statements against the engine/checker input headers | checked by a script, all items MATCH (`docs/FIDELITY.md`); this is a consistency check, not a proof |
| Hardened-checker re-run of V9b_40r | **pending, TODO-FILL**: `verdict_V9b_40r.txt` was empty at assembly time (2026-12-12, the hardened `chk9` run on `V9b_40r` was still running); fill in the hash and verdict when it finishes |

## Computer-checked inputs (our own checkers only)

| Hypothesis | Case | Certificate / run | Original checker verdict (hash) | Hardened checker (`src/chk_hard`) |
|---|---|---|---|---|
| HM6_40 | 1, z_6 <= 40 | method M, `chk2 6 40 0 rat 1 9`, log `docs/M6_40.md` | n/a (exact search, 1,200,202 nodes, found=0) | n/a |
| HZ1 | 2, slab [1,2] | Z9_1_R40 | PASS 8b45e43c6e5f9b75 | PASS 8b45e43c6e5f9b75 |
| HZ2 | 2, slab [2,3] | Z9_2_R40 | PASS 46bdd3715c53133d | PASS 46bdd3715c53133d |
| HZ3 | 2, slab [3,4] | Z9_3_fix (repaired copy of Z9_3_R40) | PASS 6149bb1336a87b15 | PASS 6149bb1336a87b15 |
| HZ4 | 2, slab [4,5] | Z9_4_R40 | PASS 51fd08b819bf74b5 | PASS 51fd08b819bf74b5 |
| HZ5 | 2, slab [5,6] | Z9_5_R40 | PASS 9bfa2daf9974667a | PASS 9bfa2daf9974667a |
| HZ6 | 2, slab [6,27/4] | Z9_6_R40 | PASS 2f2b8302d3132f4c | PASS 2f2b8302d3132f4c |
| HV9b | 4, z_1 in [81/8,100/9] | V9b_40r | PASS 24e04611565b5b2f (`data/verdicts_original_checker/verdict_V9b_40r_chk9.txt`) | **pending, TODO-FILL** |
| HP1, HL23 | 3, 5 | P1 = St(6; W_3) and L2_3 = St(5; {2,3,4,5} x {0}) at 1/8 | from the Rifford N_6 release (rifford-n6 v1.1.0), n6check PASS hashes fec8502f87e76d03 and 1508d49ff259bb09 as recorded in `docs/THEOREM6.md`; not re-run here | not re-run |

Verdict files: `data/verdict_*.txt` (hardened checker), `data/verdicts_original_checker/` (original ported checker). `verdict_Z9_3_rest.txt` there is the verdict of the *first, incomplete* Z9_3 run (REJECT, one UNRES record); it is kept to document why the repaired copy exists. In the Z9_3 repair, two `done.log` lines were replaced after re-running two items with a modified engine; the engine is outside the trust base and the checker alone certifies the final tree (`docs/THEOREM6.md`, `docs/readers/READER2.md`).

## Five-case decomposition (z sorted, z_1 >= 1)

1. z_6 <= 40: method M (HM6_40).
2. z_1 in [1, 27/4], z_6 >= 40: Lemma Z plus the six slab statements HZ1..HZ6 (windows scale 9, R = 40).
3. z_1 in [27/4, 81/8]: Lemma A6 with p = 1 (if z_2 <= (89/9) z_1), else Lemma U; uses HP1, HL23.
4. z_1 in [81/8, 100/9], z_6 >= 40: Lemma U if z_2 > (89/9) z_1, else HV9b.
5. z_1 >= 711/64: Lemma A6 with p >= 2 or Lemma U. (711/64 < 100/9, so cases 4 and 5 overlap.)

## Lean files (`lean/LRSpectrumFull/Delta5/Six/{Statements,LemmaZ,Lemmas,Assembly}.lean`)

Copied unchanged from the development tree. **They are not built stand-alone here**: there is no lakefile or Mathlib pin in this repository. Their imports, read from the files:

| Module imported | By | Supplied by |
|---|---|---|
| `LRSpectrumFull.RiffordN6.Main` | Statements | rifford-n6 v1.1.0 release |
| `LRSpectrumFull.Delta5.Statement` (itself imports `LRSpectrumFull.RiffordN5.Rules`) | Statements | rifford-n5-lean release. **TODO-FILL: confirm that `Delta5/Statement.lean` is shipped there; it was found only in the development tree** |
| `LRSpectrumFull.CoveringEffective` | Assembly | covering-at-infinity, DOI 10.5281/zenodo.24953580 |
| `LRSpectrumFull.Delta5.Six.Statements`, `.LemmaZ`, `.Lemmas` | internal | this repository |

To build, place the four files in a checkout that contains those modules (the development tree `programme/lean-mathlib` does) and build the single module `LRSpectrumFull.Delta5.Six.Assembly`.

## What is not claimed

- No Lean proof of any of the ten hypotheses; the theorem is conditional on them.
- No independent referee: the certificates are accepted only by our own checkers (`chk9`, `n6check`, `chk2`, and the hardened copy). Their soundness proofs were read by one reader seat only for the port diff and the verdicts (`docs/readers/`).
- Method M (case 1): the run was reproduced, its soundness proof and the cross-check of two implementations were not re-read.
- The sorted-z reduction and Lemmas A6/U are proved in prose and in Lean in the development tree, but the Lean files here have not been rebuilt in this repository.
- Hardened re-run of V9b_40r is not finished (TODO-FILL above). A latent checker hazard (H4, DEAD then CLOSE 1) is rejected in the hardened copy but no certificate exercises it.
- No claim about priority or novelty of the value 1/9 relative to the literature.

## Cost map for a Lean port

Rough order of difficulty, most to least: V9b_40r (23.6 million nodes) and Z9_3 (20.4 million nodes) are the largest certificates; Z9_2 (3.1 million) and Z9_6 (1.9 million) next; Z9_1, Z9_4, Z9_5 are small (10 thousand to 447 thousand nodes). The method-M search of case 1 (1.2 million nodes, 467 million certified prunes) is of a different kind. These counts are checker node counts, not Lean cost estimates. Prof. Rifford, or anyone else, is warmly invited to take over any of these pieces (a Lean port of a checker, a smaller certificate, an independent re-implementation, or a referee reading of the lemmas).

## AI disclosure

The code, computations and text in this repository were produced by Claude (Anthropic). The questions and directions were set by the author, Vico Bonfioli. Nothing here has been peer reviewed.

## Layout

See `docs/FILES.md`. Large certificates are release assets, hash-pinned in `data/SHA256SUMS` and `data/ASSETS.md`. Check files with `scripts/verify_hashes.sh`.

Related releases (this record is a supplement to them): 10.5281/zenodo.25103754, 10.5281/zenodo.25022471, 10.5281/zenodo.24953580.


## Dependencies
`lean/LRSpectrumFull/Delta5/Statement.lean` (the one-round statement definitions, 190 lines, imports only `RiffordN5.Rules`) was not part of an earlier release and is included here. The remaining imports (`CoveringEffective`, `RiffordN5.Rules`, `RiffordN6.Main`) are in the rifford-n6 v1.1.0 release (DOI 10.5281/zenodo.25103754). The Lean files here have been built in the development tree, not in a from-scratch CI run.
