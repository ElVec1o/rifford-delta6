➖ 🔥(2) | ➖ Lemma Z and its slab bookkeeping read line by line, no error found; 🔥(2) engine semantics for multi-window unit mode confirmed exactly on the CTL_Z bad point, but chk9 has no Z9 table entry and has never been run on this shape.

# READER: Lemma Z (z1_slab/Z1_SLAB.md)

Independent T1 reader (Opus), 2026-12-12. I did not trust Z1_SLAB.md. I read Z1_SLAB.md in full, the Lemma E part of
cap_lemma/CAP_LEMMA.md, OPUS_CAI67.md (V9a, the Theorem 6 decomposition, G1' and its correction note), z1_slab/run_z.sh,
ctl_z.sh, the run headers `z1_slab/runs/*/hdr.txt`, and the relevant source: engine `cai67/eng9d/src/main.rs` (parse_cfg,
write_hdr, window/arc candidates) and checker `cai67/chk9/src/main.rs` (spec table, facets kinds 0/2/3).
I ran no engine and no checker, and touched no running process. My only code is `reader/zr` (Rust: f64 search, plus BigRational
exact verification). Each run took seconds to minutes with 2 MB RSS. Outputs are in `reader/out/`.

Labels: PASS / FIX NEEDED / UNPROVED, and for evidence EXACT / MEASURED as in the programme rules.

## Verdicts

| item | verdict |
|---|---|
| (1a) Lemma Z proof (change of variables, why z_1 drops out, lambda range) | PASS |
| (1b) windows of run_z.sh, endpoints, integer translates | PASS (EXACT check, `zr wins`) |
| (1c) xrow encoding, slab-6 scaling | PASS (headers read; engine scaling confirmed) |
| (2) coverage of V9a's region by Z9_1..Z9_6 + m6_40 | PASS (R = 40 is consistent; nothing lost) |
| (3) engine/checker mapping | Engine: PASS (read from source, and the CTL_Z bad point is confirmed as a true counterexample, EXACT). Checker: FIX NEEDED (no Z9 spec entry) and UNTESTED (no chk9 control on multi-window unit mode) |
| (4) numerical sanity | no counterexample (EXACT on 1.8M points). Margins in the Z1_SLAB table are overstated on slabs 2 to 5: FIX NEEDED in the table text |

## (1) Lemma Z

**(1a) Proof. PASS.** Let z be sorted with z_1 in [a, b] and z_6 >= R. Put omega_i = z_{i+1}/z_1 >= 1, so max omega = z_6/z_1 >= R/z_1 >= R/b.
For s in W put lambda = s/z_1. Then:
- lambda z_1 = s, and W lies inside good(1), so ||s|| >= 1/9;
- lambda z_{i+1} = s omega_i;
- lambda >= (b/9)/z_1 >= 1/9 and lambda <= (8a/9)/z_1 <= 8/9.

z_1 drops out because the statement Z(W; R/b) quantifies over omega only. z_1 enters only through the two inequalities
b/9 <= s and s <= 8a/9, which hold uniformly on the slab. Closed windows are fine, because every endpoint still satisfies
||s|| >= 1/9 and the lambda bounds. Sortedness is not an issue: the engine imposes the order rows, and the statement is
symmetric in omega. One wording note: "Z is stronger than V9a on the slab" should read "Z implies V9a on the slab". It is a
sufficient condition that discards the edge pieces [z_1/9, b/9) and (8a/9, 8 z_1/9].

**(1b) Windows. PASS (EXACT, `zr wins`).** For each slab, every listed window lies inside one [k + 1/9, k + 8/9] and inside
[b/9, 8a/9]. The list is exactly the maximal set of 1/9-grid windows of good(1) ∩ [ceil(b)/9, floor(8a)/9]:
- Slab 2: lambda range [1/3, 16/9]. Windows [3/9, 8/9] and [10/9, 16/9]. The upper window ends at 16/9 = 8a/9, which is below 17/9, so it is correctly truncated.
- Slab 6: b/9 = 3/4, rounded up to 7/9 on the grid, which only shrinks W and is legitimate. 8a/9 = 48/9.

Integer translates: the windows k = 0..5 are used as literal times s, not reduced mod 1. That is correct because ||.|| has
period 1 and lambda = s/z_1 is computed from the literal s. No translate outside [b/9, 8a/9] is used.

**(1c) xrow. PASS.** Engine variable x_q = rho_{q+1} (r(i) = i - 1), so `xrow=B:0:0:0:0:-R` is B - R rho_6 >= 0, i.e.
omega_5 = z_6/z_1 >= R/B. This matches z_6 >= 40 with z_1 <= B. The headers carry it at scale 9: `18 .. -360` (slab 1),
`27 .. -360`, `36`, `45`, `54`, and slab 6 `243 0 0 0 0 -1440` = 9(27 - 160 rho_6), i.e. omega_5 >= 160/27 = 40/(27/4). Correct.
The base rows (0 <= rho_v <= 1, so omega >= 1) and the order rows rho_{i-1} >= rho_i are present in every header. No w2min or
w2max is present.

## (2) Coverage. PASS

In V9a's region (z_1 in [1, 27/4], z_6 >= 16):
- z_6 <= 40 is covered by m6_40 ([1,40]^6 at 1/9, EXACT as labelled in OPUS_CAI67; I did not re-check it).
- z_6 >= 40 is covered by Z9_k on its slab. The slabs [1,2], [2,3], [3,4], [4,5], [5,6], [6,27/4] are closed and cover [1, 27/4].

The question "ratio >= 8, not 40, for z_6 >= 16 on [1, 2]" does not arise. The Z statements only need z_6 >= 40, and the
band 16 <= z_6 <= 40 lies inside m6_40. In fact V9a's own row z_6 >= 16 was never needed, since step 1 of Theorem 6 already
covers z_6 <= 40.

No G1'/G1'' or ratio cap is used. Unbounded omega is handled inside each certificate by ICW with the menu P5;M4 (the 1/9 lists
L1a..L1d, L2_1..L2_3, chk9 PASS). So Lemma Z replaces the V9a route by a dependence on chk9's ICW facets with windows above 1
(see 3). Theorem 6 steps 3 to 5 are untouched.

