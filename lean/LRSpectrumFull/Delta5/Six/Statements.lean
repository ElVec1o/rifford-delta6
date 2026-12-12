import LRSpectrumFull.Delta5.Statement
import LRSpectrumFull.RiffordN6.Main

/-!
# `Δ¹₆ = 1/9`: the certified inputs, as precise hypotheses (statements only, no proofs)

Source of the decomposition: `general_law/z1_slab/final/THEOREM6.md` (corrected Theorem 6),
`general_law/z1_slab/Z1_SLAB.md` (Lemma Z and the six slab statements),
`general_law/OPUS_CAI67.md` sections 1 to 3 (Lemmas A6, U; statement V9b).
Nothing in this file is claimed. Every `def … : Prop` below is a statement that a computer
certificate is supposed to establish; the Lean development (`LemmaZ.lean`, `Assembly.lean`,
`Lemmas.lean`) proves `Δ¹₆ = 1/9` *from* these statements, and proves nothing else about them.

## Notation (reused from the project, not redefined)

* `nd x` = `CoveringAtInfinity.nd x = |x - round x|`, distance to the nearest integer.
* `Delta5.Lev l z` (`Delta5/Statement.lean`): `∃ t ∈ [l, 1-l], ∀ i, l ≤ nd (t * z i)`.
  For `0 < l ≤ 1/2` this is exactly `F_1(z) ≥ l`, where
  `F_1(z) = sup_{t∈[0,1]} min(‖t‖, ‖t z_1‖, …, ‖t z_d‖)` (the unit runner is the factor `‖t‖`;
  `‖t‖ ≥ l` on `[0,1]` iff `t ∈ [l, 1-l]`).  So `Lev (1/9) z` is "`F_1(z) ≥ 1/9`" and, with
  `z : Fin 6 → ℝ` sorted (`Monotone z`), `z 0 = z_1 ≤ … ≤ z 5 = z_6`.
* `RiffordN6.St`, `RiffordN6.L23`, `RiffordN6.W3`, `RiffordN6.PhaseStmt`, `RiffordN6.P1_stmt`
  (`RiffordN6/Cluster.lean`, `RiffordN6/Main.lean`): the list statements of the released `N₆ = 2`
  development at level `1/8`.

All statements are about *sorted* tuples, as the engines (`n6c9d`, `chk2` method M) enumerate only
the sorted chamber; the unsorted versions follow by permutation (`Delta5.Lev.perm`), which is
done once in `Assembly.lean`.

## Where the certificates live (all under `programme/private/INVENTION_2026_12/LP_CHAINS/`)

| statement | data | size | verdict |
|---|---|---|---|
| `HM6_40` | `general_law/z1_slab/final/M6_40` (method M, program `chk2 6 40 0 rat 1 9`, sha256 `9edbd835…128`) | 1,200,202 nodes, 467,641,923 certified prunes, found = 0 | log verbatim in `M6_40/RESULT.md` |
| `HZ1` (`ZU1`) | `z1_slab/runs/Z9_1_R40` | 10,199 nodes, 186,422 facts | chk9 PASS, hash `8b45e43c6e5f9b75` |
| `HZ2` (`ZU2`) | `z1_slab/runs/Z9_2_R40` | 3,073,608 nodes, 75,046,611 facts | chk9 PASS, `46bdd3715c53133d` |
| `HZ3` (`ZU3`) | `z1_slab/chk/Z9_3_fix` (repaired copy, see SCOPING) | 20,435,002 nodes, 517,564,876 facts | chk9 PASS, `6149bb1336a87b15` |
| `HZ4` (`ZU4`) | `z1_slab/runs/Z9_4_R40` | 118,416 nodes, 2,502,791 facts | chk9 PASS, `51fd08b819bf74b5` |
| `HZ5` (`ZU5`) | `z1_slab/runs/Z9_5_R40` | 447,220 nodes, 9,651,794 facts | chk9 PASS, `9bfa2daf9974667a` |
| `HZ6` (`ZU6`) | `z1_slab/runs/Z9_6_R40` | 1,901,821 nodes, 40,932,385 facts | chk9 PASS, `2f2b8302d3132f4c` |
| `HV9b` | `cai67/cert9/V9b_40r` | 23,580,048 nodes, 897,831,660 facts, 88 items | chk9 PASS, `24e04611565b5b2f` (two runs) |
| `HP1` | N_6 release `P1` (`n6_exact`), level 1/8 | 10,248,169 nodes | n6check PASS, `fec8502f87e76d03` |
| `HL23` | N_6 release list `L2_3`, level 1/8 | (N_6 release) | n6check PASS, `1508d49ff259bb09` |

