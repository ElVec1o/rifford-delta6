import LRSpectrumFull.Delta5.Six.Statements

/-!
# Lemma Z (slab elimination of `z₁`), generic, and its six instances

Source: `general_law/z1_slab/Z1_SLAB.md` section 1.  Let `0 < a ≤ z₁ ≤ b` and `z₆ ≥ R`.  Put
`ω_i = z_{i+1}/z₁` (sorted, `ω₁ ≥ 1`, `ω₅ = z₆/z₁ ≥ R/b`).  The unit-frame statement `ZUnit W (R/b)`
gives a time `s` in a window `[lo/9, hi/9]` with `‖s ω_i‖ ≥ 1/9`.  The window lies in
`[k+1/9, k+8/9]` (so `‖s‖ ≥ 1/9`), in `[b/9, 8a/9]` (so `λ = s/z₁ ∈ [1/9, 8/9]`), and
`λ z₁ = s`, `λ z_{i+1} = s ω_i`.  Hence `Lev (1/9) z`.

`lemma_Z` is proved once for arbitrary windows (numerators in ninths, side conditions as
hypotheses); `ZUk_imp : ZUk → HZk` are its instances, the side conditions being closed by
`decide` / `norm_num` on the explicit window lists of `Statements.lean`.
-/

open CoveringAtInfinity Set

namespace Delta5.Six

open RiffordN5 (le_nd_of_Icc)

/-- **Lemma Z.** -/
theorem lemma_Z (W : List (ℕ × ℕ)) (a b R : ℝ) (ha : 0 < a) (hR : 0 ≤ R)
    (hWab : ∀ w ∈ W, b ≤ (w.1 : ℝ) ∧ (w.2 : ℝ) ≤ 8 * a)
    (hWk : ∀ w ∈ W, ∃ k : ℕ, k < 8 ∧ 9 * k + 1 ≤ w.1 ∧ w.2 ≤ 9 * k + 8)
    (hZ : ZUnit W (R / b)) :
    ∀ z : Fin 6 → ℝ, Monotone z → a ≤ z 0 → z 0 ≤ b → R ≤ z 5 → Delta5.Lev (1 / 9) z := by
  intro z hz h1 h2 h3
  have hz0 : 0 < z 0 := lt_of_lt_of_le ha h1
  set ω : Fin 5 → ℝ := fun i => z i.succ / z 0 with hω
  have hωm : Monotone ω := fun i j hij =>
    div_le_div_of_nonneg_right (hz (Fin.succ_le_succ_iff.2 hij)) hz0.le
  have hω1 : 1 ≤ ω 0 := (one_le_div hz0).2 (hz (Fin.zero_le _))
  have hω4 : R / b ≤ ω 4 := by
    show R / b ≤ z 5 / z 0
    calc R / b ≤ R / z 0 := div_le_div_of_nonneg_left hR hz0 h2
      _ ≤ z 5 / z 0 := div_le_div_of_nonneg_right h3 hz0.le
  obtain ⟨w, hw, s, hs1, hs2, hg⟩ := hZ ω hωm hω1 hω4
  obtain ⟨k, -, hk1, hk2⟩ := hWk w hw
  obtain ⟨hb, ha8⟩ := hWab w hw
  have hk1' : (9 * (k : ℝ) + 1) ≤ w.1 := by exact_mod_cast hk1
  have hk2' : (w.2 : ℝ) ≤ 9 * k + 8 := by exact_mod_cast hk2
  refine ⟨s / z 0, ⟨?_, ?_⟩, fun i => ?_⟩
  · rw [le_div_iff₀ hz0]; linarith
  · rw [show (1 : ℝ) - 1 / 9 = 8 / 9 by norm_num, div_le_iff₀ hz0]; linarith
  · refine Fin.cases ?_ (fun i => ?_) i
    · rw [div_mul_cancel₀ _ hz0.ne']
      exact le_nd_of_Icc (k : ℤ) (by push_cast; linarith) (by push_cast; linarith) (by norm_num)
    · rw [show s / z 0 * z i.succ = s * ω i by rw [hω]; ring]
      exact hg i

/-! ## The six instances -/

theorem ZU1_imp : ZU1 → HZ1 := fun h =>
  lemma_Z W1 1 2 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W1, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl <;> norm_num)
    (by decide) h

theorem ZU2_imp : ZU2 → HZ2 := fun h =>
  lemma_Z W2 2 3 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W2, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl <;> norm_num)
    (by decide) h

theorem ZU3_imp : ZU3 → HZ3 := fun h =>
  lemma_Z W3 3 4 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W3, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl <;> norm_num)
    (by decide) h

theorem ZU4_imp : ZU4 → HZ4 := fun h =>
  lemma_Z W4 4 5 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W4, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl <;> norm_num)
    (by decide) h

theorem ZU5_imp : ZU5 → HZ5 := fun h =>
  lemma_Z W5 5 6 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W5, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl <;> norm_num)
    (by decide) h

theorem ZU6_imp : ZU6 → HZ6 := fun h =>
  lemma_Z W6 6 (27 / 4) 40 (by norm_num) (by norm_num)
    (by intro w hw; simp only [W6, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num)
    (by decide) h

end Delta5.Six

#print axioms Delta5.Six.lemma_Z
#print axioms Delta5.Six.ZU1_imp
#print axioms Delta5.Six.ZU6_imp
