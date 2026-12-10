-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Dynamics.StabilizerBatteryDegreeDifferenceRefutation

open scoped BigOperators
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence
open D5.S3.Quantum.Measurement.StabilizerPovmMaximalEntanglementRefutation
open D5.S3.VertexAlgebra.LatticeTwistedGroundRealization
open D5.S3.VertexAlgebra.LatticeTwistedGroundRealization.SignQuotient

private noncomputable def citedHamiltonian (N K : ℕ) : StabilizerBattery.Operator N :=
  ∑ i : Fin N, wordOp (fun j =>
    if j = i then Pauli.X else if StabilizerBattery.adjacent N K i j then Pauli.Z else Pauli.I)

private theorem citedHamiltonian_eq (N K : ℕ) :
    citedHamiltonian N K = StabilizerBattery.hamiltonian N K := by
  unfold citedHamiltonian StabilizerBattery.hamiltonian
  apply Finset.sum_congr rfl
  intro i _
  change tensorOp (fun j => pauliMatrix
    (if j = i then Pauli.X else if StabilizerBattery.adjacent N K i j then Pauli.Z else Pauli.I)) =
      tensorOp (StabilizerBattery.localFactor N K i)
  apply congrArg (fun M : Fin N → Matrix (Fin 2) (Fin 2) ℂ => tensorOp M)
  funext j
  unfold StabilizerBattery.localFactor
  split_ifs <;> rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have cited : ¬ StabilizerBattery.claimFor citedHamiltonian := by
    change ¬ D5.S3.Quantum.Dynamics.StabilizerBatteryDegreeDifferenceRefutation.claim
    exact D5.S3.Quantum.Dynamics.StabilizerBatteryDegreeDifferenceRefutation.result
  intro h
  apply cited
  change StabilizerBattery.claimFor StabilizerBattery.hamiltonian at h
  have same : citedHamiltonian = StabilizerBattery.hamiltonian := funext fun N =>
    funext fun K => citedHamiltonian_eq N K
  simpa only [same] using h