Verdict files: `general_law/z1_slab/chk/verdict_Z9_*.txt`, hardened-checker copies in
`general_law/z1_slab/final/chk_hard/`, `cai67/cert9/V9b_40r.verdict`.
-/

open CoveringAtInfinity Set

namespace Delta5.Six

/-! ## (H1) the bounded box `[1,40]⁶` -/

/-- **`HM6_40`** (case 1 of Theorem 6): every sorted `z ∈ [1,40]⁶` has `F_1(z) ≥ 1/9`.
Certificate: method M, the exhaustive minimal-chain enumeration `chk2 6 40 0 rat 1 9`
(`general_law/check_opus2`): `found = 0`, 1,200,202 nodes.  Controls on the same binary:
`[1,16]⁶` at `0.11111112` finds a witness; at exactly `1/9` finds none. -/
def HM6_40 : Prop :=
  ∀ z : Fin 6 → ℝ, Monotone z → 1 ≤ z 0 → z 5 ≤ 40 → Delta5.Lev (1 / 9) z

/-! ## (HZk) the six slab statements, original frame -/

/-- The slab statement on `z₁ ∈ [a, b]`, `z₆ ≥ 40`, original frame (no division by `z₁`). -/
def HZ (a b : ℝ) : Prop :=
  ∀ z : Fin 6 → ℝ, Monotone z → a ≤ z 0 → z 0 ≤ b → 40 ≤ z 5 → Delta5.Lev (1 / 9) z

/-- `Z9_1_R40`: `z₁ ∈ [1, 2]`. -/
def HZ1 : Prop := HZ 1 2
/-- `Z9_2_R40`: `z₁ ∈ [2, 3]`. -/
def HZ2 : Prop := HZ 2 3
/-- `Z9_3_R40`: `z₁ ∈ [3, 4]`. -/
def HZ3 : Prop := HZ 3 4
/-- `Z9_4_R40`: `z₁ ∈ [4, 5]`. -/
def HZ4 : Prop := HZ 4 5
/-- `Z9_5_R40`: `z₁ ∈ [5, 6]`. -/
def HZ5 : Prop := HZ 5 6
/-- `Z9_6_R40`: `z₁ ∈ [6, 27/4]`. -/
def HZ6 : Prop := HZ 6 (27 / 4)

/-! ## (ZUk) the six slab statements, unit frame: what the engine actually checks -/

