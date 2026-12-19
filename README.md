# PC-4959: Off-Shell Covariance and Singularity Resolution for Perturbed Loop Quantum Cosmology

> **Scope and Literature Comparison (Existence in Enlarged Canonical Class + Minimal-Class Obstruction):** This submission establishes a **partial result**: (i) an off-shell covariant local canonical existence theorem within an **enlarged canonical class**, together with (ii) a **minimal-class obstruction** ruling out off-shell covariance with standard untwisted matter couplings. Specifically, the inhomogeneous constraints are obtained by carrying a classical kinetic gravity braiding (KGB) theory through a homogeneous point canonical transformation mixing the volume pair with the scalar pair; consequently, the emergent spacetime metric depends on the connection variable and the scalar momentum, the matter coupling is nonminimal, and the traditional sine bounce is realized on a single holonomy period. This provides an effective LQC extension in real canonical variables only in this enlarged nonminimal/mixed-variable sense, not a full resolution of minimal-coupling perturbed LQC.
>
> **Explicit Comparison with Prior Covariant Sine-Bounce Models:** In `arXiv:2507.08116` Sec. 4 (eqs. 62–65, detailed in `arXiv:2507.14358`), Bojowald–Díaz–Duque construct a covariant sine-bounce model with traditional sine background dynamics, classical-form background metric, no signature change, and finite curvature; likewise, Langlois–Liu–Noui–Wilson-Ewing (`arXiv:1703.10812`) realize the effective LQC background via covariant scalar-tensor (mimetic/Horndeski) theories. What the present construction adds beyond those works is: (a) an explicit **non-perturbative off-shell Dirac hypersurface-deformation algebra closure** in local canonical variables whose constraint coefficients remain globally smooth across the bounce (without singular roots or piecewise gluing at the turnaround), paired with (b) an explicit proof of Lorentzian completeness and the complementary **minimal-class obstruction**.

This repository contains a self-contained mathematical proof, Lean 4.35.0 companion formalization, and pure standard-library exact rational verifier establishing an existence theorem in an enlarged canonical/KGB class together with a minimal-class obstruction for OpenRSI Physics Commons problem **PC-4959** (*Off-shell covariance and singularity resolution for perturbed loop quantum cosmology*, posed in L. Chataignier, C. Kiefer, and P. Moniz, `arXiv:2306.14948` §6.2, and M. Bojowald, A. Díaz, and E. I. Duque, `arXiv:2507.08116` §§3–4).

## Main Result and Scope

1. **Off-shell covariant local canonical realization of the real sine LQC bounce (`PROOF.md` §§1–4):** Lifting a regular shift-symmetric derivative-coupled scalar–metric action via a pointwise symplectic transformation matching the real improved LQC sine Hamiltonian (with the same lapse) on an open set containing the bounce and both Hubble-rate extrema yields local 3D canonical constraints (retaining up to second spatial derivatives per reduced field, momentum derivatives, and a momentum-dependent physical spatial metric) whose Poisson brackets close off-shell with the full Dirac hypersurface deformation algebra and a geometrically transforming inverse spacetime metric.
2. **Lorentzian signature, bounded curvature, and causal completeness (`PROOF.md` §5):** On the entire finite-time bouncing family $a(t) = a_{\min}(1 + 4 A \rho_c t^2)^{1/6}$ ($A = 6\pi G_N$, $a_{\min} > 0$), the emergent spacetime metric remains strictly Lorentzian through the bounce with uniformly bounded orthonormal curvature invariants and both past and future causal-geodesic completeness.
3. **Conditional obstruction (`PROOF.md` §5):** Restricting to ordinary spatial curvature, no momentum derivatives, and minimal scalar coupling forces $f'' = 2$ for the kinetic modification $f$, ruling out bounded periodic holonomy functions in that smaller class.
4. **Physical limitations disclosed transparently (`PROOF.md` Appendix & Supplement):** The single-scalar construction has a genuine scalar gradient instability ($c_s^2 = -1/3$ at the bounce); the separate two-field supplement achieves hyperbolic linear propagation at the price of a ghost (negative kinetic energy) and a wider scalar cone. Neither claims stable quantum dynamics.

## Verification Artifacts

- `PROOF.md`: Complete self-contained mathematical proof (§§1–5, Appendix, Supplement).
- `PC4959.lean`: Lean 4.35.0 / Mathlib formalization of 10 supporting algebraic, Schur-complement, section-lift, affine-completeness, scalar-gradient-sign, and two-field orbit lemmas verified with `-DwarningAsError=true` and only standard axioms `[propext, Classical.choice, Quot.sound]`.
- `verify_pc4959.py`: Pure Python 3 standard-library exact rational polynomial verifier.
- `outputs/verification_output.txt`, `trace/session_trace.jsonl`, `AI_TRAJECTORY.md`, `SHA256SUMS.txt`.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc4959.py
shasum -a 256 -c SHA256SUMS.txt
```