## (3) Engine and checker semantics

**Engine (n6c9d), read from source.**
- `wins=j:lo~hi` parses to the literal interval [lo, hi]. In unit mode (zp=1) the dilation j is ignored, and arcs are
  [(m ± 1/9)/omega] with no offset. Windows are tried independently, so the statement is a union.
- ICW enumeration uses wmax (n1 = wmax/rho_c/jmin + 2), so windows above 1 are reached.
- Header `win 0 lo hi` is written at scale 9.

Discriminating check (EXACT, `zr ctl`): the CTL_Z first_bad centre (omega = 1.35498, 1.52986, 1.72243, 1.85453, 12.97771;
window [10/9, 16/9]; omega_5 >= 1.6) has an exactly empty good set at 1/9 (f64 h = 0.11088). So the engine's
omega = 1/rho mapping and its window above 1 behave as Lemma Z needs. The engine is not trusted for soundness in any case.

**Checker (chk9), read from source.**
- Kind 0 (trapped + Lemma M). Window ends enter only as the constants a8 and b8 in "lows" and "ups" (t >= a/9, t <= b/9).
  Nothing assumes a8 >= 1 or b8 <= 8.
- Kind 2 (ICW). The facet jl*up - ju*lo >= 9 ju jl rho_c is exactly the condition that an integer N exists with
  t = (jN + kappa + sigma) rho_c inside the entry's window for every entry. Each entry may use a different window index
  (6-bit word), which is valid for a union W.
- Kind 3 (CW). A negative M_e cannot pass the facet M_e-term >= a8 > 0.

By reading, I find the arithmetic general in the window location. **However:**
- **FIX NEEDED (C1).** `spec()` has no Z9_* entry. With the current chk9, a Z9 certificate would be checked against its own
  header, with the note "not in the checker's table ... unchecked against a spec". A PASS would then not pin the statement.
  Add, written independently of the engine: unit, n = 6, `base_root(true, 6)` plus one row
  `[9 b_num, 0, 0, 0, 0, -9·40·b_den]` scaled to integers (slab k <= 5: `[9b, 0,0,0,0, -360]`; slab 6: `[243, 0,0,0,0, -1440]`),
  and the windows `(0, lo, hi)` exactly as in the table of (1b).
- **UNTESTED (C2).** chk9 has never checked a unit-mode certificate with several windows or with a window above 1. Controls owed:
  (i) a header whose windows are widened by one ninth against the spec must REJECT;
  (ii) a byte flip in a Z9 stream must REJECT;
  (iii) a positive control: a small true multi-window statement certified and PASSed.
  Option (iv): chk9 re-check of a Z9 certificate with W shrunk to one window must REJECT. Expected for slab 2, since both
  windows are needed (EXACT, see 4).
