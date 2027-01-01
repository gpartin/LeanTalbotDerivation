import LeanTalbotDerivation.GaussSupport
import TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.Basic
import TauCeti.LinearAlgebra.FiniteBilinearModule.GaussSum

/-! An independent finite quadratic module gives the odd-denominator complex
Talbot coefficient, not merely its intensity. The actual native tick limit
then uses the full imported Gauss phase at every translated copy. -/

open C19Wigner C19SpeedLimit Complex
open TauCeti.FiniteQuadraticModule
namespace C19Talbot
noncomputable section

/-- The same residue character is read by the rational-circle exponential. -/
theorem tau_residue_character (q : ℕ) [NeZero q] (x : ZMod q) :
    TauCeti.expCircle (ZMod.toRatAddCircle q x) = ZMod.stdAddChar x := by
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective x
  rw [ZMod.toRatAddCircle_intCast, TauCeti.expCircle_coe, ZMod.stdAddChar_coe]
  push_cast
  congr 1
  ring

/-- The polar bilinear coefficient is twice the native chirp numerator. The
independent half-norm convention recovers the native quadratic phase. -/
theorem tau_odd_quadratic_chirp (p : ℤ) (q : ℕ) [NeZero q] (hq : Odd q)
    (x : ZMod q) :
    TauCeti.expCircle ((oddCyclic q hq (2*p)).quadratic x) = chirp p q x := by
  have hn : 2 * ((q + 1) / 2) = q + 1 := by
    obtain ⟨k, rfl⟩ := hq
    omega
  have hc := congrArg (fun n : ℕ => (n : ZMod q)) hn
  push_cast at hc
  rw [ZMod.natCast_self, zero_add] at hc
  rw [oddCyclic_quadratic, tau_residue_character, chirp]
  congr 1
  push_cast
  calc
    2 * (p : ZMod q) * (((q + 1) / 2 : ℕ) : ZMod q) * x ^ 2 =
        (p : ZMod q) * (2 * (((q + 1) / 2 : ℕ) : ZMod q)) * x ^ 2 := by ring
    _ = _ := by rw [hc, mul_one]

/-- At a reduced odd denominator, the independently defined module is
nondegenerate; no nondegeneracy premise is added to the native conditions. -/
theorem tau_odd_nondegenerate {p : ℤ} {q : ℕ} [NeZero q]
    (hp : IsCoprime p (q : ℤ)) (hq : Odd q) :
    (oddCyclic q hq (2*p)).IsNondegenerate := by
  have h2 : IsUnit (2 : ZMod q) := by
    exact_mod_cast (ZMod.isUnit_iff_coprime 2 q).2 hq.coprime_two_left
  have hpu := (ZMod.isUnit_intCast_iff_isCoprime p q).2 hp.symm
  apply (isNondegenerate_oddCyclic_iff q hq (2*p)).2
  apply (ZMod.isUnit_intCast_iff_isCoprime (2*p) q).1
  simpa only [Int.cast_mul, Int.cast_ofNat] using h2.mul hpu

/-- Identify the exact unshifted native finite sum with the imported Gauss sum,
using the actual character on every residue, not an equality of norms. -/
theorem tau_odd_raw_zero (p : ℤ) (q : ℕ) [NeZero q] (hq : Odd q) :
    (oddCyclic q hq (2*p)).gaussSum = rawGauss p q 0 := by
  let : Fintype (oddCyclic q hq (2*p)) := inferInstanceAs (Fintype (ZMod q))
  rw [gaussSum_eq_sum, rawGauss]
  change (∑ s : ZMod q, TauCeti.expCircle ((oddCyclic q hq (2*p)).quadratic s)) = _
  apply Finset.sum_congr rfl
  intro s _
  rw [tau_odd_quadratic_chirp, chirp, zero_mul, sub_zero]

/-- Every shift label has a completed-square centre, uniquely because twice
the numerator is a unit in the same residue ring. -/
theorem tau_completed_square_center {p : ℤ} {q : ℕ} [NeZero q]
    (hp : IsCoprime p (q : ℤ)) (hq : Odd q) (r : ZMod q) :
    ∃! b : ZMod q, (2 : ZMod q) * (p : ZMod q) * b = r := by
  have h2 : IsUnit (2 : ZMod q) := by
    exact_mod_cast (ZMod.isUnit_iff_coprime 2 q).2 hq.coprime_two_left
  have hpu := (ZMod.isUnit_intCast_iff_isCoprime p q).2 hp.symm
  have hu := h2.mul hpu
  obtain ⟨u, huval⟩ := hu
  refine ⟨(↑u⁻¹ : ZMod q) * r, ?_, fun c hc => ?_⟩
  · change (2 : ZMod q) * (p : ZMod q) * ((↑u⁻¹ : ZMod q) * r) = r
    rw [← huval, ← mul_assoc]
    simp
  · have hb : (2 : ZMod q) * (p : ZMod q) * ((↑u⁻¹ : ZMod q) * r) = r := by
      rw [← huval, ← mul_assoc]
      simp
    exact (h2.mul hpu).mul_right_inj.mp (hc.trans hb.symm)

