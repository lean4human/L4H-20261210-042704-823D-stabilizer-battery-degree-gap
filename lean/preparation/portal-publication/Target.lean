import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Matrix.Norms.L2Operator

abbrev StabilizerBattery.Basis (N : ℕ) := Fin N → Fin 2
abbrev StabilizerBattery.State (N : ℕ) := StabilizerBattery.Basis N → ℂ
abbrev StabilizerBattery.Operator (N : ℕ) :=
  Matrix (StabilizerBattery.Basis N) (StabilizerBattery.Basis N) ℂ

/-- Neighbours on the cycle at distances one through `K / 2`. -/
def StabilizerBattery.adjacent (N K : ℕ) (i j : Fin N) : Prop :=
  i ≠ j ∧ ∃ d ∈ Finset.range (K / 2),
    j.val = (i.val + (d + 1)) % N ∨ i.val = (j.val + (d + 1)) % N

instance (N K : ℕ) (i j : Fin N) : Decidable (StabilizerBattery.adjacent N K i j) :=
  inferInstanceAs (Decidable (_ ∧ ∃ d ∈ Finset.range (K / 2), _))

/-- Pauli X at the generator site, Pauli Z at its neighbours, and identity elsewhere. -/
noncomputable def StabilizerBattery.localFactor (N K : ℕ) (i j : Fin N) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  if j = i then !![0, 1; 1, 0]
  else if StabilizerBattery.adjacent N K i j then !![1, 0; 0, -1]
  else 1

noncomputable def StabilizerBattery.tensorProduct {N : ℕ}
    (M : Fin N → Matrix (Fin 2) (Fin 2) ℂ) : StabilizerBattery.Operator N :=
  Matrix.of fun b c => ∏ j, M j (b j) (c j)

/-- The unit-coupling circulant graph stabilizer Hamiltonian. -/
noncomputable def StabilizerBattery.hamiltonian (N K : ℕ) : StabilizerBattery.Operator N :=
  ∑ i, StabilizerBattery.tensorProduct (StabilizerBattery.localFactor N K i)

def StabilizerBattery.maxDegree (N : ℕ) : ℕ := if Even N then N - 2 else N - 1

def StabilizerBattery.admissible (N K : ℕ) : Prop :=
  Even K ∧ 2 ≤ K ∧ K + 2 ≤ StabilizerBattery.maxDegree N

def StabilizerBattery.isGroundState {N : ℕ} (H : StabilizerBattery.Operator N)
    (g : StabilizerBattery.State N) : Prop :=
  (∑ b, ‖g b‖ ^ 2) = 1 ∧
    ∀ v : StabilizerBattery.State N, (∑ b, ‖v b‖ ^ 2) = 1 →
      (star g ⬝ᵥ (H *ᵥ g)).re ≤ (star v ⬝ᵥ (H *ᵥ v)).re

noncomputable def StabilizerBattery.work {N : ℕ} (Hb Hc : StabilizerBattery.Operator N)
    (g : StabilizerBattery.State N) (t : ℝ) : ℝ :=
  let ρ₀ := vecMulVec g (star g)
  let U := NormedSpace.exp (-(Complex.I * (t : ℂ)) • Hc)
  (trace ((U * ρ₀ * Uᴴ - ρ₀) * Hb)).re

def StabilizerBattery.claimFor
    (H : (N : ℕ) → ℕ → StabilizerBattery.Operator N) : Prop :=
  ∀ (N : ℕ), 2 < N → ¬ 4 ∣ N →
    ∀ (Kb Kc Lb Lc : ℕ),
      StabilizerBattery.admissible N Kb → StabilizerBattery.admissible N Kc →
      StabilizerBattery.admissible N Lb → StabilizerBattery.admissible N Lc →
      Kb ≠ Kc → Lb ≠ Lc → Nat.dist Kc Kb = Nat.dist Lc Lb →
      ∀ (g h : StabilizerBattery.State N),
        StabilizerBattery.isGroundState (H N Kb) g →
        StabilizerBattery.isGroundState (H N Lb) h →
        ∀ t : ℝ, 0 ≤ t →
          StabilizerBattery.work (H N Kb) (H N Kc) g t =
            StabilizerBattery.work (H N Lb) (H N Lc) h t

/-- The equal-degree-gap assertion for the interior-degree model. -/
def wishpool_target_prop : Prop :=
  StabilizerBattery.claimFor StabilizerBattery.hamiltonian
