-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Measurements.IQP.LidarRestrictedAnticoncentrationRefutation

open D5.S3.Quantum.Measurements.IQP.HardwareCircuitFactors
open D5.S3.Quantum.Measurements.IQP.LidarRestrictedAnticoncentrationRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro anticoncentration
  obtain ⟨a, b, ha, hb, lowerBound⟩ := anticoncentration 4 (by decide)
  apply OpLidarSettlement.result
  refine ⟨a, b, ha, hb, ?_⟩
  intro m hm output
  letI : NeZero m := ⟨by omega⟩
  have hmLarge : 1 < m := by omega
  have ordered : ∀ edge ∈ OpLidar.hardwareEdges m, edge.1.val < edge.2.val := by
    intro edge he
    unfold OpLidar.hardwareEdges at he
    exact (Finset.mem_filter.mp he).2.1
  have regular : ∀ vertex, lidarEdgeDegree (OpLidar.hardwareEdges m) vertex = 5 :=
    OpLidarFactorBridge.hardware_degree_five hmLarge
  have factorsExist : (lidarFactors (OpLidar.hardwareEdges m) 4).Nonempty :=
    OpLidarNonempty.factor_nonempty hmLarge
  have bound := lowerBound (6 * m) 5 (OpLidar.hardwareEdges m) (fun _ => Real.pi / 7)
    (by omega) (by decide) ordered regular factorsExist output
  change b ≤ OpLidar.tailProbability m a output at bound
  exact bound
