🔥(3) ➖ | 🔥(3) Z-slab checker port and the Theorem 6 assembly read line by line: no logical gap found in cases 1-5, and 9 new discriminating chk9 controls all behave as required; ➖ four latent checker hazards found, none of them reached by the six Z9 verdicts.

# READER2: independent read of the Z-slab chain (chk9 port, Z9 verdicts, Delta^1_6 assembly)

Independent T1 reader seat (Opus), 2026-12-12, about 22:00. Tier T1. I read CLAUDE.md, MATH_RULES V10.1 (parts on labels,
review and signals), Z1_SLAB.md, reader/READER.md, run_z.sh, ctl_z.sh, chk/chk9_Z.diff, chk/src/main.rs (all 589 lines),
the original cai67/chk9/src/main.rs (by full `diff`), cai67/chk9_port.diff (the 14-hunk D=9 port, owed a reader since
OPUS_CAI67 section 7), every verdict and log in chk/ (verdict_Z9_*, logs/*.out, ctl/*, CONTROLS_V9B.md), the Z9_3 repair
trail (resfix3*.sh, Z9_3_fix/done.log against runs/Z9_3_R40/done.log), OPUS_CAI67.md sections 0-3 and 6-8, FABLE_N6F 1.1
(Lemma ICW) and 1.3 (Lemma U), FABLE_N6C 3.1 (Lemma W'), the P1 header and verdict of the N_6 release, and the m6_40 log.

I did not run the engine. I ran the ported chk9 binary (`chk/target2/release/chk9`, read-only) only on small mutated
copies of Z9_1 (10k nodes) and Z9_4 (118k nodes), through `n6_exact/small_job0.sh` (300 MB ceiling, peak RSS 7 MB,
about 20 s in all). My own code: `reader2/tools/fnv.c` (FNV-1a of a file, matches done.log), `tools/mkctl.sh`,
`tools/runctl.sh`. Output: `reader2/logs/runctl.out`. No Python, no /tmp, nothing written outside `reader2/`.
I touched no running process.

Verdict labels: PASS / FIX NEEDED / UNPROVED. Evidence labels: EXACT (exact computation, read output), READ (source or
text read by me), RE-DERIVED (proof checked step by step by me).

## Summary table

| # | point | verdict |
|---|---|---|
| A1 | The only semantic change of the Z port is the statement table (Z9_k_R, CTL_Z) plus a printed note | PASS (READ, full diff). chk9_Z.diff omits the 4-line PINNED-note hunk: FIX NEEDED (record only) |
| A2 | Table windows and root rows equal run_z.sh, slabs 1-6 (slab 6 xrow 27:0:0:0:0:-160) | PASS (READ; also confirmed by the six PINNED lines) |
| A3 | No path to PASS with a header that differs from its table row, a missing item, an UNRES or a BAD record | PASS for table ids in full mode. FIX NEEDED: two latent PASS paths (unpinned id, only/fromitems mode), not used by any Z9 verdict |
| A4 | Each Z control rejected for its stated reason | PASS with caveats: z2_dropwin and all byte flips (here and in ctl9) reject for incidental reasons. New semantic controls added (A6): PASS |
| A5 | Cell coverage of the walk; what multi-window / above-1 shapes exercise that V9b did not | PASS; one latent soundness hole (DEAD then CLOSE 1), not exercised (dead = close_empty = 0 in every verdict) |
| A6 | New discriminating controls (window permutation, window shrink, root row, byte flips with recomputed hashes, unpinned rename) | PASS: 8/8 mutations rejected, 6 of them by an exactly false facet or a parse error inside the walk; rename PASSES unpinned as predicted |
| A7 | The 14-hunk D=9 port (cai67/chk9_port.diff) | PASS (READ): every level-dependent constant is ported; only stale comments remain |
| B1 | Case 1: z_6 <= 40 by m6_40 | UNPROVED by me (input not re-read; label EXACT is the author's). Record fix needed |
| B2 | Case 2 replaced by Z9_1..Z9_6 (R = 40) + m6_40 | PASS (Lemma Z re-checked; six chk9 PASS, pinned, full mode) |
| B3 | Case 3: z_1 in [27/4, 81/8] | PASS (A6 with p = 1, or Lemma U; RE-DERIVED) |
| B4 | Case 4: z_1 in [81/8, 100/9] | PASS (Lemma U, or V9b_40r chk9 PASS with z_6 >= 40; z_6 < 40 is case 1) |
| B5 | Case 5: z_1 >= 711/64 | PASS (A6 with p >= 2, or Lemma U; RE-DERIVED) |
| B6 | Lemma A6, Lemma U, Lemma ICW, Lemma W' | PASS (RE-DERIVED). W' is not needed in A6 beyond the direct computation |
| B7 | The equality half (some z with F_1(z) = 1/9) | UNPROVED here: cited as F_1(w_6) = 1/9, no exact evaluation read |
| B8 | OPUS_CAI67 section 3 as written | FIX NEEDED (text stale: still names V9a_16 and says "CONDITIONAL on two running certificates") |

## PART A. The checker port

### A1. Diff. PASS; record FIX NEEDED

`diff cai67/chk9/src/main.rs z1_slab/chk/src/main.rs` gives exactly two hunks:
1. the spec() table: the `Z9_` arm (n = 6, unit, windows (0, lo, hi) at scale 9, one extra row
   `[9 bn, 0, 0, 0, 0, -9 bd R]`) and the `CTL_Z` arm (window (0,10,16), row `[90,0,0,0,0,-144]` = 9(10 - 16 rho_6));
2. four lines in main() that push a "PINNED statement" note built from `sp` (printing only; reads, never writes).
xlp.rs and Cargo.toml are byte-identical to the original. `chk/target2/release/chk9.d` names `z1_slab/chk/src/main.rs`
and `xlp.rs`; the binary (18:56:15) is newer than the source (18:08:20), and it contains the PINNED string. All six Z9
verdicts and the controls used target2. (`chk/target/release/chk9`, built 17:52 before the note hunk, was used only for
the V9b re-check; same table semantics.) The mutant `mut/src/main.rs` differs from src in one character
(slab-2 window 3 -> 4), as stated.

FIX NEEDED (record): `chk/chk9_Z.diff` contains only hunk 1. Regenerate it with the PINNED hunk so the file matches the binary.

### A2. Table = run_z.sh. PASS

| slab | run_z.sh W | table w | xrow (run_z.sh) | table row (x9) |
|---|---|---|---|---|
| 1 | 2/9~8/9 | (2,8) | 2:0:0:0:0:-40 | [18,...,-360] |
| 2 | 3/9~8/9, 10/9~16/9 | (3,8),(10,16) | 3:..:-40 | [27,...,-360] |
| 3 | 4~8, 10~17, 19~24 | same | 4:..:-40 | [36,...,-360] |
| 4 | 5~8, 10~17, 19~26, 28~32 | same | 5:..:-40 | [45,...,-360] |
| 5 | 6~8, 10~17, 19~26, 28~35, 37~40 | same | 6:..:-40 | [54,...,-360] |
| 6 | 7~8, 10~17, 19~26, 28~35, 37~44, 46~48 | same | 27:0:0:0:0:-160 | [243,0,0,0,0,-1440] |

Slab 6: 9*27 = 243, 9*4*40 = 1440, i.e. 27 - 160 rho_6 >= 0, omega_5 >= 160/27 = 40/(27/4). Correct. Variable index:
a[1+v] = rho_{v+2}, so a[5] = rho_6 = 1/omega_5 (n = 6 unit frame: runner 1 is the time, runners 2..6 have speeds
omega_1..omega_5). The six verdicts print exactly these windows and rows, and `runs/Z9_3_R40/hdr.txt` equals
`chk/Z9_3_fix/hdr.txt`. Every window lies in good(1) and in [ceil(b)/9, floor(8a)/9] (re-checked by hand; slab 6:
b/9 = 3/4 <= 7/9, 8a/9 = 48/9).

### A3. Acceptance logic. PASS for table ids in full mode; FIX NEEDED for two latent paths

For an id that spec() knows, main() rejects unless n, unit, the window list (ordered) and the root rows (as a sorted
multiset, all NVMAX+1 entries) agree; parse_hdr also rejects nv inconsistent with n/mode. Lists in the header are not
compared with the spec, but every list a witness uses must appear verbatim (f and entries) in `certified9.tab`, whose
eight lines carry the hashes of the eight cert9 list verdicts (I compared them; all eight verdicts say "matches the
checker's table"). Then in full mode:
- tag 6 (UNRES) and tag 7 (BAD) return Err inside walk(), whatever any flag says;
- a done.log line with bad + unres != 0 rejects before the walk (fields 9, 10; unparsable counts default to 1);
- a referenced item without a done line, a missing or hash/size-mismatched piece, a referenced-twice item, trailing
  bytes, or refd != done-keys all reject.
I found no path to PASS with a mismatched header, a missing item, an UNRES or a BAD record for a table id in full mode.

Latent PASS paths (not used by any Z9 verdict, but they print the word PASS):
- **H1 unpinned id.** If spec(id) is None the header is trusted and the run can end in `VERDICT PASS` with only a note.
  EXACT: `ctl/z1_rename` (Z9_1 with id `Z9_1x_R40`) gives VERDICT PASS, hash 8b45e43c6e5f9b75 (the same hash as Z9_1).
  The Z9 id parser also returns None for malformed suffixes (e.g. `Z9_1_R40x`), so a typo falls into this path.
  FIX: print `VERDICT PASS-UNPINNED` (or exit nonzero) when the id is not in the table.
- **H2 only= / fromitems= mode.** Items outside the set are walked with noprove, done.log lines with unres != 0 are
  admitted, and the run still prints `VERDICT PASS` after a one-line note. FIX: print `VERDICT PARTIAL` in these modes.
  None of the PASS verdicts used them (chkz.sh and the chkz3b run are full mode; no "only-mode" note in any verdict file).
- **H3 statement hash excludes the header.** The hash is over (item id, piece hash) only, so different statements can
  share a hash (L1a and L1d: 50f06dc916eca5ba; my rename above). FIX (minor): fold the header lines into the hash.

### A4. The Z controls: reasons

| control | result | reason given | reader's verdict |
|---|---|---|---|
| falseZ_raw | REJECT | done.log seed line: 410 bad/unres | right reason, but it is the engine's own count |
| falseZ_zeroed | REJECT | BAD record inside the walk | right reason (walk-level, done.log counts zeroed) |
| z2_hdrwin | REJECT | header differs from table | right reason |
| z2_dropwin | REJECT | "window index" | INCIDENTAL: id renamed to non-table `Z9_2x_R40` and window 0 removed, so witnesses that name window 1 fail an index check before any facet is tested. It does not show that a smaller W fails semantically |
| z2_hashflip | REJECT | piece hash mismatch with done.log | right reason for what was done (done.log hash edited); tests only the hash binding |
| z2_delitem | REJECT | missing piece file | right reason |
| mutated table (3/9 -> 4/9) | REJECT | header differs from table | right reason |
| ctl9 byte flips (CONTROLS_V9B.md) | REJECT | flip 9000: seed hash mismatch; 40, 2000 not inspected | INCIDENTAL: done.log was not re-hashed, so the walk was never tested |

The engine-side CTL_Z control (bad >= 1 on a false statement with a window above 1) is in reader/READER.md (EXACT bad point).

### A6. New controls by this reader (EXACT, `reader2/logs/runctl.out`)

Streams were changed and the done.log size and hash recomputed (`tools/fnv`), so the walk itself must catch the change.

| control | mutation | result |
|---|---|---|
| z1_flip_40 | Z9_1 seed byte 40 xor 4, re-hashed | REJECT: window index (parse) |
| z1_flip_5000 | byte 5000 | REJECT: leaf facet 4 FALSE, exact point given |
| z1_flip_60000 | byte 60000 | REJECT: unknown witness kind |
| z1_flip_110000 | byte 110000 | REJECT: leaf facet 16 FALSE, exact point given |
| z4_flip | Z9_4 largest piece, byte 777, re-hashed | REJECT: mask is not the k slowest |
| z4_perm | Z9_4 windows in reversed order (id Z9_4p_R40) | REJECT: leaf facet 1 FALSE (exact point), after 37 nodes |
| z4_narrow | window [10/9,17/9] -> [11/9,17/9] (id Z9_4n_R40) | REJECT: leaf facet 2 FALSE (exact point), after 17 nodes |
| z4_rowR | root row R 40 -> 35, i.e. omega_5 >= 7 (id Z9_4r_R40) | REJECT: leaf facet 9 FALSE (exact point) |
| z1_rename | id not in table, else identical | PASS, unpinned (hazard H1 confirmed) |

z4_perm is the control that matters for several windows: the witness's window index is bound to the right interval,
and a wrong interval is caught by the exact LP, not by an index check. z4_narrow and z4_rowR show the certificate uses
the window [10/9, 17/9] and the root row; nothing passes by accident.

### A5. Coverage of the cells, and what the Z shapes exercise for the first time. PASS; one latent hole

The walk starts from the header root (equal to the table row set). At a node with witness facets F_1..F_r: each tag-2/8/11
cut walks the child {h <= 0} and continues on {h >= 0}; a DEAD facet is proved >= 0 on the current cell; a leaf proves
every uncut facet >= 0 on the remaining cell; CLOSE 2 walks a new node on the continuation; items (tag 4) carry the
current rows to their piece, and coverage refd = done-keys makes each piece used exactly once. The closed pieces cover
the root cell, so every rho in it (hence every omega in [1, inf)^5 with omega_5 >= R/b) has a witness.

**Latent hole H4 (inherited from the N_6 checker).** CLOSE 1 pops the last row lr and proves -lr >= 0 on the cell.
After a tag-2 cut this is sound (the cell then lies in the child {h <= 0}, already walked). After a DEAD facet f it is
not: DEAD proved f >= 0, CLOSE 1 proves f <= 0, so the cell lies in {f = 0}, and it is closed with no witness covering
it. Only a lower-dimensional cell can be lost. It is not exercised: dead = 0 and close_empty = 0 in all six Z9 verdicts,
V9b_40r, and the N_6 P1 verdict. FIX: reject CLOSE 1 when the last cut is DEAD.

What several windows / windows above 1 newly exercise, read in the source:
- kind 0: the window index w > 0 and constants a8, b8 > 9. Facets are differences of interval ends; Lemma P, Lemma M and
  the cascade are translation invariant, nothing assumes the window is inside [0, 1]. Tested by z4_perm and z4_narrow.
- kind 2 (ICW): a separate window per entry (6-bit words, nw <= 6). Lemma ICW in zero-phase mode allows any window per
  entry (re-derived below), and the unit-mode branch correctly skips the dilation-equality check. kind 2 does not check
  that pw has no bits beyond the entries (kind 3 does); harmless, unused bits are ignored.
- Integer translates: the gap index m of a tracked runner is a free signed integer, and the time runner's own distance
  ||s|| >= 1/9 is not checked by chk9 at all; it is a property of the table windows (Lemma Z), checked by hand in A2.
- Lemma ICW for unbounded omega is now used in unit mode with several windows; z4 mutations reach kind-0 failures, so
  I have no control that isolates a kind-2 window mismatch. Not a gap in the argument; a missing control.

### A7. The D = 9 port of the N_6 checker (cai67/chk9_port.diff, 14 hunks). PASS (READ)

Every level-dependent constant moves 8 -> DD = 9: header scale, wl() window ends (9k+1, 9k+8), base rows, Lemma M digit
term n*9 (jump term 2d rho unchanged, = 2 delta d rho at scale 1/delta), cascade validity (DD - 2) rho (= (1 - 2 delta) rho),
tracked gaps (9m+1, 9m+8), ICW ends (9 kappa + 1, 9 kappa + 8) and the term 9 j j' rho_c, CW ends. A grep of the remaining
numeric literals finds no level constant left in code; only comments in kind 3 still say "scale 8" (cosmetic). The
table drops U/P1/P2a/P2b/FB and adds V9a_R and V9b_R; I re-derived the V9b rows (z_1 <= 100/9, z_1 >= 81/8,
z_2 <= (89/9) z_1, z_6 >= R). The level-general lemmas themselves (FABLE_SHRINK Lemma M, cascade) were not re-derived here.

### Z9_3 trail. PASS, record FIX NEEDED

runs/Z9_3_R40 still has unres = 1 in items bf07b03f53cc0bc1 and cb3bfeb33a48c92f. The certificate of record is
chk/Z9_3_fix: done.log.orig equals the run's done.log; only those two lines changed (unres 1 -> 0, new size and hash)
after resfix3 (cb3b) and resfix3c (bf07, with the modified engine eng_fix). The full-mode chk9 run on Z9_3_fix
(chkz3b, 3271 s) gives VERDICT PASS hash 6149bb1336a87b15, pinned, 154 items. The engine variant is outside the trust
base. FIX NEEDED (record): `verdict_Z9_3_rest.txt` is a stale only-mode REJECT from before the bf07 repair, under a name
that suggests a current result; rename it, and state in Z1_SLAB.md that Z9_3's certificate lives in chk/Z9_3_fix.

Z9 PASS hashes: 1 8b45e43c6e5f9b75, 2 46bdd3715c53133d, 3 6149bb1336a87b15, 4 51fd08b819bf74b5, 5 9bfa2daf9974667a,
6 2f2b8302d3132f4c. All full mode, all "matches the checker's table", failures = 0.

## PART B. The Delta^1_6 assembly (OPUS_CAI67 section 3, with case 2 replaced)

Setting: z in [1, inf)^6 sorted, F_1(z) >= 1/9 means some lambda in [1/9, 8/9] has ||lambda z_i|| >= 1/9 for all i.

**Case 1 (z_6 <= 40): m6_40.** UNPROVED by me. The log `logs/general_law/cai67/m6_40.out` reads d = 6, R = 40, mode = rat,
found = 0, uncertified_explored = 0, closing_uncertified = 0. Method M (check_opus2 header) decides "is there z with
1 <= z_1 <= ... <= z_6 <= R and F_1(z) < theta", with u_0 = 1 the unit runner, so its F_1 matches the one used here. I did
not re-read method M or its certificates. FIX NEEDED (record): the command line exists only as the string
`chk2 6 40 0 rat 1 9` in OPUS_CAI67; no script names the binary, and "chk2" collides with n6_exact/chk2. Save the
invocation and binary path.

**Case 2 (z_1 in [1, 27/4], z_6 >= 40): Lemma Z + Z9_1..Z9_6.** PASS. Lemma Z (Z1_SLAB section 1) re-checked: omega_i =
z_{i+1}/z_1 >= 1, omega_5 >= 40/z_1 >= 40/b; s in W gives lambda = s/z_1 in [(b/9)/z_1, (8a/9)/z_1] subset of [1/9, 8/9],
||lambda z_1|| = ||s|| >= 1/9 because W lies in good(1). The six closed slabs cover [1, 27/4]. The band z_6 in [16, 40]
that V9a_16 used to cover lies in case 1. V9a_16 is no longer an input.

**Case 3 (z_1 in [27/4, 81/8]).** PASS.
- z_2 <= (89/9) z_1: Lemma A6 with p = 1 needs z_1 in [9(5 + 7/8)/8, 9(1 + 1/8)] = [423/64, 81/8]; 423/64 = 6.609 < 27/4.
- z_2 > (89/9) z_1: Lemma U needs z_1 >= 47/7 = 6.714 < 6.75 = 27/4 and z_2 >= (89/9) z_1.

**Case 4 (z_1 in [81/8, 100/9]).** PASS. z_2 > (89/9) z_1: Lemma U (81/8 > 47/7). Otherwise, z_6 >= 40: V9b_40 (rows
z_1 <= 100/9, z_1 >= 81/8, z_2 <= (89/9) z_1, z_6 >= 40, re-derived from the scale-9 table), certificate V9b_40r chk9
PASS hash 24e04611565b5b2f (original binary, cert9/V9b_40r.verdict; and the seat's re-run, v9b_mine.verdict).
z_6 < 40: case 1.

**Case 5 (z_1 >= 711/64).** PASS. A6 with p >= 2: p = 2 gives [711/64, 153/8]; consecutive intervals overlap iff
9(5p + 39/8)/8 <= 9p + 9/8 iff p >= 279/216, true for p >= 2, so [711/64, inf) is covered. Otherwise Lemma U.
711/64 = 11.1094 < 100/9 = 11.1111, so cases 4 and 5 overlap. The z_1 axis is covered with no gap.

### B6. The lemmas (RE-DERIVED)

**Lemma A6.** PASS. P1 = St(6; W_3) on 89 rho_2 - 9 >= 0 at level 1/8 (header `real9_P1/hdr.txt`, n6check PASS
fec8502f87e76d03, matches the release README). Speeds 1 = omega_1 <= omega_2 <= 89/9, phases X_i = p omega_i (real;
only X_i mod 1 matters, since j is an integer). Over W_3, min (jp + k) = p (from (1,0); (2,-1) gives 2p - 1 >= p) and
max = 5 for p = 1 ((4,1)), 5p - 1 for p >= 2 ((5,-1)). So jp + tau lies in [p + 1/8, m_p + 7/8], and lambda = (jp + tau)/z_1
lies in [1/9, 8/9] exactly under the stated z_1 interval; lambda z_1 = jp + tau has distance ||tau|| >= 1/8 because k is an
integer; lambda z_i = j X_i + tau omega_i. Lemma W' is not needed beyond this computation (integer p, integer k).

**Lemma U.** PASS. n >= 1 with (40n + 7)/7 <= z_1 <= 16n + 1 exists for z_1 >= 47/7 (consecutive intervals overlap
iff 72n >= 40). ICW with T = {z_1}, c = z_2, F = {z_2..z_6}, list L2_3 = St(5; {2,3,4,5} x {0}) at 1/8 (N_6 release,
n6check PASS 1508d49ff259bb09), window [1/8, 7/8], m_j = jn. In u = t z_1 the tracked conditions give
u - n in (1 - r)[1/(8j), 7/(8j)], intersection over j = 2..5 is (1 - r)[1/16, 7/40], length (1 - r) 9/80; the
ICW condition (length >= rho_c in t) is (1 - r) 9/80 >= r, i.e. r <= 9/89. Window: s >= (16n + 1)/(8 z_1) >= 1/8 and
s <= (40n + 7)/(8 z_1) <= 7/8 (I re-did both bounds, using j >= 2 and j <= 5). Covered at level 1/8 with lambda = s in
[1/8, 7/8], hence F_1 >= 1/8 > 1/9.

**Lemma ICW (FABLE_N6F 1.1).** PASS. The pairwise inequalities j_{e'} up - j_e lo >= j_e j_{e'} rho_c (j > 0) are exactly
"I has length >= rho_c", so I contains t = N rho_c - y_c; s = j_e t + tau rho_c lies in the entry's window and in every
tracked gap; runner c is at j_e N + tau; runners of F are at j_e Xi_i + tau v_i with Xi independent of e; St(m; l) picks
the entry. The chk9 kind-2 facet `jl*up - ju*lo - 9 ju jl rho_c` is this inequality at scale 9. Each entry may use its own
window (zero-phase mode), which is what Z9 uses. All list dilations in certified9.tab are positive.

**Lemma W' (FABLE_N6C 3.1).** PASS (short; lambda = s/z_1, s = r + tau). Not load-bearing here (see A6).

### B7. The equality half. UNPROVED here

Theorem 6 claims equality. The cases above give F_1 >= 1/9 on [1, inf)^6 (the lower bound). The upper bound needs one z
with F_1(z) = 1/9 exactly; it is cited as F_1(w_6) = 1/9 (FABLE_GENERAL_LAW, "extremal of the [1,16]^6 computation"),
and Z1_SLAB re-finds it only in f64 (`zs eval`). I did not find or read an exact rational evaluation. FIX NEEDED: cite the
exact point and an exact check of F_1 there.

### B8. OPUS_CAI67 section 3 text. FIX NEEDED

Exact corrections:
- Step 2 should read: "z_1 <= 27/4, z_6 >= 40: Lemma Z (z1_slab/Z1_SLAB.md section 1) with Z9_1_R40 .. Z9_6_R40, chk9 PASS
  (hashes above; Z9_3 from chk/Z9_3_fix)."
- Status line: drop "CONDITIONAL on two running certificates (V9a_16, V9b_40)"; V9b is V9b_40r, chk9 PASS
  24e04611565b5b2f; V9a_16 is no longer used.
- The coverage sentence: "[1, 27/4] (2, since z_6 >= 40)" (it currently says ">= 16" from V9a_16).
- Inputs line: add Lemma Z and the Z9 statements; the chk9 table now has Z9_k_R and CTL_Z.

## What is PROVED / EXACT / only claimed

| item | label after this read | basis |
|---|---|---|
| Lemma Z | PROVED, two readers (READER, READER2) | RE-DERIVED |
| Lemma A6, Lemma U, Lemma ICW | PROVED, read here (one author; ICW also carries the N_6 release) | RE-DERIVED |
| Z9_1..Z9_6 at R = 40 | EXACT (chk9 PASS, pinned, full mode) | verdicts READ; 8 new mutation controls EXACT |
| V9b_40 | EXACT (chk9 PASS, two binaries) | verdicts READ |
| D = 9 lists L1a..L2_3 | EXACT (chk9 PASS) | verdicts and table READ |
| P1, L2_3 at 1/8 | EXACT (N_6 release, n6check PASS) | verdict and header READ, not re-run |
| chk9 port to D = 9 | READ by one reader (this file) | diff READ; level-general lemmas not re-derived |
| m6_40 | claimed EXACT, not re-read | log only |
| F_1(w_6) = 1/9 (equality) | claimed, not read | citation only |
| Lean | none of the above is VERIFIED | - |

## Remaining gaps and unread inputs (with the exact correction)

1. m6_40: re-read method M (check_opus2) or have a reader do so; save its invocation script. (B1)
2. Equality half: exact evaluation of F_1 at the extremal point. (B7)
3. chk9 hazards H1-H4 (A3, A5): unpinned PASS, partial-mode PASS, header-free hash, DEAD then CLOSE 1. None reached by the
   current verdicts, but each should be fixed before chk9 checks anything new.
4. Records: regenerate chk9_Z.diff; rename verdict_Z9_3_rest.txt; name chk/Z9_3_fix as the Z9_3 certificate of record;
   update OPUS_CAI67 section 3 as in B8.
5. Missing control: a kind-2 (ICW) witness pointed at a wrong window, to isolate ICW's multi-window handling.
6. Trust base not independent: engine and chk9 port by the same seat; this file is the first reader of the 14-hunk port.

## Does the chain support Delta^1_6 = 1/9?

As written in OPUS_CAI67 section 3, no: it still names V9a_16 and calls itself conditional. With case 2 replaced by Lemma Z,
Z9_1..Z9_6 (R = 40) and m6_40, I find no logical gap in the cover: every z in [1, inf)^6 falls in a case whose hypotheses
hold, and each case rests on an EXACT certificate or a lemma I re-derived. The lower bound F_1 >= 1/9 is then supported,
conditional on two inputs I did not read (m6_40 and the chk9/n6check trust base). The equality also needs the exact
extremal (B7). I make no claim that Delta^1_6 = 1/9 is proved.

## Deviations

- I ran chk9 (read-only binary) on small mutated copies of Z9_1 and Z9_4 (about 20 s, 7 MB). The brief forbids only big
  inputs. launch_job.sh refused (one heavy process running), so I used n6_exact/small_job0.sh (300 MB ceiling, watchdog on),
  as the earlier seats did.
- I used a shell `awk` and `sed` to edit copies of headers and done.log inside reader2/ctl; no Python.
