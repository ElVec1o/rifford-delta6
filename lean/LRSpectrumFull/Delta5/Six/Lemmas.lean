import LRSpectrumFull.Delta5.Six.Statements

/-!
# Lemmas A6 and U at level `1/9` (one round), from `HP1` and `HL23`

Sources: `general_law/OPUS_CAI67.md` section 1 (Lemma A6, Lemma U), re-derived by the reader
(`z1_slab/reader2/READER2.md`, B3, B5, B6).  Both give `Lev (1/9) z`, that is a time
`s ∈ [1/9, 8/9]` with `‖s z_i‖ ≥ 1/9`, from statements at the higher level `1/8` of the released
`N₆ = 2` development: the window `[1/8, 7/8]` of the level-`1/8` statements lies inside
`[1/9, 8/9]` and distances `≥ 1/8` are `≥ 1/9`.

* `lemma_A6`  : `423/64 ≤ z₁`, (`z₁ ≤ 81/8` or `z₁ ≥ 711/64`), `z₂ ≤ (89/9) z₁`  ⟹  `Lev (1/9) z`,
  from `HP1`  (`p = 1` on `[423/64, 81/8]`; `p ≥ 2` on `[711/64, ∞)`).
* `lemma_U1`  : `47/7 ≤ z₁`, `(89/9) z₁ ≤ z₂`  ⟹  `Lev (1/9) z`, from `HL23`
  (the released `RiffordN6.lemma_U` only exposes "round `k < 2`"; this is the same proof with the
  round-0 conclusion kept, which is what a one-round statement needs).
-/

open CoveringAtInfinity Set

namespace Delta5.Six

open RiffordN5 (nd_add_int le_nd_of_Icc)
open RiffordN6 (gapLo gapHi lemma_ICW_interval)

/-! ## Lemma A6 -/

