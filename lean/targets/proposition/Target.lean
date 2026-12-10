import Mathlib

open scoped BigOperators Matrix Kronecker ComplexOrder

noncomputable def SpacetimeSchattenSubadditivity.schattenNorm
    {d : Type*} [Fintype d] [DecidableEq d] (M : Matrix d d ℂ) (p : ℝ) : ℝ :=
  RCLike.re
    ((Matrix.isHermitian_mul_conjTranspose_self M.conjTranspose).cfc (· ^ (p / 2))).trace ^
      (1 / p)

noncomputable def SpacetimeSchattenSubadditivity.partialTraceA
    {a b : Type*} [Fintype a] (T : Matrix (a × b) (a × b) ℂ) : Matrix b b ℂ :=
  fun j l => ∑ i : a, T (i, j) (i, l)

noncomputable def SpacetimeSchattenSubadditivity.partialTraceB
    {a b : Type*} [Fintype b] (T : Matrix (a × b) (a × b) ℂ) : Matrix a a ℂ :=
  fun i k => ∑ j : b, T (i, j) (k, j)

/-- Conjecture 1, Eq. (25), with the ordered correlation of Eqs. (4) and (9). -/
def wishpool_target_prop : Prop :=
  ∀ (a abar b bbar : Type) [Fintype a] [DecidableEq a] [Fintype abar] [DecidableEq abar]
    [Fintype b] [DecidableEq b] [Fintype bbar] [DecidableEq bbar]
    (ρ : Matrix (a × abar) (a × abar) ℂ) (U : Matrix (b × bbar) (a × abar) ℂ)
    (T : Matrix (a × b) (a × b) ℂ) (p : ℝ),
    ρ.PosSemidef → ρ.trace = 1 → Uᴴ * U = 1 → U * Uᴴ = 1 →
    (∀ (OA : Matrix a a ℂ) (OB : Matrix b b ℂ),
      (T * (OA ⊗ₖ OB)).trace =
        (ρ * (OA ⊗ₖ (1 : Matrix abar abar ℂ)) * Uᴴ *
          (OB ⊗ₖ (1 : Matrix bbar bbar ℂ)) * U).trace) →
    1 < p →
    SpacetimeSchattenSubadditivity.schattenNorm
        (SpacetimeSchattenSubadditivity.partialTraceA T) p +
      SpacetimeSchattenSubadditivity.schattenNorm
        (SpacetimeSchattenSubadditivity.partialTraceB T) p ≤
      1 + SpacetimeSchattenSubadditivity.schattenNorm T p
