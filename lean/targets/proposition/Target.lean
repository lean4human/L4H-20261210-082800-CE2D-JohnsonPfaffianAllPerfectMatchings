import Mathlib

open scoped BigOperators

/-- A pairing assigns to each vertex its distinct partner. -/
private abbrev PerfectMatching (k : ℕ) := {p : Fin (2 * k) → Fin (2 * k) //
  Function.Involutive p ∧ ∀ i, p i ≠ i}

private def lowerEndpoints {k : ℕ} (p : PerfectMatching k) : Finset (Fin (2 * k)) :=
  Finset.univ.filter (fun i => i < p.val i)

/-- List each pair increasingly and order the pairs by their smaller vertices. -/
private def normalizedListings (k : ℕ) : Finset (Equiv.Perm (Fin (2 * k))) :=
  (Finset.univ : Finset (Equiv.Perm (Fin (2 * k)))).filter (fun σ =>
    (∀ i : Fin k, σ ⟨2 * i.val, by omega⟩ < σ ⟨2 * i.val + 1, by omega⟩) ∧
    ∀ i j : Fin k, i < j → σ ⟨2 * i.val, by omega⟩ < σ ⟨2 * j.val, by omega⟩)

/-- The Pfaffian sums signed products with one listing for each pairing. -/
private def pfaffian {R : Type*} [CommRing R] {k : ℕ}
    (A : Matrix (Fin (2 * k)) (Fin (2 * k)) R) : R :=
  ∑ σ ∈ normalizedListings k,
    ((Equiv.Perm.sign σ : ℤ) : R) *
      ∏ i : Fin k, A (σ ⟨2 * i.val, by omega⟩) (σ ⟨2 * i.val + 1, by omega⟩)

private noncomputable def kernelSkew {k : ℕ} (f : ℝ → ℝ) (x : Fin (2 * k) → ℝ) :
    Matrix (Fin (2 * k)) (Fin (2 * k)) ℝ :=
  fun i j => if i < j then f (x j - x i) else if j < i then -f (x i - x j) else 0

/-- Johnson's Conjecture 7.1 in arXiv:2610.24371v1, p. 14. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (f : ℝ → ℝ),
    (∀ t ∈ Set.Ioi (0 : ℝ), 0 < f t) →
    AntitoneOn f (Set.Ioi 0) →
    ConvexOn ℝ (Set.Ioi 0) (fun t => Real.log (f t)) →
    ∀ (x : Fin (2 * k) → ℝ), StrictMono x → ∀ p : PerfectMatching k,
      (∏ i : lowerEndpoints (k := k) p, f (x (p.val i.val) - x i.val)) ≤
        pfaffian (k := k) (kernelSkew (k := k) f x)
