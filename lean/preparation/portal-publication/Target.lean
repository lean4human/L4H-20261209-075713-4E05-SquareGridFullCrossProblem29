import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Topology.Instances.Real.Lemmas

open Filter

/- Statement adapted from TrureTuring, D5/S3/Combinatorics/OddIndependence/OddGridDefs.lean
   at 837f9c718ae0607cf45876459311ba4677717d22. -/

/-- The Cartesian product of two paths on `n` vertices. -/
def squareGridProblem29 (n : ℕ) : SimpleGraph (Fin n × Fin n) :=
  SimpleGraph.pathGraph n □ SimpleGraph.pathGraph n

/-- The affirmative assertion of Problem 29, arXiv:2510.01897v1. -/
def wishpool_target_prop : Prop :=
  ∃ ε : ℕ → ℝ, Tendsto ε atTop (nhds 0) ∧
    ∀ (n : ℕ) (S : Finset (Fin n × Fin n)), 1 ≤ n →
      (squareGridProblem29 n).IsIndepSet (S : Set (Fin n × Fin n)) →
      ((3 / 8 : ℝ) + ε n) * (n : ℝ) ^ 2 ≤ (S.card : ℝ) →
        ∃ v : Fin n × Fin n, 4 ≤ ((squareGridProblem29 n).neighborSet v).ncard ∧
          ∀ w, (squareGridProblem29 n).Adj v w → w ∈ S
