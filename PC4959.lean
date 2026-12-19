import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Algebraic lemmas for the canonical sine bounce.
The field-theoretic variational argument and the existence of the local flows
are outside the scope of this file.
-/
namespace SineBounce

/-- Hessian elimination along the scalar momentum equation.  The arguments
    f, ff, pp are the first and second derivatives of F and the second
    derivative of the scalar pressure. ud, hd are time derivatives. -/
theorem eliminate (a z u h ud hd f ff pp : ℝ)
    (ha : 0 < a) (hu : 0 < ud)
    (hp : (pp + h * ff) * ud + hd * f = -h * z)
    (hb : f * ud = z * u + hd / (2 * a)) :
    pp + h * ff + 2 * a * f ^ 2 =
      z * (-h * ud + u * hd + 2 * a * z * u ^ 2) / ud ^ 2 := by
  have ht : 2 * a * (f * ud) = 2 * a * (z * u) + hd := by
    rw [hb]
    field_simp
  apply (eq_div_iff (by positivity : ud ^ 2 ≠ 0)).2
  linear_combination ud * hp + (f * ud + z * u) * ht

def num (w : ℝ) : ℝ := w ^ 6 + w ^ 4 + 9 * w ^ 2 + 1
noncomputable def schur (w : ℝ) : ℝ := num w / (1 + w ^ 2) ^ 3

/-- Convert the rapidity parameter into a polynomial with positive terms. -/
theorem normalize (w : ℝ) (hw : 0 < w) :
    let x := (w - 1/w) / 2
    let d := (w + 1/w) / 2
    (1 - x ^ 2 - x * d + 2 * w * d ^ 3) / (2 * w * d ^ 3) = schur w := by
  dsimp [schur, num]
  field_simp
  ring

/-- Uniform two-sided estimates, including both Hubble extrema. -/
theorem schur_bounds (w : ℝ) : 1/3 < schur w ∧ schur w < 4 := by
  have h : 0 < (1 + w ^ 2) ^ 3 := by positivity
  unfold schur num
  constructor
  · apply (lt_div_iff₀ h).2
    linarith [sq_nonneg w, show 0 ≤ w ^ 6 by positivity]
  · apply (div_lt_iff₀ h).2
    linarith [sq_nonneg w, show 0 ≤ w ^ 4 by positivity, show 0 ≤ w ^ 6 by positivity]

/-- Negative determinant for the trace and scalar velocity block. -/
theorem nonsingular (a w f g : ℝ) (ha : 0 < a)
    (hg : g + 2*a*f^2 = schur w) :
    (-1 / (2*a)) * g - f^2 < 0 := by
  have h : 0 < g + 2*a*f^2 := by linarith [(schur_bounds w).1]
  field_simp
  linarith

/-- Extension of the equality of the restricted two-forms in section
coordinates. T is the differential of one flow chart, β its symplectic
pairing. No assumption on the time components of the two test vectors. -/
theorem section_lift {E : Type} [AddCommGroup E] [Module ℝ E]
    (β : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (t x y : E)
    (a b ex ey sx sy px py : ℝ)
    (htt : β t t = 0) (hty : β t y = ey) (hxt : β x t = -ex)
    (hxy : β x y = sx * py - sy * px) :
    β (a • t + x) (b • t + y) =
      a * ey - b * ex + (sx * py - sy * px) := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
    smul_eq_mul, htt, hty, hxt, hxy]
  ring

/-- A uniform upper bound for dt/dl prevents a finite affine endpoint
along which coordinate time is unbounded. -/
theorem affine_lower (dt dl P a v : ℝ) (hv : 0 < v) (ha : v ≤ a)
    (he : dt ^ 2 ≤ (1 + P ^ 2 / a ^ 2) * dl ^ 2) :
    dt ^ 2 / (1 + P ^ 2 / v ^ 2) ≤ dl ^ 2 := by
  have h : P ^ 2 / a ^ 2 ≤ P ^ 2 / v ^ 2 :=
    div_le_div_of_nonneg_left (sq_nonneg P) (by positivity) (by nlinarith)
  apply (div_le_iff₀ (by positivity : 0 < 1 + P ^ 2 / v ^ 2)).2
  refine he.trans ?_
  rw [mul_comm (dl ^ 2)]
  exact mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg dl)

