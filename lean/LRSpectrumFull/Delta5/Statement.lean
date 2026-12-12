import LRSpectrumFull.RiffordN5.Rules

/-!
# `Δ¹₅ = F₅`: statement, the level `F₅`, the cap arithmetic, the gap scheme, the assembly

Source: `general_law/OPUS_FAR.md` (checked in `CHECK_FAR.md`). Plan: `general_law/lean_delta5/PLAN.md`.

`F_1(z) = max_{t ∈ [0,1]} min(‖t‖, minᵢ ‖t zᵢ‖)`. For `0 < l ≤ 1/2`, `F_1(z) ≥ l` iff
`Lev l z`: some `t ∈ [l, 1-l]` has `‖t zᵢ‖ ≥ l` for all `i` (this is the max-free form used
throughout; `‖t‖ ≥ l` on `[0,1]` is exactly `t ∈ [l, 1-l]`).

Proved here (no search data): `F₅` and its rational bracket, `l* > F₅`, the three exact cap checks
of OPUS_FAR 3.1, the gap-scheme interval lemma, monotonicity in the level, the region
decomposition (`lower_of_regions`), and the final theorem from the region statements
(`delta5_of_inputs`). The region statements themselves are the fields of `Inputs` (todo nodes).
-/

open CoveringAtInfinity Set

namespace Delta5

/-- `F_1(z) ≥ l` in max-free form. -/
def Lev {d : ℕ} (l : ℝ) (z : Fin d → ℝ) : Prop :=
  ∃ t ∈ Icc l (1 - l), ∀ i, l ≤ nd (t * z i)

lemma Lev.mono {d : ℕ} {l l' : ℝ} {z : Fin d → ℝ} (h : Lev l z) (hl : l' ≤ l) : Lev l' z := by
  obtain ⟨t, ⟨h1, h2⟩, hg⟩ := h
  exact ⟨t, ⟨by linarith, by linarith⟩, fun i => le_trans hl (hg i)⟩

lemma Lev.perm {d : ℕ} {l : ℝ} {z : Fin d → ℝ} (σ : Equiv.Perm (Fin d)) (h : Lev l (z ∘ σ)) :
    Lev l z := by
  obtain ⟨t, ht, hg⟩ := h
  exact ⟨t, ht, fun i => by simpa using hg (σ.symm i)⟩

/-! ## The level `F₅` -/

/-- `9F³ + 6F² + 29F − 4`. -/
def p5 (x : ℝ) : ℝ := 9 * x ^ 3 + 6 * x ^ 2 + 29 * x - 4

lemma p5_strictMonoOn : StrictMonoOn p5 (Ici 0) := by
  intro a ha b hb hab
  simp only [mem_Ici] at ha hb
  have e : p5 b - p5 a = (b - a) * (9 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b) + 29) := by
    unfold p5; ring
  have hq : 0 < 9 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b) + 29 := by positivity
  have := mul_pos (sub_pos.2 hab) hq
  linarith

lemma p5_continuous : Continuous p5 := by unfold p5; fun_prop

lemma exists_root : ∃ x ∈ Icc (0:ℝ) 1, p5 x = 0 := by
  have h := intermediate_value_Icc (show (0:ℝ) ≤ 1 by norm_num) p5_continuous.continuousOn
  have h0 : (0:ℝ) ∈ Icc (p5 0) (p5 1) := by unfold p5; norm_num
  simpa using h h0

/-- `F₅`, the unique nonnegative real root of `9F³ + 6F² + 29F − 4`. -/
noncomputable def F5 : ℝ := Classical.choose exists_root

lemma F5_mem : F5 ∈ Icc (0:ℝ) 1 := (Classical.choose_spec exists_root).1
lemma p5_F5 : p5 F5 = 0 := (Classical.choose_spec exists_root).2

/-- The rational bracket `1335049244·10⁻¹⁰ < F₅ < 1335049245·10⁻¹⁰`. -/
lemma F5_bracket : (1335049244 / 10 ^ 10 : ℝ) < F5 ∧ F5 < 1335049245 / 10 ^ 10 := by
  have h0 := F5_mem.1
  constructor
  · by_contra h
    push Not at h
    have hlt : p5 F5 ≤ p5 (1335049244 / 10 ^ 10) :=
      p5_strictMonoOn.monotoneOn h0 (by norm_num) h
    rw [p5_F5] at hlt; unfold p5 at hlt; norm_num at hlt
  · by_contra h
    push Not at h
    have hlt : p5 (1335049245 / 10 ^ 10) ≤ p5 F5 :=
      p5_strictMonoOn.monotoneOn (by norm_num) h0 h
    rw [p5_F5] at hlt; unfold p5 at hlt; norm_num at hlt

