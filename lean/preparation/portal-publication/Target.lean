import Mathlib.Analysis.Complex.Norm
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.RepresentationTheory.Character

open scoped BigOperators

abbrev pascadiSL2 (p k : ℕ) :=
  Matrix.SpecialLinearGroup (Fin 2) (ZMod (p ^ k))

def pascadiCongruenceKernel (p k j : ℕ) (hj : j ≤ k) : Subgroup (pascadiSL2 p k) :=
  (Matrix.SpecialLinearGroup.map (n := Fin 2)
    (ZMod.castHom (pow_dvd_pow p hj) (ZMod (p ^ j)))).ker

def pascadiPrimitive {p k : ℕ} {V : Type} [AddCommGroup V] [Module ℂ V]
    (ρ : Representation ℂ (pascadiSL2 p k) V) : Prop :=
  ∃ g : pascadiCongruenceKernel p k (k - 1) (Nat.sub_le k 1), ρ g.val ≠ 1

noncomputable def pascadiCharacterSquareSum {p k : ℕ} [NeZero (p ^ k)]
    {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ (pascadiSL2 p k) V) (j : ℕ) (hj : j ≤ k) : ℝ := by
  classical
  exact ∑ g : pascadiCongruenceKernel p k j hj, Complex.normSq (ρ.character g.val)

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    ∀ (p k : ℕ) (hp : p.Prime) (_ : 0 < k) (j : ℕ) (hj : j ≤ k),
      letI : NeZero (p ^ k) := ⟨pow_ne_zero k hp.ne_zero⟩
      ∀ (V : Type) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
        (ρ : Representation ℂ (pascadiSL2 p k) V),
        ρ.IsIrreducible → pascadiPrimitive ρ →
          C * (p : ℝ) ^ (3 * k - j) / ((k - j + 1 : ℕ) : ℝ) ≤
            pascadiCharacterSquareSum ρ j hj