/-- Negative scalar gradient on the entire expanding limb. -/
theorem gradient_sign (r : ℝ) (hr : 1 ≤ r) :
    (3 + 60*r - 83*r^2 - 76*r^3 + r^4 - r^6) /
      (3 * (1+r)^3 * (r^3+r^2+9*r+1)) < 0 := by
  have h : 0 < r := by linarith
  apply div_neg_of_neg_of_pos _ (by positivity)
  have hsq : r ≤ r^2 := by nlinarith
  have hh : r^4 ≤ r^6 := by
    have hm := mul_le_mul_of_nonneg_left (show 1 ≤ r^2 by linarith) (show 0 ≤ r^4 by positivity)
    linarith
  linarith [show 0 ≤ r^3 by positivity]

/-- The full dimensionful expression in the elimination lemma reduces
to the rapidity expression. m^2=2c, k^2=4Ac. -/
theorem scaling (m k a w : ℝ) (hm : 0 < m) (hk : 0 < k)
    (hw : 0 < w) (hs : k^2 = 2*a*m^2) :
    let x := (w - 1/w) / 2
    let d := (w + 1/w) / 2
    let u := 2*m*w
    let ud := k*u/d
    let h := k*x/d^2
    let hd := k^2*(1-x^2)/d^4
    (m/d) * (-h*ud + u*hd + 2*a*(m/d)*u^2) / ud^2 = schur w := by
  have scale : a = k^2 / (2*m^2) := by
    apply (eq_div_iff (by positivity : 2*m^2 ≠ 0)).2
    linarith
  rw [scale]
  dsimp only
  rw [← normalize w hw]
  field_simp
  ring

/-- In the second chart the product of volume and trace momentum is
strictly monotone on the zero set, even when B itself turns around. -/
theorem monotone_product (V B P Z c a : ℝ) (hv : 0 < V) (hz : 0 < Z)
    (hc : 0 < c)
    (he : -a*V*B^2 + P^2/(2*V) - Z^4/(4*c*V^3) = 0) :
    (-2*a*V*B)*B + V*(a*B^2 + P^2/(2*V^2) - 3*Z^4/(4*c*V^4)) < 0 := by
  have hid : (-2*a*V*B)*B + V*(a*B^2 + P^2/(2*V^2) - 3*Z^4/(4*c*V^4)) =
      (-a*V*B^2 + P^2/(2*V) - Z^4/(4*c*V^3)) - Z^4/(2*c*V^3) := by
    field_simp
    ring
  rw [hid, he]
  exact sub_neg.mpr (by positivity)

/-- Squared volume and conjugate momentum of the supplementary solution.
The first conclusion verifies the energy constraint at every time, and
the second verifies the volume equation after multiplying by V. -/
theorem second_orbit (V P Z c a t : ℝ) (hv : 0 < V) (hp : 0 < P)
    (hc : 0 < c)
    (he : V^2 = Z^4/(2*c*P^2) + 2*a*P^2*t^2) :
    let B := -P^2*t / V^2
    (-a*V*B^2 + P^2/(2*V) - Z^4/(4*c*V^3) = 0) ∧
    V*(-2*a*V*B) = 2*a*P^2*t := by
  dsimp only
  constructor
  · field_simp at he ⊢
    linarith
  · field_simp

#print axioms monotone_product
#print axioms second_orbit
#print axioms scaling
#print axioms gradient_sign
#print axioms eliminate
#print axioms normalize
#print axioms schur_bounds
#print axioms nonsingular
#print axioms section_lift
#print axioms affine_lower
end SineBounce