/-- The unit-frame statement `Z(W; r)` of Lemma Z (`Z1_SLAB.md` section 1).  `W` is a list of
windows `[lo/9, hi/9]` (numerators in ninths); `ω = (ω₁ ≤ … ≤ ω₅)` ranges over sorted tuples in
`[1,∞)⁵` with `ω₅ ≥ r` (`r = R/b`, the engine's extra root row `b - R ρ₆ ≥ 0`).  Claim: some time
`s` in a window has `‖s ω_i‖ ≥ 1/9` for all `i`.  This is a statement about five speeds and no
`z₁` at all; the engine `n6c9d` proves it by a cell decomposition, `chk9` re-checks it. -/
def ZUnit (W : List (ℕ × ℕ)) (r : ℝ) : Prop :=
  ∀ ω : Fin 5 → ℝ, Monotone ω → 1 ≤ ω 0 → r ≤ ω 4 →
    ∃ w ∈ W, ∃ s : ℝ, (w.1 : ℝ) / 9 ≤ s ∧ s ≤ (w.2 : ℝ) / 9 ∧ ∀ i, 1 / 9 ≤ nd (s * ω i)

/-- Windows of `Z9_1` (scale 9): `[2/9, 8/9]`. -/
def W1 : List (ℕ × ℕ) := [(2, 8)]
/-- Windows of `Z9_2`: `[3/9,8/9] ∪ [10/9,16/9]`. -/
def W2 : List (ℕ × ℕ) := [(3, 8), (10, 16)]
/-- Windows of `Z9_3`: `[4/9,8/9] ∪ [10/9,17/9] ∪ [19/9,24/9]`. -/
def W3 : List (ℕ × ℕ) := [(4, 8), (10, 17), (19, 24)]
/-- Windows of `Z9_4`. -/
def W4 : List (ℕ × ℕ) := [(5, 8), (10, 17), (19, 26), (28, 32)]
/-- Windows of `Z9_5`. -/
def W5 : List (ℕ × ℕ) := [(6, 8), (10, 17), (19, 26), (28, 35), (37, 40)]
/-- Windows of `Z9_6`. -/
def W6 : List (ℕ × ℕ) := [(7, 8), (10, 17), (19, 26), (28, 35), (37, 44), (46, 48)]

/-- `Z9_1_R40`, unit frame: `ω₅ ≥ 40/2` (engine root row `18 - 360 ρ₆ ≥ 0` at scale 9). -/
def ZU1 : Prop := ZUnit W1 (40 / 2)
/-- `Z9_2_R40`: `ω₅ ≥ 40/3` (`27 - 360 ρ₆ ≥ 0`). -/
def ZU2 : Prop := ZUnit W2 (40 / 3)
/-- `Z9_3_R40`: `ω₅ ≥ 40/4` (`36 - 360 ρ₆ ≥ 0`). -/
def ZU3 : Prop := ZUnit W3 (40 / 4)
/-- `Z9_4_R40`: `ω₅ ≥ 40/5` (`45 - 360 ρ₆ ≥ 0`). -/
def ZU4 : Prop := ZUnit W4 (40 / 5)
/-- `Z9_5_R40`: `ω₅ ≥ 40/6` (`54 - 360 ρ₆ ≥ 0`). -/
def ZU5 : Prop := ZUnit W5 (40 / 6)
/-- `Z9_6_R40`: `ω₅ ≥ 40/(27/4) = 160/27` (`243 - 1440 ρ₆ ≥ 0`). -/
def ZU6 : Prop := ZUnit W6 (40 / (27 / 4))

/-! ## (HV9b) -/

/-- **`HV9b`** (case 4): `z₁ ∈ [81/8, 100/9]`, `z₂ ≤ (89/9) z₁`, `z₆ ≥ 40` implies `F_1(z) ≥ 1/9`.
Engine statement `V9b_40` (unit frame with the unit runner as the time, so literally `Lev (1/9)`),
root rows `z₁ ≤ 100/9`, `z₁ ≥ 81/8`, `-81 ρ₂ + 801 ρ₃ ≥ 0`, `z₆ ≥ 40`; it uses the `D = 9` lists
`L1a … L2_3` as Lemma-ICW menus (`cert9/certified9.tab`). -/
def HV9b : Prop :=
  ∀ z : Fin 6 → ℝ, Monotone z → 81 / 8 ≤ z 0 → z 0 ≤ 100 / 9 → z 1 ≤ 89 / 9 * z 0 → 40 ≤ z 5 →
    Delta5.Lev (1 / 9) z

/-! ## (HP1), (HL23): what Lemmas A6 and U assume from the released `N₆ = 2` development -/

/-- **`HP1`**: the search statement `P1 = St(6; W_3)` of the released `N₆ = 2` development, at
level `1/8` (definition `RiffordN6.P1_stmt`, unchanged): for every sorted `1 ≤ w₁ ≤ … ≤ w₅` with
`w₁ ≤ 89/9` and all phases `X_i ∈ [0,1]` there is an entry `(j, κ)` of
`W_3 = {(1,0),(2,0),(3,0),(4,0),(5,-1),(1,1),(2,1),(3,1),(4,1),(2,-1),(3,-1),(4,-1)}` and
`τ ∈ [κ + 1/8, κ + 7/8]` with `‖j X_i + τ w_i‖ ≥ 1/8` for `i = 1..5`.
Certificate: n6check PASS, hash `fec8502f87e76d03`, 10,248,169 nodes (root `ρ₂ ≥ 9/89`). -/
def HP1 : Prop := RiffordN6.P1_stmt

/-- **`HL23`**: the list statement `L2_3 = St(5; {2,3,4,5} × {0})` at level `1/8`
(`RiffordN6.St 4 RiffordN6.L23`): for all `w_i ≥ 1` (four of them) and all phases there is
`j ∈ {2,3,4,5}` and `τ ∈ [1/8, 7/8]` with `‖j X_i + τ w_i‖ ≥ 1/8`.
Certificate: N_6 release, n6check PASS, hash `1508d49ff259bb09`. -/
def HL23 : Prop := RiffordN6.St 4 RiffordN6.L23

end Delta5.Six