- **UNTESTED (C3).** The chk9 port itself (14 hunks) still has no independent diff reader (OPUS_CAI67 section 7). Lemma Z inherits that debt.

**Run status as read from the logs (not my brief; engine only, no chk9).**
- Z9_1 is COMPLETE (10,199 nodes, bad 0, unres 0).
- Z9_2, Z9_4, Z9_5 and Z9_6 have all items done with bad 0 and unres 0 in done.log.
- Z9_3 has unres + anomalies = 1 in item cb3bfeb33a48c92f (and 1 in a split line). It is not clean until that is resolved.

## (4) Numerical sanity (reader's own code, `reader/zr`)

- **Random (EXACT verification), `zr rand 2 300000`.** 300,000 rational omega per slab (denominator 4096), drawn from six
  families: log-uniform, small+floor, arithmetic progressions, integer multiples, near the d = 6 extremal shape, and tight
  AP + huge last runner. All satisfy omega >= 1, sorted, omega_5 >= 40/b exactly. Every point has an s in W, found in f64
  and then verified exactly in BigRational: 1,800,000/1,800,000. The full exact fallback was never needed. FAIL = 0.
- **Descent (MEASURED, f64; worst points re-checked exactly), `zr desc 7 600 1500 k`.** Minimum of
  h = max_{s in W} min_i ||s omega_i||:

| slab | Z1_SLAB min h (R = 40) | reader min h | reader margin |
|---|---|---|---|
| 1 | 0.12500 | 0.12506 | 0.0139 |
| 2 | 0.12762 | **0.12444** | **0.0133** |
| 3 | 0.13556 | **0.12758** | **0.0165** |
| 4 | 0.15000 | **0.14289** | **0.0318** |
| 5 | 0.15669 | **0.14211** | **0.0310** |
| 6 | 0.16667 | 0.16403 | 0.0529 |

  Both searches give upper bounds on the infimum. Mine is crude and visibly non-monotone: on slab 5, removing a window gave a
  higher minimum than the full W. So the true minima may be lower still. **FIX NEEDED (T1):** the Z1_SLAB margins on slabs 2 to
  5 are overstated. Slab 2 is no better than slab 1 (0.0133 against 0.0139), and slab 3 is close to S9A's 0.0168. The
  ranking "Z9_1 riskiest, Z9_2 likely" should read "Z9_1 and Z9_2 comparable".

- **Window necessity (exact counterexamples with a window removed).**
  - Slab 2: removing [3/9, 8/9] gives h 0.10041, and removing [10/9, 16/9] gives 0.10257. Both points have an exactly empty
    good set at 1/9. Both windows are needed.
  - Slab 3: removing [10/9, 17/9] gives h 0.10207, exactly empty. Needed.
  - All other removals: no failure found (minima 0.115 to 0.167). This is not evidence that those windows are redundant,
    because the search is weak.

## What Lemma Z does NOT establish

1. It does not prove any Z9_k. They remain CONJECTURES (MEASURED) until each certificate is COMPLETE with bad = 0 and
   unres = 0 and chk9 gives PASS against a spec entry (C1). Z9_3 is not clean in the engine logs.
2. It does not give chk9 soundness for multi-window, above-1 unit-mode windows. That is read from source only (C2), and the
   chk9 port reader is still owed (C3).
3. It does not reprove m6_40, the 1/9 lists (ICW menu), P1, L2_3 at 1/8, Lemma A6, Lemma U, or V9b_40/V9b_40r. Theorem 6 step 4
   (V9b) is untouched by Lemma Z.
4. It gives no margin guarantee. The Z1_SLAB margins are measured, and on slabs 2 to 5 they are lower than stated.
5. It does not establish Delta^1_6 = 1/9. Even with all six Z9 PASS, Theorem 6 still needs V9b (step 4) certified, and the
   remaining inputs are one-author proofs or same-author ports.

## Deviations

- The descent battery for slabs 3 to 6 ran outside `launch_job.sh`, because preflight refused it ("2 heavy processes running").
  Under the small-Rust-check exception it ran under `nice -n 10` and stayed at about 2 MB RSS for a few minutes, but with no
  watchdog. Slabs 1 and 2 and the random battery ran through `launch_job.sh` with a 100 MB ceiling.
- No /tmp and no Python. Writes only in `z1_slab/reader/`.
