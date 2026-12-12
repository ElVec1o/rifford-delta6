import LRSpectrumFull.Delta5.Six.LemmaZ
import LRSpectrumFull.Delta5.Six.Lemmas
import LRSpectrumFull.CoveringEffective

/-!
# `Δ¹₆ = 1/9`, conditional on the certified statements of `Statements.lean`

The pure case analysis of `general_law/z1_slab/final/THEOREM6.md`:

| case | region (`z` sorted) | closed by |
|---|---|---|
| 1 | `z₆ ≤ 40` | `HM6_40` |
| 2 | `z₁ ∈ [1, 27/4]`, `z₆ ≥ 40` | `HZ1 … HZ6` (slabs `[1,2],[2,3],[3,4],[4,5],[5,6],[6,27/4]`) |
| 3 | `z₁ ∈ [27/4, 81/8]` | `z₂ ≤ (89/9) z₁`: `lemma_A6` (needs `HP1`); else `lemma_U1` (needs `HL23`) |
| 4 | `z₁ ∈ [81/8, 100/9]`, `z₆ ≥ 40` | `z₂ > (89/9) z₁`: `lemma_U1`; else `HV9b` |
| 5 | `z₁ ≥ 711/64` | `z₂ ≤ (89/9) z₁`: `lemma_A6`; else `lemma_U1` |

`711/64 < 100/9`, so cases 4 and 5 overlap and the `z₁`-axis is covered with no gap
(`z_axis_cover`).  The equality half is `CoveringAtInfinity.level_six` (kernel `decide` data of the
six-speed point `w₆ = (642780, 803475, 514224, 369499, 283329, 462079)/100000`).

The final statements say: under the explicit hypotheses, `inf_{z ∈ [1,∞)⁶} F_1(z) = 1/9` and the
infimum is attained.  Nothing else is assumed: no `sorry`, no `native_decide`, no new axiom.
-/

open CoveringAtInfinity Set

namespace Delta5.Six

/-! ## The literal one-round constant -/

/-- `F_1(z) = sup_{t∈[0,1]} min(‖t‖, min_i ‖t z_i‖)` (the `d`-generic form of `Delta5.F1`). -/
noncomputable def F1d {d : ℕ} (z : Fin d → ℝ) : ℝ :=
  sSup ((fun t : ℝ => min (nd t) (⨅ i, nd (t * z i))) '' Icc (0 : ℝ) 1)

/-- `Δ¹_d = inf_{z ∈ [1,∞)^d} F_1(z)`. -/
noncomputable def oneRoundConst (d : ℕ) : ℝ := sInf (F1d '' {z : Fin d → ℝ | ∀ i, 1 ≤ z i})

lemma nd_ge_of_mem' {l t : ℝ} (hl0 : 0 ≤ l) (h1 : l ≤ t) (h2 : t ≤ 1 - l) : l ≤ nd t := by
  unfold nd
  rcases le_or_gt (round t) 0 with h | h
  · have : ((round t : ℤ) : ℝ) ≤ 0 := by exact_mod_cast h
    rw [abs_of_nonneg (by linarith)]; linarith
  · have : (1 : ℝ) ≤ ((round t : ℤ) : ℝ) := by exact_mod_cast h
    rw [abs_of_nonpos (by linarith)]; linarith

lemma nd_nonneg'' (w : ℝ) : 0 ≤ nd w := abs_nonneg _

lemma val_le_one' {d : ℕ} (z : Fin d → ℝ) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
    min (nd t) (⨅ i, nd (t * z i)) ≤ 1 := by
  refine le_trans (min_le_left _ _) ?_
  have := round_le t 0
  unfold nd
  refine le_trans this ?_
  simp only [Int.cast_zero, sub_zero]
  rw [abs_le]; constructor <;> linarith [ht.1, ht.2]

lemma F1d_bdd {d : ℕ} (z : Fin d → ℝ) :
    BddAbove ((fun t : ℝ => min (nd t) (⨅ i, nd (t * z i))) '' Icc (0 : ℝ) 1) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨t, ht, rfl⟩
  exact val_le_one' z t ht