lemma F5_unique {x : ℝ} (hx : 0 ≤ x) (h : p5 x = 0) : x = F5 :=
  p5_strictMonoOn.injOn hx F5_mem.1 (by rw [h, p5_F5])

lemma F5_pos : 0 < F5 := lt_trans (by norm_num) F5_bracket.1
lemma F5_lt_seventh : F5 < 1 / 7 := lt_trans F5_bracket.2 (by norm_num)

/-! ## The certificate level `l*` and the cap arithmetic (OPUS_FAR 3.1) -/

/-- `l* = (2³⁰ − 70292509)/(7·2³⁰)`. -/
noncomputable def lstar : ℝ := 1003449315 / 7516192768

lemma lstar_eq : lstar = (2 ^ 30 - 70292509) / (7 * 2 ^ 30) := by unfold lstar; norm_num

lemma F5_lt_lstar : F5 < lstar := lt_trans F5_bracket.2 (by unfold lstar; norm_num)

lemma cap_g4 : lstar * (1 + 100 / 461) ≤ 13 / 80 := by unfold lstar; norm_num
lemma cap_g3 : 3 * lstar * (100 / 603) ≤ 1 / 5 - lstar := by unfold lstar; norm_num
lemma cap_g3_side : 2 * lstar ≤ 1 - 2 * lstar := by unfold lstar; norm_num
lemma cap_g2 : 6 * lstar < 2 * (1 / 4 - lstar) * (1 - 6 * lstar) * (173 / 10) := by
  unfold lstar; norm_num
lemma cap_g2_side : 6 * lstar < 1 := by unfold lstar; norm_num

/-- Transcription check: at `l = 1/7` the three formulas give CAI's constants exactly. -/
lemma caps_at_seventh :
    (1/7 : ℝ) / (13/80 - 1/7) = 80/11 ∧ 3 * (1/7 : ℝ) / (1/5 - 1/7) = 15/2 ∧
    6 * (1/7 : ℝ) / (2 * (1/4 - 1/7) * (1 - 6 * (1/7))) = 28 := by norm_num

/-! ## The gap scheme (OPUS_FAR 3.1) -/

lemma nd_le_abs (w : ℝ) : nd w ≤ |w| := by
  unfold nd; simpa using round_le w 0

/-- A slow runner covered at `l + ε` at `λ₀` stays `l`-good on `[λ₀ ± ε/z_g]` when `zᵢ ≤ z_g`. -/
lemma gap_runner {l ε zg zi lam0 lam : ℝ} (hε : 0 ≤ ε) (hzg : 0 < zg) (hzi0 : 0 ≤ zi)
    (hzi : zi ≤ zg) (h : l + ε ≤ nd (lam0 * zi)) (hlam : |lam - lam0| ≤ ε / zg) :
    l ≤ nd (lam * zi) := by
  have h1 := nd_le_add (lam * zi) (lam0 * zi)
  have h2 : nd (lam * zi - lam0 * zi) ≤ ε := by
    refine le_trans (nd_le_abs _) ?_
    rw [← sub_mul, abs_mul, abs_of_nonneg hzi0]
    calc |lam - lam0| * zi ≤ ε / zg * zi := mul_le_mul_of_nonneg_right hlam hzi0
      _ ≤ ε / zg * zg := mul_le_mul_of_nonneg_left hzi (div_nonneg hε hzg.le)
      _ = ε := div_mul_cancel₀ ε hzg.ne'
  linarith

/-- The gap scheme. The first `g` speeds are covered at `l + ε`; the remaining speeds have a
common `l`-good time in every closed interval of length `2ε/z_{g-1}` (`fast`). Then `Lev l z`. -/
theorem gap_scheme {d : ℕ} (z : Fin d → ℝ) (g : ℕ) (zg l ε : ℝ) (hε : 0 ≤ ε) (hzg : 1 ≤ zg)
    (hslow : ∀ i : Fin d, i.val < g → 0 ≤ z i ∧ z i ≤ zg)
    (hcov : ∃ t ∈ Icc (l + ε) (1 - l - ε), ∀ i : Fin d, i.val < g → l + ε ≤ nd (t * z i))
    (fast : ∀ a : ℝ, ∃ lam ∈ Icc a (a + 2 * ε / zg), ∀ i : Fin d, g ≤ i.val → l ≤ nd (lam * z i)) :
    Lev l z := by
  obtain ⟨t0, ⟨h1, h2⟩, hg⟩ := hcov
  have hzg0 : 0 < zg := lt_of_lt_of_le one_pos hzg
  obtain ⟨lam, ⟨a1, a2⟩, hf⟩ := fast (t0 - ε / zg)
  have hd : |lam - t0| ≤ ε / zg := by
    rw [abs_le]; constructor
    · linarith
    · have : 2 * ε / zg = ε / zg + ε / zg := by ring
      linarith
  have hez : ε / zg ≤ ε := div_le_self hε hzg
  refine ⟨lam, ⟨?_, ?_⟩, fun i => ?_⟩
  · have := (abs_le.1 hd).1; linarith
  · have := (abs_le.1 hd).2; linarith
  · by_cases hi : i.val < g
    · exact gap_runner hε hzg0 (hslow i hi).1 (hslow i hi).2 (hg i hi) hd
    · exact hf i (not_lt.1 hi)

