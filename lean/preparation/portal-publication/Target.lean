import Mathlib

/-!
Faust, Friedman, O'Malley, Ramos and Sharma, arXiv:2602.08304v1.
The cyclic Floquet matrix is on p. 3 and the specialized generators are on pp. 8–9.
Conjecture 3 on p. 11 asks about regularity at nonzero points for odd periods.
Here q = 2m + 1 > 3 is a period of the potential.
-/

open MvPolynomial

/-- The Floquet matrix at z = 1. -/
def OddSpectralInvariants.floquetMatrix {R : Type*} [CommRing R] (n : ℕ)
    (V : Fin n → R) : Matrix (Fin n) (Fin n) R :=
  fun i j =>
    if i = j then V i
    else if (i.val + 1) % n = j.val ∨ (j.val + 1) % n = i.val then (1 : R)
    else (0 : R)

open OddSpectralInvariants

/-- The characteristic polynomial with the convention det(L - λ I). -/
noncomputable def OddSpectralInvariants.floquetCharPoly {R : Type*} [CommRing R] (n : ℕ)
    (V : Fin n → R) : Polynomial R :=
  ((floquetMatrix n V).map (Polynomial.C (R := R)) -
    (Polynomial.X : Polynomial R) • (1 : Matrix (Fin n) (Fin n) (Polynomial R))).det

/-- The odd antisymmetric potential in m indeterminates. -/
noncomputable def OddSpectralInvariants.specializedPotential (m : ℕ) :
    Fin (2 * m + 1) → MvPolynomial (Fin m) ℂ := fun j =>
  if h : j.val < m then X ⟨j.val, h⟩
  else if h' : j.val = m then 0
  else -X ⟨2 * m - j.val, by omega⟩

/-- The difference between the specialized and zero-potential characteristic polynomials. -/
noncomputable def OddSpectralInvariants.zeta (m : ℕ) : Polynomial (MvPolynomial (Fin m) ℂ) :=
  floquetCharPoly (2 * m + 1) (specializedPotential m) -
    floquetCharPoly (2 * m + 1) (fun _ => 0)

/-- The k-th generator of the specialized ideal for 1 ≤ k ≤ m. -/
noncomputable def OddSpectralInvariants.pPrime (m : ℕ) (k : ℕ) : MvPolynomial (Fin m) ℂ :=
  (-1) ^ (2 * m + 1 + k) * (zeta m).coeff (2 * m + 1 - 2 * k)

/-- A common zero of the generators of the specialized ideal. -/
def OddSpectralInvariants.InVariety (m : ℕ) (u : Fin m → ℂ) : Prop :=
  ∀ k ∈ Finset.Icc 1 m, eval u (pPrime m k) = 0

/-- The Jacobian of the generators, with rows indexed by k = 1, …, m. -/
noncomputable def OddSpectralInvariants.jacobianAt (m : ℕ) (u : Fin m → ℂ) :
    Matrix (Fin m) (Fin m) ℂ :=
  fun k j => eval u (pderiv j (pPrime m (k.val + 1)))

/-- Regularity at a point of the specialized zero set. -/
def OddSpectralInvariants.IsRegularPoint (m : ℕ) (u : Fin m → ℂ) : Prop :=
  (jacobianAt m u).det ≠ 0

/-- The odd-period clause of Conjecture 3. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ u : Fin m → ℂ, u ≠ 0 → InVariety m u → IsRegularPoint m u