/-- `Lev l z` gives `F_1(z) ≥ l`. -/
lemma F1d_ge (z : Fin 6 → ℝ) {l : ℝ} (hl0 : 0 ≤ l) (h : Delta5.Lev l z) : l ≤ F1d z := by
  obtain ⟨t, ⟨h1, h2⟩, hg⟩ := h
  refine le_csSup (F1d_bdd z) ⟨t, ⟨by linarith, by linarith⟩, rfl⟩ |> le_trans ?_
  exact le_min (nd_ge_of_mem' hl0 h1 h2) (le_ciInf hg)

/-! ## Covering of the `z₁` axis by the cases -/

/-- The case split of the `z₁`-axis (exact rational endpoints; `711/64 < 100/9` is the overlap). -/
lemma z_axis_cover (x : ℝ) (hx : 1 ≤ x) :
    (1 ≤ x ∧ x ≤ 2) ∨ (2 ≤ x ∧ x ≤ 3) ∨ (3 ≤ x ∧ x ≤ 4) ∨ (4 ≤ x ∧ x ≤ 5) ∨ (5 ≤ x ∧ x ≤ 6) ∨
    (6 ≤ x ∧ x ≤ 27 / 4) ∨ (27 / 4 ≤ x ∧ x ≤ 81 / 8) ∨ (81 / 8 ≤ x ∧ x ≤ 100 / 9) ∨
    711 / 64 ≤ x := by
  by_cases h2 : x ≤ 2
  · exact Or.inl ⟨hx, h2⟩
  by_cases h3 : x ≤ 3
  · exact Or.inr (Or.inl ⟨by linarith, h3⟩)
  by_cases h4 : x ≤ 4
  · exact Or.inr (Or.inr (Or.inl ⟨by linarith, h4⟩))
  by_cases h5 : x ≤ 5
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, h5⟩)))
  by_cases h6 : x ≤ 6
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, h6⟩))))
  by_cases h7 : x ≤ 27 / 4
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, h7⟩)))))
  by_cases h8 : x ≤ 81 / 8
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, h8⟩))))))
  by_cases h9 : x ≤ 100 / 9
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, h9⟩)))))))
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by linarith))))))))

/-! ## The sorted case analysis -/

/-- Every sorted `z ∈ [1,∞)⁶` has `F_1(z) ≥ 1/9`, from the explicit hypotheses. -/
theorem lev_sorted (H1 : HM6_40) (Z1 : HZ1) (Z2 : HZ2) (Z3 : HZ3) (Z4 : HZ4) (Z5 : HZ5)
    (Z6 : HZ6) (V : HV9b) (P1 : HP1) (L23 : HL23)
    (z : Fin 6 → ℝ) (hz : Monotone z) (h0 : 1 ≤ z 0) : Delta5.Lev (1 / 9) z := by
  by_cases h40 : z 5 ≤ 40
  · exact H1 z hz h0 h40
  have h40' : 40 ≤ z 5 := (not_le.1 h40).le
  -- the large-`z₂` case is Lemma U whenever `z₁ ≥ 47/7`
  have viaU : 47 / 7 ≤ z 0 → 89 / 9 * z 0 ≤ z 1 → Delta5.Lev (1 / 9) z :=
    fun h h' => lemma_U1 L23 z hz h h'
  rcases z_axis_cover (z 0) h0 with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ |
      ⟨a, b⟩ | ⟨a, b⟩ | a
  · exact Z1 z hz a b h40'
  · exact Z2 z hz a b h40'
  · exact Z3 z hz a b h40'
  · exact Z4 z hz a b h40'
  · exact Z5 z hz a b h40'
  · exact Z6 z hz a b h40'
  · -- `z₁ ∈ [27/4, 81/8]`
    by_cases hw : z 1 ≤ 89 / 9 * z 0
    · exact lemma_A6 P1 z hz (by linarith) (Or.inl b) hw
    · exact viaU (by linarith) (not_le.1 hw).le
  · -- `z₁ ∈ [81/8, 100/9]`
    by_cases hw : z 1 ≤ 89 / 9 * z 0
    · exact V z hz a b hw h40'
    · exact viaU (by linarith) (not_le.1 hw).le
  · -- `z₁ ≥ 711/64`
    by_cases hw : z 1 ≤ 89 / 9 * z 0
    · exact lemma_A6 P1 z hz (by linarith) (Or.inr a) hw
    · exact viaU (by linarith) (not_le.1 hw).le