/-! ## The region decomposition (OPUS_FAR section 2) -/

/-- Some ratio is at or above its cap (region (b)); `z` sorted, `z 0 ≤ 9/2`. -/
def CapHit (z : Fin 5 → ℝ) : Prop :=
  (39 * z 0 ≤ z 1 ∨ (3 ≤ z 0 ∧ 13 * z 0 ≤ z 1)) ∨ 173 / 10 * z 1 ≤ z 2 ∨
    603 / 100 * z 2 ≤ z 3 ∨ 461 / 100 * z 3 ≤ z 4

/-- The four region statements of OPUS_FAR section 2 and the exact upper-bound point.
Each field is a todo node of PLAN.md. -/
structure Inputs : Prop where
  /-- (a): `z₁ ≥ 9/2` is covered at `1/7` in one round (CAI round-1 rows). -/
  regionA : ∀ z : Fin 5 → ℝ, Monotone z → 9 / 2 ≤ z 0 → Lev (1 / 7) z
  /-- (b): the cap lemmas (G1, gaps g = 2, 3, 4) at level `l*` (G1 at `1/7 > l*`). -/
  regionB : ∀ z : Fin 5 → ℝ, Monotone z → 1 ≤ z 0 → z 0 ≤ 9 / 2 → CapHit z → Lev lstar z
  /-- (c): certificate G, boxes g5lo/g5hi, residues delegated to (d). -/
  regionC : ∀ z : Fin 5 → ℝ, Monotone z → 1 ≤ z 0 → z 0 ≤ 9 / 2 → ¬ CapHit z → 60 < z 4 →
    Lev lstar z
  /-- (d): the chk2 search at the exact level on `[1,60]⁵`. -/
  regionD : ∀ z : Fin 5 → ℝ, Monotone z → 1 ≤ z 0 → z 4 ≤ 60 → Lev F5 z
  /-- upper bound: a D5 point where no level above `F₅` is reached. -/
  upper : ∃ z : Fin 5 → ℝ, (∀ i, 1 ≤ z i) ∧ ∀ l, F5 < l → ¬ Lev l z

lemma lower_sorted (H : Inputs) (z : Fin 5 → ℝ) (hz : Monotone z) (h0 : 1 ≤ z 0) : Lev F5 z := by
  have h7 : F5 ≤ 1 / 7 := F5_lt_seventh.le
  have hs : F5 ≤ lstar := F5_lt_lstar.le
  by_cases ha : 9 / 2 ≤ z 0
  · exact (H.regionA z hz ha).mono h7
  have ha' : z 0 ≤ 9 / 2 := (not_le.1 ha).le
  by_cases hb : CapHit z
  · exact (H.regionB z hz h0 ha' hb).mono hs
  by_cases hd : z 4 ≤ 60
  · exact H.regionD z hz h0 hd
  exact (H.regionC z hz h0 ha' hb (not_le.1 hd)).mono hs

/-- Lower bound: every `z ∈ [1,∞)⁵` has `F_1(z) ≥ F₅`. -/
theorem lower_of_regions (H : Inputs) (z : Fin 5 → ℝ) (hz : ∀ i, 1 ≤ z i) : Lev F5 z :=
  Lev.perm (Tuple.sort z) (lower_sorted H _ (Tuple.monotone_sort z) (hz _))

/-- `Δ¹₅ = F₅`, attained, from the region statements: every `z ∈ [1,∞)⁵` reaches level `F₅`,
and some `z ∈ [1,∞)⁵` reaches no level above `F₅`. -/
theorem delta5_of_inputs (H : Inputs) :
    (∀ z : Fin 5 → ℝ, (∀ i, 1 ≤ z i) → Lev F5 z) ∧
      ∃ z : Fin 5 → ℝ, (∀ i, 1 ≤ z i) ∧ ∀ l, F5 < l → ¬ Lev l z :=
  ⟨lower_of_regions H, H.upper⟩

end Delta5