/-- Completing the square in the native shifted sum supplies the full
relative phase, with no choice of phase fitted to the continuum target. -/
theorem tau_shifted_raw_gauss (p : ℤ) (q : ℕ) [NeZero q] (hq : Odd q)
    (r b : ZMod q) (hb : (2 : ZMod q) * (p : ZMod q) * b = r) :
    rawGauss p q r = (oddCyclic q hq (2*p)).gaussSum *
      ZMod.stdAddChar (-(p : ZMod q)*b^2) := by
  let f (s : ZMod q) := ZMod.stdAddChar ((p : ZMod q)*s^2-r*s)
  change (∑ s : ZMod q, f s) = _
  calc
    _ = ∑ s : ZMod q, f (s+b) := (Fintype.sum_equiv (Equiv.addRight b) (fun s => f (s+b)) f (fun _ => rfl)).symm
    _ = ∑ s : ZMod q, ZMod.stdAddChar ((p : ZMod q)*s^2) *
        ZMod.stdAddChar (-(p : ZMod q)*b^2) := by
      apply Finset.sum_congr rfl
      intro s _
      unfold f
      rw [← AddChar.map_add_eq_mul, ← hb]
      congr 1
      ring
    _ = _ := by
      rw [← Finset.sum_mul, tau_odd_raw_zero, rawGauss]
      simp

/-- Exact complex native Talbot weight in terms of the independently defined
Gauss-sign invariant. The denominator and every residue phase are determined. -/
theorem tau_odd_native_weight_phase {p : ℤ} {q : ℕ} [NeZero q]
    (hp : IsCoprime p (q : ℤ)) (hq : Odd q) (r b : ZMod q)
    (hb : (2 : ZMod q) * (p : ZMod q) * b = r) :
    gaussWeight p q r = (q : ℂ)⁻¹ *
      ((Real.sqrt q : ℂ) * TauCeti.expCircle
        (ZMod.toRatAddCircle 8 (oddCyclic q hq (2*p)).gaussSign) *
          ZMod.stdAddChar (-(p : ZMod q)*b^2)) := by
  rw [gaussWeight_eq_raw, tau_shifted_raw_gauss p q hq r b hb,
    (tau_odd_nondegenerate hp hq).gaussSum_eq, natCard_oddCyclic]

/-- The independent quadratic module has nonzero Gauss magnitude, certified
for all reduced odd denominators and in particular the nontrivial q=3 case. -/
theorem tau_odd_gauss_magnitude {p : ℤ} {q : ℕ} [NeZero q]
    (hp : IsCoprime p (q : ℤ)) (hq : Odd q) :
    ‖(oddCyclic q hq (2*p)).gaussSum‖ = Real.sqrt q ∧
      0 < ‖(oddCyclic q hq (2*p)).gaussSum‖ := by
  have h := (tau_odd_nondegenerate hp hq).norm_gaussSum
  rw [natCard_oddCyclic] at h
  exact ⟨h, h.symm ▸ Real.sqrt_pos.2 (by exact_mod_cast hq.pos)⟩

/-- A nontrivial reduced third revival supplies a strictly positive imported
Gauss-sum witness, rather than relying on the singleton denominator. -/
theorem tau_third_gauss_positive :
    0 < ‖(oddCyclic 3 (by decide) 2).gaussSum‖ := by
  have : NeZero (3 : ℕ) := ⟨by decide⟩
  have hc : IsCoprime (1 : ℤ) 3 := ⟨1, 0, by norm_num⟩
  exact (tau_odd_gauss_magnitude (p := 1) (q := 3) hc (by decide)).2

/-- Native committed-tick revival with externally evaluated complex weights,
not merely a continuum packet equality or magnitude comparison. The same finite
band, stable time step, forward time and all fine-grid observations are retained. -/
theorem native_tau_odd_gauss_revival {ι : Type*} [Fintype ι] {h : ℝ}
    (hs : StableBand h) (m : ι → ℤ) (a : ι → ℂ) (p : ℤ) (hp : 0 ≤ p)
    (q : ℕ) [NeZero q] (hc : IsCoprime p (q : ℤ)) (hq : Odd q)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ b : ZMod q → ZMod q, (∀ r, (2 : ZMod q)*(p : ZMod q)*b r = r) ∧
      ∃ N : ℕ, ∀ (L : ℕ) [NeZero L], N ≤ L → ∀ (j : Fin 2) (x : ℤ),
        ‖nativeEnvelope L h m a
          (atTick h (gridSpacing L) ((p : ℝ) / q * revivalTime h)) j x -
          (∑ r : ZMod q, ((q : ℂ)⁻¹ *
            ((Real.sqrt q : ℂ) * TauCeti.expCircle
              (ZMod.toRatAddCircle 8 (oddCyclic q hq (2*p)).gaussSign) *
                ZMod.stdAddChar (-(p : ZMod q)*(b r)^2))) *
            initialPacket m a (gridSpacing L * x + translateBy q r))‖ < ε := by
  classical
  choose b hb using fun r : ZMod q => (tau_completed_square_center hc hq r).exists
  refine ⟨b, hb, ?_⟩
  obtain ⟨N, hN⟩ := native_rational_revival hs m a p hp q hε
  refine ⟨N, fun L _ hL j x => ?_⟩
  have hw := hN L hL j x
  simp_rw [tau_odd_native_weight_phase hc hq _ _ (hb _)] at hw
  exact hw

end
end C19Talbot
