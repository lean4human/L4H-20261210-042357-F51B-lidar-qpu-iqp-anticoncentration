import Mathlib

open MeasureTheory
open scoped BigOperators

/-- Each undirected edge is stored as a pair in increasing vertex order. -/
def lidarEdgeDegree {n : ℕ} (edges : Finset (Fin n × Fin n)) (vertex : Fin n) :
    ℕ :=
  (edges.filter fun edge => vertex ∈ s(edge.1, edge.2)).card

def lidarFactors {n : ℕ} (hardware : Finset (Fin n × Fin n)) (d : ℕ) :
    Finset (Finset (Fin n × Fin n)) :=
  hardware.powerset.filter fun edges => ∀ vertex, lidarEdgeDegree edges vertex = d

noncomputable def lidarZSign (bit : Bool) : ℝ :=
  if bit then -1 else 1

noncomputable def lidarHadamard : Matrix (Fin 2) (Fin 2) ℂ :=
  ((Real.sqrt 2 / 2 : ℝ) : ℂ) •
    ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ) + !![1, 0; 0, -1])

noncomputable def lidarRZ (angle : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal fun i : Fin 2 =>
    Complex.exp (-Complex.I * (angle : ℂ) * ((((1 : ℕ) : ℝ) / 2 - i.val : ℝ) : ℂ))

noncomputable def lidarTensor {n : ℕ} (gates : Fin n → Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, gates i (x i) (y i)

def lidarBasisIndex {n : ℕ} (bits : Fin n → Bool) (i : Fin n) : Fin 2 :=
  if bits i then 1 else 0

noncomputable def lidarEnergy {n : ℕ} (edges : Finset (Fin n × Fin n))
    (fields : Fin n → ℝ) (bits : Fin n → Bool) : ℝ :=
  (∑ i, fields i * lidarZSign (bits i)) +
    (Real.pi / 4) * ∑ edge ∈ edges, lidarZSign (bits edge.1) * lidarZSign (bits edge.2)

noncomputable def lidarCircuit {n : ℕ} (edges : Finset (Fin n × Fin n))
    (fields angles : Fin n → ℝ) : Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  (lidarTensor fun i => lidarHadamard * lidarRZ (angles i)).submatrix
      lidarBasisIndex lidarBasisIndex *
    Matrix.diagonal (fun bits => Complex.exp (-Complex.I * (lidarEnergy edges fields bits : ℂ))) *
    (lidarTensor fun _ : Fin n => lidarHadamard).submatrix lidarBasisIndex lidarBasisIndex

noncomputable def lidarOutputProbability {n : ℕ} (edges : Finset (Fin n × Fin n))
    (fields angles : Fin n → ℝ) (output : Fin n → Bool) : ℝ :=
  Complex.normSq (lidarCircuit edges fields angles output (fun _ => false))

noncomputable def lidarUniformAngles (n : ℕ) : Measure (Fin n → ℝ) :=
  Measure.pi fun _ => ProbabilityTheory.cond volume (Set.Ico 0 (2 * Real.pi))

noncomputable def lidarJoint {n : ℕ} (hardware : Finset (Fin n × Fin n)) (d : ℕ) :
    Measure (Finset (Fin n × Fin n) × (Fin n → ℝ)) :=
  (ProbabilityTheory.uniformOn (↑(lidarFactors hardware d))).prod (lidarUniformAngles n)

noncomputable def lidarTailProbability {n : ℕ} (hardware : Finset (Fin n × Fin n)) (d : ℕ)
    (fields : Fin n → ℝ) (a : ℝ) (output : Fin n → Bool) : ℝ :=
  (lidarJoint hardware d).real
    {sample | a * ((2 : ℝ) ^ n)⁻¹ ≤ lidarOutputProbability sample.1 fields sample.2 output}

/-- Conjecture 2 of Lidar, arXiv:2512.07127v1. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 ≤ d →
    ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
      ∀ (n D : ℕ) (hardware : Finset (Fin n × Fin n)) (fields : Fin n → ℝ),
        0 < n →
        d ≤ D →
        (∀ edge ∈ hardware, edge.1.val < edge.2.val) →
        (∀ vertex, lidarEdgeDegree hardware vertex = D) →
        (lidarFactors hardware d).Nonempty →
        ∀ output : Fin n → Bool, b ≤ lidarTailProbability hardware d fields a output