/-- Every `z ∈ [1,∞)⁶` (unsorted) has `F_1(z) ≥ 1/9`, in the max-free form `Lev`. -/
theorem lev_all (H1 : HM6_40) (Z1 : HZ1) (Z2 : HZ2) (Z3 : HZ3) (Z4 : HZ4) (Z5 : HZ5)
    (Z6 : HZ6) (V : HV9b) (P1 : HP1) (L23 : HL23)
    (z : Fin 6 → ℝ) (hz : ∀ i, 1 ≤ z i) : Delta5.Lev (1 / 9) z :=
  Delta5.Lev.perm (Tuple.sort z)
    (lev_sorted H1 Z1 Z2 Z3 Z4 Z5 Z6 V P1 L23 _ (Tuple.monotone_sort z) (hz _))

/-! ## The extremal point and the upper bound -/

/-- The six-speed extremal point `w₆ = (642780, 803475, 514224, 369499, 283329, 462079)/100000`. -/
noncomputable def w6 : Fin 6 → ℝ :=
  ![(642780 : ℝ) / 100000, 803475 / 100000, 514224 / 100000, 369499 / 100000, 283329 / 100000,
    462079 / 100000]

lemma w6_ge_one : ∀ i, 1 ≤ w6 i := by
  intro i; fin_cases i <;> simp [w6] <;> norm_num