/-- Core of Lemma A6 for a fixed integer origin `p`: if every entry of `W_3` has its window
`r + [1/8, 7/8]`, `r = j p + κ`, inside `z₁ [1/9, 8/9]`, then `Lev (1/9) z`. -/
theorem lemma_A6_core (hP1 : HP1) (z : Fin 6 → ℝ) (hz : Monotone z) (hz0 : 0 < z 0)
    (hw : z 1 ≤ 89 / 9 * z 0) (p : ℕ)
    (hround : ∀ e ∈ RiffordN6.W3,
      z 0 ≤ 9 * (((e.1 : ℝ) * p + e.2) + 1 / 8) ∧ 9 * (((e.1 : ℝ) * p + e.2) + 7 / 8) ≤ 8 * z 0) :
    Delta5.Lev (1 / 9) z := by
  have hP : RiffordN6.PhaseStmt RiffordN6.W3 := hP1
  set ω : Fin 5 → ℝ := fun i => z i.succ / z 0 with hω
  have hωm : Monotone ω := fun i j hij =>
    div_le_div_of_nonneg_right (hz (Fin.succ_le_succ_iff.2 hij)) hz0.le
  have hω1 : 1 ≤ ω 0 := (one_le_div hz0).2 (hz (Fin.zero_le _))
  have hω2 : ω 0 ≤ 89 / 9 := by
    show z 1 / z 0 ≤ 89 / 9
    rw [div_le_iff₀ hz0]; linarith
  obtain ⟨e, he, τ, hτ1, hτ2, hg⟩ := hP ω hωm hω1 hω2 (fun i => Int.fract ((p : ℝ) * ω i))
    (fun i => ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩)
  obtain ⟨hr1, hr2⟩ := hround e he
  set s : ℝ := ((e.1 : ℝ) * p + τ) / z 0 with hs
  refine ⟨s, ⟨?_, ?_⟩, fun i => ?_⟩
  · rw [hs, le_div_iff₀ hz0]; linarith
  · rw [hs, show (1 : ℝ) - 1 / 9 = 8 / 9 by norm_num, div_le_iff₀ hz0]; linarith
  · refine Fin.cases ?_ (fun i => ?_) i
    · have e1 : s * z 0 = τ + (((e.1 : ℤ) * p : ℤ) : ℝ) := by
        rw [hs, div_mul_cancel₀ _ hz0.ne']; push_cast; ring
      rw [e1, nd_add_int]
      exact le_trans (by norm_num) (le_nd_of_Icc e.2 hτ1 (by linarith) (by norm_num))
    · have e1 : s * z i.succ = ((e.1 : ℝ) * Int.fract ((p : ℝ) * ω i) + τ * ω i)
          + (((e.1 : ℤ) * ⌊(p : ℝ) * ω i⌋ : ℤ) : ℝ) := by
        rw [hs, Int.fract, hω]; push_cast; field_simp; ring
      rw [e1, nd_add_int]
      exact le_trans (by norm_num) (hg i)

/-- **Lemma A6** (OPUS_CAI67 section 1), from `HP1`. -/
theorem lemma_A6 (hP1 : HP1) (z : Fin 6 → ℝ) (hz : Monotone z) (h0 : 423 / 64 ≤ z 0)
    (hcase : z 0 ≤ 81 / 8 ∨ 711 / 64 ≤ z 0) (hw : z 1 ≤ 89 / 9 * z 0) :
    Delta5.Lev (1 / 9) z := by
  have hz0 : 0 < z 0 := by linarith
  rcases hcase with h81 | h711
  · -- p = 1: entries have `1 ≤ j + κ ≤ 5`
    refine lemma_A6_core hP1 z hz hz0 hw 1 (fun e he => ?_)
    obtain ⟨a1, a2⟩ := RiffordN6.W3_p1 e he
    have b1 : (1 : ℝ) ≤ (e.1 : ℝ) * 1 + e.2 := by exact_mod_cast a1
    have b2 : (e.1 : ℝ) * 1 + e.2 ≤ 5 := by exact_mod_cast a2
    push_cast
    constructor <;> linarith
  · -- p ≥ 2: entries have `p ≤ j p + κ ≤ 5 p - 1`
    have key : ∀ p : ℕ, 2 ≤ p → z 0 ≤ 9 * (p : ℝ) + 9 / 8 → 9 * (5 * (p : ℝ) - 1 + 7 / 8) ≤ 8 * z 0 →
        Delta5.Lev (1 / 9) z := by
      intro p hp hlo hhi
      refine lemma_A6_core hP1 z hz hz0 hw p (fun e he => ?_)
      obtain ⟨a1, a2⟩ := RiffordN6.W3_pge2 p hp e he
      have b1 : (p : ℝ) ≤ (e.1 : ℝ) * p + e.2 := by exact_mod_cast a1
      have b2 : (e.1 : ℝ) * p + e.2 ≤ 5 * p - 1 := by exact_mod_cast a2
      constructor <;> linarith
    by_cases h153 : z 0 ≤ 153 / 8
    · refine key 2 le_rfl (by push_cast; linarith) (by push_cast; linarith)
    · have h153' : 153 / 8 < z 0 := not_le.1 h153
      set x : ℝ := z 0 / 9 - 1 / 8 with hx
      have hx2 : 2 < x := by rw [hx]; linarith
      set p : ℕ := ⌈x⌉₊ with hp
      have hp1 : x ≤ p := Nat.le_ceil x
      have hp2 : (p : ℝ) < x + 1 := Nat.ceil_lt_add_one (by linarith)
      have hp3 : 2 ≤ p := by
        have : (2 : ℝ) < p := lt_of_lt_of_le hx2 hp1
        exact_mod_cast this.le
      exact key p hp3 (by rw [hx] at hp1; linarith) (by rw [hx] at hp2; linarith)

/-! ## Lemma U at level `1/9` -/

lemma exists_n (x : ℝ) (hx : 47 / 7 ≤ x) :
    ∃ n : ℕ, 1 ≤ n ∧ 40 * (n : ℝ) + 7 ≤ 7 * x ∧ x ≤ 16 * n + 1 := by
  by_cases h : x ≤ 17
  · exact ⟨1, le_rfl, by push_cast; linarith, by push_cast; linarith⟩
  have h' : 17 < x := not_le.1 h
  refine ⟨⌈(x - 1) / 16⌉₊, ?_, ?_, ?_⟩
  · have : (0 : ℝ) < ⌈(x - 1) / 16⌉₊ :=
      lt_of_lt_of_le (by linarith) (Nat.le_ceil ((x - 1) / 16))
    exact Nat.one_le_iff_ne_zero.2 (by exact_mod_cast this.ne')
  · have := Nat.ceil_lt_add_one (show 0 ≤ (x - 1) / 16 by linarith)
    linarith
  · have := Nat.le_ceil ((x - 1) / 16)
    linarith

/-- **Lemma U** (FABLE_N6F 1.3; OPUS_CAI67 section 1), conclusion `Lev (1/9)`: the proof of
`RiffordN6.lemma_U`, keeping the round-0 time `s ∈ [1/8, 7/8] ⊆ [1/9, 8/9]`. -/
theorem lemma_U1 (hL : HL23) (z : Fin 6 → ℝ) (hz : Monotone z) (h0 : 47 / 7 ≤ z 0)
    (h1 : 89 / 9 * z 0 ≤ z 1) : Delta5.Lev (1 / 9) z := by
  have hL' : RiffordN6.St 4 RiffordN6.L23 := hL
  obtain ⟨n, hn1, hn2, hn3⟩ := exists_n (z 0) h0
  set a := z 0 with ha_def
  set b := z 1 with hb_def
  have ha : 0 < a := by linarith
  have hb : 0 < b := by nlinarith
  set r := a / b with hr_def
  have hr0 : 0 < r := div_pos ha hb
  have hr : r ≤ 9 / 89 := by rw [hr_def, div_le_iff₀ hb]; linarith
  set t0 := ((n : ℝ) + (1 - r) / 16) / a with ht0
  have hle : ∀ i : Fin 4, b ≤ z ⟨i.1 + 2, by omega⟩ :=
    fun i => hz (show (⟨1, by norm_num⟩ : Fin 6) ≤ ⟨i.1 + 2, by omega⟩ from Fin.mk_le_mk.2 (by omega))
  obtain ⟨e, he, s, hA, hB, hc, hF, hT⟩ := lemma_ICW_interval (ι := Unit) RiffordN6.L23 hL' b 0
    (fun i => z ⟨i.1 + 2, by omega⟩) (fun _ => 0) hb hle (fun _ => a) (fun _ => 0)
    (fun _ => ha) (fun _ => 1 / 8) (fun _ => 7 / 8) (fun e _ => (e.1 : ℤ) * n) t0 (by
      intro t ht e he
      obtain ⟨j2, j5, e0⟩ := RiffordN6.L23_spec e he
      have j2' : (2 : ℝ) ≤ e.1 := by exact_mod_cast j2
      have j5' : (e.1 : ℝ) ≤ 5 := by exact_mod_cast j5
      have e0' : (e.2 : ℝ) = 0 := by exact_mod_cast e0
      have hu1 : (n : ℝ) + (1 - r) / 16 ≤ t * a := by
        have := mul_le_mul_of_nonneg_right ht.1 ha.le
        rwa [ht0, div_mul_cancel₀ _ ha.ne'] at this
      have hu2 : t * a ≤ (n : ℝ) + (1 - r) / 16 + r := by
        have := mul_le_mul_of_nonneg_right ht.2 ha.le
        rwa [ht0, add_mul, div_mul_cancel₀ _ ha.ne', one_div_mul_eq_div] at this
      have E1 : ((e.1 : ℝ) * t + ((e.2 : ℝ) + 1 / 8) / b) * a = e.1 * (t * a) + r / 8 := by
        rw [e0', hr_def]; field_simp; ring
      have E2 : ((e.1 : ℝ) * t + ((e.2 : ℝ) + 7 / 8) / b) * a = e.1 * (t * a) + 7 * r / 8 := by
        rw [e0', hr_def]; field_simp; ring
      have p1 := mul_le_mul_of_nonneg_left hu1 (by linarith : (0 : ℝ) ≤ e.1)
      have p2 := mul_le_mul_of_nonneg_left hu2 (by linarith : (0 : ℝ) ≤ e.1)
      have q1 : 0 ≤ ((e.1 : ℝ) - 2) * (1 - r) := mul_nonneg (by linarith) (by linarith)
      have q2 : 0 ≤ (5 - (e.1 : ℝ)) * ((1 - r) / 16 + r) := mul_nonneg (by linarith) (by linarith)
      have q3 : 0 ≤ ((e.1 : ℝ) - 2) * n := mul_nonneg (by linarith) (by positivity)
      have q4 : 0 ≤ (5 - (e.1 : ℝ)) * n := mul_nonneg (by linarith) (by positivity)
      have hn1' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
      have K1 : (e.1 : ℝ) * n + 1 / 8 ≤ ((e.1 : ℝ) * t + ((e.2 : ℝ) + 1 / 8) / b) * a := by
        rw [E1]; nlinarith
      have K2 : ((e.1 : ℝ) * t + ((e.2 : ℝ) + 7 / 8) / b) * a ≤ (e.1 : ℝ) * n + 7 / 8 := by
        rw [E2]; nlinarith
      have G1 : gapLo e.1 ((e.1 : ℤ) * n) a 0 ≤ e.1 * t + ((e.2 : ℝ) + 1 / 8) / b := by
        unfold gapLo; rw [div_le_iff₀ ha]; push_cast; linarith
      have G2 : e.1 * t + ((e.2 : ℝ) + 7 / 8) / b ≤ gapHi e.1 ((e.1 : ℤ) * n) a 0 := by
        unfold gapHi; rw [le_div_iff₀ ha]; push_cast; linarith
      refine ⟨?_, ?_, fun _ => ⟨G1, G2⟩⟩
      · rw [← div_le_iff₀ ha] at K1
        refine le_trans ?_ K1
        rw [le_div_iff₀ ha]; nlinarith
      · rw [← le_div_iff₀ ha] at K2
        refine le_trans K2 ?_
        rw [div_le_iff₀ ha]; nlinarith)
  refine ⟨s, ⟨by linarith [hA], by linarith [hB]⟩, fun i => ?_⟩
  match i with
  | ⟨0, _⟩ => exact le_trans (by norm_num : (1 / 9 : ℝ) ≤ 1 / 8) (by simpa using hT ())
  | ⟨1, _⟩ => exact le_trans (by norm_num : (1 / 9 : ℝ) ≤ 1 / 8) (by simpa using hc)
  | ⟨k + 2, hk⟩ => exact le_trans (by norm_num : (1 / 9 : ℝ) ≤ 1 / 8) (by simpa using hF ⟨k, by omega⟩)

end Delta5.Six

#print axioms Delta5.Six.lemma_A6
#print axioms Delta5.Six.lemma_U1