lemma w6_cover (p : ℕ) (hp : p ∈ p6) : ∃ i, (p : ℝ) / 100000 = w6 i := by
  simp only [p6, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, by simp [w6]⟩
  · exact ⟨1, by simp [w6]⟩
  · exact ⟨2, by simp [w6]⟩
  · exact ⟨3, by simp [w6]⟩
  · exact ⟨4, by simp [w6]⟩
  · exact ⟨5, by simp [w6]⟩

/-- No level above `1/9` is reached by `w₆` in one round. -/
lemma not_lev_w6 {l : ℝ} (hl : 1 / 9 < l) : ¬ Delta5.Lev l w6 := by
  rintro ⟨t, ⟨h1, h2⟩, hg⟩
  obtain ⟨p, hp, hle⟩ := (level_six).1 t (by linarith) (by linarith)
  have hl2 : l ≤ 1 / 2 := by linarith
  have hnd : l ≤ nd t := nd_ge_of_mem' (by linarith) h1 h2
  rcases List.mem_cons.1 hp with rfl | hp'
  · simp at hle; linarith
  · obtain ⟨i, hi⟩ := w6_cover p hp'
    rw [hi] at hle
    linarith [hg i]

/-- `F_1(w₆) ≤ 1/9`. -/
lemma F1d_w6_le : F1d w6 ≤ 1 / 9 := by
  refine csSup_le ⟨_, ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩⟩ ?_
  rintro _ ⟨t, ⟨ht0, ht1⟩, rfl⟩
  by_cases hA : t ≤ 1 / 9
  · refine le_trans (min_le_left _ _) ?_
    have := round_le t 0
    unfold nd; refine le_trans this ?_
    simp only [Int.cast_zero, sub_zero]; rw [abs_le]; constructor <;> linarith
  by_cases hB : 8 / 9 ≤ t
  · refine le_trans (min_le_left _ _) ?_
    have := round_le t 1
    unfold nd; refine le_trans this ?_
    simp only [Int.cast_one]; rw [abs_le]; constructor <;> linarith
  push Not at hA hB
  obtain ⟨p, hp, hle⟩ := (level_six).1 t hA.le hB.le
  rcases List.mem_cons.1 hp with rfl | hp'
  · refine le_trans (min_le_left _ _) ?_
    simpa using hle
  · obtain ⟨i, hi⟩ := w6_cover p hp'
    rw [hi] at hle
    exact le_trans (min_le_right _ _)
      (le_trans (ciInf_le ⟨0, by rintro _ ⟨j, rfl⟩; exact nd_nonneg'' _⟩ i) hle)

/-! ## The final theorems -/

/-- **`Δ¹₆ = 1/9`, conditional.**  Under the explicit certified statements, the one-round value
`inf_{z ∈ [1,∞)⁶} F_1(z)` is attained and equals `1/9`. -/
theorem delta1_six_isLeast (H1 : HM6_40) (Z1 : HZ1) (Z2 : HZ2) (Z3 : HZ3) (Z4 : HZ4) (Z5 : HZ5)
    (Z6 : HZ6) (V : HV9b) (P1 : HP1) (L23 : HL23) :
    IsLeast (F1d '' {z : Fin 6 → ℝ | ∀ i, 1 ≤ z i}) (1 / 9) := by
  have lo : ∀ z : Fin 6 → ℝ, (∀ i, 1 ≤ z i) → 1 / 9 ≤ F1d z := fun z hz =>
    F1d_ge z (by norm_num) (lev_all H1 Z1 Z2 Z3 Z4 Z5 Z6 V P1 L23 z hz)
  refine ⟨⟨w6, w6_ge_one, le_antisymm F1d_w6_le (lo w6 w6_ge_one)⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact lo z hz

/-- **`Δ¹₆ = 1/9`** (`delta1_six_eq_of_cases`): the one-round constant of `d = 6` is `1/9`,
from the ten explicit hypotheses. -/
theorem delta1_six_eq_of_cases (H1 : HM6_40) (Z1 : HZ1) (Z2 : HZ2) (Z3 : HZ3) (Z4 : HZ4)
    (Z5 : HZ5) (Z6 : HZ6) (V : HV9b) (P1 : HP1) (L23 : HL23) : oneRoundConst 6 = 1 / 9 :=
  (delta1_six_isLeast H1 Z1 Z2 Z3 Z4 Z5 Z6 V P1 L23).csInf_eq

/-- The same with the six slab statements in the unit frame the engine checks (`ZU1 … ZU6`),
via Lemma Z. -/
theorem delta1_six_eq_of_unit (H1 : HM6_40) (Z1 : ZU1) (Z2 : ZU2) (Z3 : ZU3) (Z4 : ZU4)
    (Z5 : ZU5) (Z6 : ZU6) (V : HV9b) (P1 : HP1) (L23 : HL23) : oneRoundConst 6 = 1 / 9 :=
  delta1_six_eq_of_cases H1 (ZU1_imp Z1) (ZU2_imp Z2) (ZU3_imp Z3) (ZU4_imp Z4) (ZU5_imp Z5)
    (ZU6_imp Z6) V P1 L23

/-- Max-free form of the lower bound, for sorted or unsorted `z`. -/
theorem delta1_six_lower (H1 : HM6_40) (Z1 : ZU1) (Z2 : ZU2) (Z3 : ZU3) (Z4 : ZU4)
    (Z5 : ZU5) (Z6 : ZU6) (V : HV9b) (P1 : HP1) (L23 : HL23)
    (z : Fin 6 → ℝ) (hz : ∀ i, 1 ≤ z i) : Delta5.Lev (1 / 9) z :=
  lev_all H1 (ZU1_imp Z1) (ZU2_imp Z2) (ZU3_imp Z3) (ZU4_imp Z4) (ZU5_imp Z5) (ZU6_imp Z6) V P1
    L23 z hz

end Delta5.Six

#print axioms Delta5.Six.z_axis_cover
#print axioms Delta5.Six.lev_sorted
#print axioms Delta5.Six.not_lev_w6
#print axioms Delta5.Six.delta1_six_isLeast
#print axioms Delta5.Six.delta1_six_eq_of_cases
#print axioms Delta5.Six.delta1_six_eq_of_unit
